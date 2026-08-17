Resumo direto dos serviços AWS cobrados no Simulado 03 (SAA-C03), extraído das perguntas e explicações. Cada item traz a definição objetiva e, quando relevante, a pegadinha associada no simulado. Serviços já detalhados nos resumos dos Simulados 01 e 02 aparecem aqui de forma mais enxuta, com foco no que este simulado acrescenta ou reforça.

## Identidade e Controle de Acesso (IAM)

1. **Condições em políticas IAM** — políticas podem combinar múltiplas condições (ex.: região + IP de origem) para negar/permitir ações apenas quando *todas* as condições se cumprem simultaneamente. Fora dessa combinação exata, a permissão-base continua valendo. Pegadinha clássica: não confundir "nega sob condição X" com "nega sempre" ou "nega em qualquer contexto".
2. **IAM Role vs. credencial estática** — sempre que EC2, Lambda ou ECS precisam acessar outro serviço AWS "de forma segura", a resposta é uma IAM Role (nunca usuário IAM, grupo IAM, ou credenciais copiadas/hardcoded).
3. **Resource-based policy vs. execution role (Lambda)** — para controlar *quem pode invocar* uma Lambda (ex.: EventBridge), usa-se uma política baseada em recurso anexada à própria função, com o `Service principal` correto (`events.amazonaws.com`) e a ação mínima (`lambda:InvokeFunction`). A execution role da Lambda serve para *ela* acessar outros recursos durante a execução — não controla quem a invoca.
4. **Princípio do menor privilégio** — evitar `*` como principal, `lambda:*`/ações amplas como ação, ou permissões concedidas a todos os recursos quando só um é necessário.
5. **AWS Organizations — SCP** *(reforço)* — política de controle de serviço aplicada na raiz da organização, teto de permissões para todas as contas-filhas de forma centralizada.

## Segredos, Criptografia e Certificados

6. **AWS Secrets Manager** — resposta padrão para "rotação automática de credenciais de banco de dados"; integra nativamente com RDS/Aurora e concede acesso via IAM Role. Parameter Store não tem rotação automática nativa (exigiria Lambda customizada); OpsCenter não é destinado a segredos.
7. **AWS KMS — SSE-KMS com rotação automática** — combinação de menor esforço operacional quando o requisito exige simultaneamente: criptografia em repouso, auditoria de uso da chave (via CloudTrail) e rotação anual. SSE-S3 não permite controle/registro de rotação; SSE-C exige que o cliente gerencie tudo manualmente; CMK gerenciada pelo cliente é necessária para ter controle da política de rotação.
8. **AWS Certificate Manager (ACM) — renovação gerenciada** — só funciona para certificados **emitidos pelo próprio ACM**. Certificados de CA externa **importados** no ACM exigem monitoramento (via EventBridge) e **rotação manual**, mesmo residindo no ACM.
9. **S3 Object Lock (modo Compliance) + Legal Hold** — única forma de garantir imutabilidade real e obrigatória (WORM) por tempo indefinido, com controle granular via IAM de quem pode remover o hold e excluir depois. Modo Governance permite que usuários com permissão especial sobrescrevam a retenção — mais fraco que o exigido em cenários de conformidade rígida. Versionamento + ACL somente-leitura **não** garante imutabilidade real (permissões podem mudar).
10. **S3 Versioning + MFA Delete** — protege contra **exclusão acidental** (não confundir com retenção regulatória/imutabilidade, que é papel do Object Lock).
11. **AWS Backup** — solução gerenciada e automatizada para políticas de retenção de longo prazo (ex.: 7 anos) em DynamoDB, RDS, EFS etc. PITR do DynamoDB cobre só até 35 dias — insuficiente para retenção plurianual.
12. **AWS Config + EventBridge + SNS** — a regra gerenciada `acm-certificate-expiration-check` do AWS Config monitora certificados perto de expirar e, junto com EventBridge, aciona notificações via SNS sem código customizado — alternativa gerenciada ao monitoramento manual via Lambda. Trusted Advisor não monitora expiração de certificados ACM.
13. **Compartilhamento seguro de AMI criptografada entre contas** — ajustar `launchPermission` da AMI para a conta destino **e** atualizar a política da CMK original do KMS para permitir `kms:Decrypt` por essa conta — nunca tornar a AMI pública nem migrar para uma chave KMS de propriedade do parceiro.

## Banco de Dados

14. **RDS Read Replica** — resolve gargalo de **leitura**; deve ter os mesmos recursos de computação/armazenamento da origem para não virar novo gargalo. Multi-AZ **não** distribui leitura — a instância standby fica inacessível para consultas e serve só para failover.
15. **RDS Multi-AZ vs. Read Replica** *(pegadinha recorrente)* — Multi-AZ = alta disponibilidade/failover síncrono; Read Replica = performance de leitura assíncrona. A instância standby de um Multi-AZ nunca deve ser usada como banco de staging.
16. **Amazon RDS Proxy** — resolve esgotamento de conexões simultâneas (sintoma: timeouts de conexão apesar de CPU/memória/disco baixos), mas **não resolve indisponibilidade total do banco** durante um período de manutenção/update.
17. **Amazon Aurora — Database Cloning** — cria uma cópia quase instantânea do banco de produção para ambientes de staging sob demanda, sem impactar performance e sem usar `mysqldump` (lento e gerador de latência).
18. **DynamoDB — modo de capacidade sob demanda** — escala instantaneamente para tráfego imprevisível com picos rápidos (ex.: alto de noite, baixo de manhã), cobrando por uso real; capacidade provisionada + auto scaling pode não reagir a tempo a picos súbitos. Tabelas globais servem para DR/replicação multi-região, não para absorver picos de tráfego local; GSI melhora consultas, não custo/tráfego.
19. **DynamoDB PITR** — restaura a qualquer ponto dos últimos 35 dias, com RPO de segundos/minutos — ideal para RPO de 15min/RTO de 1h por corrupção de dados. Não serve para retenção regulatória de anos (isso é AWS Backup).
20. **Captura de mudanças em RDS (sem eventos nativos)** — o Amazon RDS **não emite eventos nativos** para EventBridge, SNS ou para acionar Lambda diretamente. Para reagir a mudanças (ex.: registro vendido), é preciso um mecanismo intermediário: trigger no banco gravando em tabela de eventos + Lambda com polling periódico, **ou** AWS DMS com Change Data Capture (CDC) — ambos publicando em SQS para os sistemas de destino consumirem.

## Armazenamento

21. **Classes de armazenamento S3** *(reforço)* — Standard-IA mantém acesso **imediato** e alta durabilidade multi-AZ a custo menor que Standard, ideal quando o acesso cai após um período mas ainda precisa ser instantâneo; One Zone-IA não serve para dados críticos (uma única AZ); Glacier não atende requisito de acesso imediato.
22. **Amazon FSx for Windows File Server** *(reforço)* — sempre a resposta certa quando o requisito envolve SMB nativo + integração com Active Directory + alta disponibilidade multi-AZ (ex.: migração de SharePoint). S3 não pode ser montado como volume de arquivos Windows; EFS é NFS/Linux, sem suporte nativo a SMB/AD; Storage Gateway não replica a mesma disponibilidade/integração nativa do FSx.
23. **Amazon FSx for Lustre** *(reforço)* — único serviço totalmente gerenciado com suporte nativo ao protocolo Lustre; EFS, EC2 com compartilhamento manual e Storage Gateway não suportam Lustre.
24. **VPC Gateway Endpoint para S3** *(reforço central deste simulado)* — resposta padrão tanto para "tráfego 100% privado" (compliance) quanto para "reduzir custo de transferência de dados" dentro da mesma região — NAT Gateway e Internet Gateway sempre envolvem rota pública/custo de transferência que o Gateway Endpoint elimina. S3 é um serviço global — não é possível "criar um bucket em uma sub-rede" nem "em uma sub-rede privada".
25. **AWS DataSync + agente on-premises** — para automatizar migração de arquivos de um servidor SFTP/NFS local para EFS, é necessário instalar o agente DataSync on-premises e criar uma configuração de "location" para a origem — lançar a instância na mesma AZ do EFS ou criar volumes EBS extras não automatiza nada.
26. **AWS Snowball Edge Storage Optimized** — quando não há largura de banda de rede disponível para grandes volumes (dezenas de TB), é a única opção viável entre as ferramentas de transferência via rede (DataSync, DMS); Snowcone tem capacidade menor (~8TB), insuficiente para cargas maiores.
27. **S3 + CloudFront + Origin Access Identity (OAI)** — padrão de hospedagem de site estático seguro e de baixo custo: bucket privado, OAI restringe acesso só ao CloudFront, upload via CLI para sites raramente atualizados. Mais simples e barato que Lightsail, EC2+ALB ou bucket público com AWS Transfer for SFTP.

## Rede e Entrega de Conteúdo

28. **NAT Gateway gerenciado por AZ** — para acesso de saída à internet de sub-redes privadas em VPC multi-AZ, o padrão correto é **um NAT Gateway gerenciado por AZ** (não instâncias NAT autogerenciadas, não um segundo Internet Gateway — uma VPC só pode ter um —, e não existe "gateway de internet somente de saída" como recurso real).
29. **Amazon CloudFront com origem personalizada (custom origin)** — acelera um site dinâmico com backend on-premises/EC2 sem migrar a infraestrutura, fazendo cache nas edge locations — solução implementável em poucos dias, ao contrário de migrar para S3 (não serve para dinâmico) ou lançar instâncias em outra região (não resolve a latência para outros continentes).
30. **AWS Global Accelerator** — para roteamento eficiente de aplicações **não-HTTP** multi-região (ex.: DNS autogerenciado) usando a rede backbone da AWS com failover automático baseado em saúde — diferente do CloudFront, otimizado para conteúdo HTTP(S) cacheável; roteamento por geolocalização/latência do Route 53 não usa essa rede otimizada.
31. **AWS Shield Advanced + CloudFront** — combinação padrão contra DDoS volumétrico de milhares de IPs: CloudFront absorve/distribui tráfego pelos PoPs; Shield Advanced adiciona mitigação automática e suporte 24x7. GuardDuty apenas detecta, não bloqueia.
32. **AWS WAF vs. AWS Shield** *(reforço)* — WAF trata ataques de camada de aplicação (SQL Injection, XSS); Shield trata DDoS de rede. Nenhum substitui o outro.
33. **AWS Firewall Manager** — gerenciamento centralizado de regras WAF em múltiplas regiões/contas, reduzindo esforço quando a mesma política de segurança precisa valer globalmente.
34. **Gateway Load Balancer (GWLB)** *(reforço)* — indicado especificamente para integrar appliances de firewall de terceiros e inspecionar todo o tráfego antes de chegar aos servidores.
35. **Bastion Host** *(reforço)* — bastion aceita SSH apenas do IP público/externo autorizado; instâncias privadas aceitam SSH apenas do IP **privado** do bastion (nunca do público).
36. **Security Groups em arquitetura de 2 camadas** — camada web precisa de regra de **saída** (outbound) na porta 443 para acessar serviços externos via HTTPS; camada de banco de dados precisa de regra de **entrada** (inbound) na porta do SGBD (ex.: 1433 para SQL Server) vinda especificamente do security group da camada web — nunca o inverso.

## Computação e Containers

37. **AWS Fargate no ECS + Service Auto Scaling + ALB** — resposta padrão para migrar uma aplicação conteinerizada on-premises com mínima alteração de código e mínimo esforço operacional, escalando automaticamente. AWS ParallelCluster é para HPC/batch, não para apps web; EC2 fixo exige gestão manual de infraestrutura.
38. **Application Load Balancer com health check HTTP** — único tipo de load balancer que detecta falhas HTTP de aplicação (erros 5xx) e, combinado com Auto Scaling, substitui instâncias automaticamente sem scripts customizados. Network Load Balancer só opera em camada 4 (TCP) e não tem health check HTTP nativo; `UnhealthyHostCount` do NLB não reflete falhas de aplicação.

## Integração, Mensageria e Streaming

39. **Amazon SQS — Visibility Timeout** — se menor que o tempo real de processamento, a mensagem reaparece na fila e é processada por outra instância antes de ser excluída, causando duplicidade/registros duplicados em bancos downstream. Ajustar (`ChangeMessageVisibility`) para um valor maior que o tempo médio de processamento resolve — criar nova fila, ajustar `WaitTimeSeconds` ou mexer em permissões (`AddPermission`) não resolve.
40. **SQS FIFO + Message Deduplication ID** *(reforço)* — resposta padrão para eliminar duplicidade de processamento vinda de fila padrão, com o menor esforço operacional.
41. **SQS como buffer de resiliência durante indisponibilidade de banco** — uma fila FIFO retendo dados temporariamente durante manutenções/updates de banco, consumida por uma Lambda assim que a conexão for restabelecida, evita perda de dados — armazenamento local (`/tmp`) da Lambda é efêmero e não confiável para esse fim.
42. **SQS como camada de comunicação entre serviços desacoplados** *(reforço)* — API Gateway + Lambda + SQS modernizam comunicação multinível evitando perda de transações sob sobrecarga; SNS não garante persistência/entrega confiável como o SQS.
43. **Amazon MQ (ativo/standby multi-AZ)** — versão gerenciada de brokers ActiveMQ/RabbitMQ com failover automático nativo; preferível a configurar o próprio ActiveMQ em EC2 ou fazer replicação manual de banco, que aumentam complexidade operacional. Amazon MQ não tem integração nativa direta com Lambda como fonte de invocação.
44. **CloudWatch Logs — assinatura direta (subscription filter)** — forma mais simples e gerenciada de transmitir logs em tempo real para o OpenSearch Service, sem agentes instalados em servidores, sem Lambda customizada, e mais simples que um Kinesis Data Firehose intermediário quando a integração direta está disponível.
45. **API Gateway + Kinesis Data Analytics** — para ingestão via API REST + processamento contínuo de streaming em tempo real (ex.: rastreamento de localização), integrando depois com plataforma analítica existente — diferente de Athena/Redshift/QuickSight, voltados a análise histórica, não streaming.
46. **API Gateway → Kinesis Data Streams → Kinesis Data Firehose (com Lambda de transformação) → S3** — arquitetura de ingestão em tempo real totalmente gerenciada (API + transformação em trânsito + armazenamento), sem necessidade de hospedar a API em EC2 nem usar AWS Glue (voltado a ETL em lote).
47. **AWS Glue — Job Bookmarks** *(reforço)* — rastreiam o progresso de execuções anteriores para processar só dados novos, evitando reprocessamento; `FindMatches` identifica duplicados dentro dos dados já existentes, não controla o que já foi processado; `NumberOfWorkers` afeta desempenho, não escopo de dados.
48. **SQS + AMI + launch template + Auto Scaling por tamanho de fila** — padrão de processamento paralelo sem estado com itens de trabalho armazenados de forma durável: escalar o ASG pelo número de itens na fila é a métrica mais precisa (melhor que uso de CPU/rede). SNS não armazena mensagens de forma durável, arriscando perda de trabalhos.

## Upload e Processamento de Mídia

49. **URL pré-assinada do S3 + S3 Event Notifications → Lambda** *(reforço)* — padrão de desacoplamento para upload de imagens: o navegador envia direto ao S3 (sem passar pelo servidor web), e o redimensionamento ocorre de forma assíncrona via evento, reduzindo lentidão percebida e acoplamento.
50. **Separação S3 (blob) + DynamoDB (metadados) + Lambda (processamento)** — padrão para apps de mídia gerada pelo usuário (vídeo, imagem): S3 para os arquivos binários, DynamoDB para metadados estruturados, Lambda processando sob demanda — DynamoDB isolado não deve armazenar arquivos binários grandes; Kinesis Data Firehose não é destinado a processar/armazenar arquivos de mídia.

## Machine Learning

51. **Amazon Textract + Amazon Comprehend Medical** *(reforço)* — combinação padrão para extrair texto de documentos (PDF/imagem) e identificar PHI automaticamente, sem treinar modelo próprio. Rekognition é para imagem/vídeo, não OCR; SageMaker exigiria treinar/manter modelo customizado desnecessariamente.
52. **Amazon Rekognition + S3 + Lambda sob demanda** — arquitetura serverless para categorização automática de imagens com picos sazonais (lançamentos, campanhas), processando apenas quando há upload — mais econômico que EC2 dedicado ou Auto Scaling por imagem individual.
53. **Amazon Comprehend + S3 + Lambda sob demanda** — mesmo padrão aplicado a análise de sentimento de texto (reviews), acionado por upload no S3, evitando custo de infraestrutura ociosa (EMR batch ou EC2 fixo/dedicado).

## Estratégias de Custo (EC2)

54. **Reserved (carga base) + Spot (picos)** *(padrão mais recorrente deste simulado)* — sempre que a carga tem uma base previsível e contínua mais picos variáveis/tolerantes a interrupção, essa combinação é a mais econômica. On-Demand para tudo é sempre mais caro que essa combinação; instâncias Dedicated têm custo de isolamento físico desnecessário fora de requisitos de conformidade específicos; Spot para a carga base/produção crítica é arriscado por causa de interrupções.
55. **Reserved (produção 24/7) + On-Demand (dev/teste desligados fora do horário)** — quando ambientes não-produtivos serão desligados automaticamente por poucas horas/dia, não compensa comprometê-los com Reserved; On-Demand mantém flexibilidade sem o risco de interrupção do Spot em ambientes de desenvolvimento ativo.

---

### Padrões recorrentes do simulado

- **IAM Role/policy correta > qualquer atalho de credencial**: seja EC2 acessando S3, Lambda sendo invocada por EventBridge, ou compartilhamento de AMI entre contas, a resposta certa é sempre a role/policy mínima e específica — nunca `*`, credenciais copiadas, ou serviços que "não foram feitos para isso" (OpsCenter, lifecycle policy em conta IAM etc.).
- **VPC Gateway Endpoint para S3** resolve tanto exigências de tráfego 100% privado quanto de redução de custo de transferência — o distrator mais comum continua sendo o NAT Gateway (que ainda envolve rota pública/custo).
- **RDS Multi-AZ ≠ Read Replica ≠ RDS Proxy**: disponibilidade/failover, performance de leitura e gerenciamento de conexões são três problemas distintos com três soluções distintas — não misturar.
- **RDS não emite eventos nativos**: qualquer arquitetura que precise reagir a mudanças em uma tabela RDS exige um mecanismo intermediário (trigger+polling ou DMS/CDC), nunca uma integração direta com EventBridge/SNS/Lambda.
- **Reserved + Spot** é o mix de custo dominante neste simulado para cargas com base previsível e picos tolerantes a interrupção — reconhecível sempre que a pergunta menciona "tráfego irregular", "picos durante eventos" ou "otimizar custo sem perder capacidade de pico".
- **Certificados de CA externa no ACM não têm renovação automática** — só certificados emitidos pelo próprio ACM têm esse benefício; import sempre implica monitoramento + rotação manual.
