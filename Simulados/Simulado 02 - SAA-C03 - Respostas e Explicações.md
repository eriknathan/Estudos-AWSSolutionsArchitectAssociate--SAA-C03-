# Simulado 02 - AWS Solutions Architect Associate (SAA-C03) - Respostas e Explicações

## 📋 Gabarito

| Pergunta | Resposta | Pergunta | Resposta | Pergunta | Resposta |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 1 | A | 23 | D | 45 | D |
| 2 | B | 24 | B | 46 | A |
| 3 | D | 25 | C | 47 | D |
| 4 | C | 26 | A | 48 | B |
| 5 | D | 27 | C | 49 | A |
| 6 | D | 28 | C | 50 | B |
| 7 | C | 29 | B, C | 51 | D |
| 8 | C | 30 | A | 52 | B, C, D |
| 9 | A, D | 31 | A, B | 53 | C |
| 10 | A | 32 | C | 54 | C |
| 11 | D | 33 | A | 55 | D |
| 12 | B, E | 34 | D | 56 | D |
| 13 | B, E | 35 | C | 57 | D |
| 14 | D | 36 | D | 58 | A |
| 15 | A | 37 | D | 59 | C |
| 16 | B | 38 | A | 60 | D |
| 17 | D | 39 | B | 61 | C |
| 18 | A | 40 | A | 62 | A |
| 19 | A | 41 | C | 63 | B |
| 20 | C | 42 | B | 64 | A |
| 21 | C | 43 | B | 65 | A, C |
| 22 | D | 44 | B | | |

---

## Pergunta 1 — Domínio: Design cost-optimized architectures
**Resposta correta: A)** Criar uma configuração de ciclo de vida do S3 para transição dos objetos do S3 Standard para o S3 Glacier Deep Archive após 1 mês.

**Por que as outras estão erradas:**
- **B)** *Standard-IA:* ainda cara para retenção indefinida sem acesso após 30 dias.
- **C)** *One Zone-IA:* mais barata, mas armazena em uma única AZ — risco de perda para backup de conformidade.
- **D)** *Intelligent-Tiering:* útil para padrão de acesso imprevisível; aqui o padrão é previsível (frequente só no 1º mês), então transição direta é mais barata.

**Glossário:** S3 Standard; S3 Glacier Deep Archive; S3 One Zone-IA; S3 Standard-IA; S3 Intelligent-Tiering; Ciclo de vida do S3.

**Explicação geral:** Quando o padrão de acesso é previsível (acesso alto só no 1º mês, depois nada, retenção indefinida por conformidade), mover direto para a classe de arquivamento mais barata (Glacier Deep Archive) via lifecycle policy é a opção de menor custo.

**Aplicação na vida real:** Backups de sistemas financeiros e logs de auditoria acessados apenas nos primeiros dias, mas retidos por anos — lifecycle policy S3 Standard → Glacier Deep Archive reduz custo de armazenamento em até 95% sem intervenção manual.

---

## Pergunta 2 — Domínio: Design secure applications and architectures
**Resposta correta: B)** Aplicar uma função IAM à função Lambda com política restrita ao bucket S3 necessário.

**Por que as outras estão erradas:**
- **A)** *Credenciais estáticas no código:* expõe chaves, altamente inseguro.
- **C)** *Política de bucket apenas:* não restringe especificamente à Lambda, pode expor o bucket a outras entidades.
- **D)** *Role com acesso a todos os buckets:* viola o menor privilégio.

**Glossário:** AWS Lambda; IAM Role; Política de bucket S3; Princípio do menor privilégio; Credenciais estáticas.

**Explicação geral:** A prática recomendada é atribuir uma IAM Role à Lambda com política restrita ao recurso específico — elimina credenciais estáticas e aplica o menor privilégio.

**Aplicação na vida real:** Funções Lambda que leem logs, imagens ou dados de integração de um bucket específico devem ter roles dedicadas e escopadas, facilitando auditoria via CloudTrail.

---

## Pergunta 3 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Adicionar atributo de timestamp e configurar TTL no DynamoDB.

**Por que as outras estão erradas:**
- **A)** *Redeploy CloudFormation a cada 30 dias:* manual, complexo e ineficiente.
- **B)** *EC2 + app do Marketplace monitorando Streams:* overhead operacional e custo desnecessários.
- **C)** *DynamoDB Streams + Lambda periódica:* exige desenvolvimento adicional, mais complexo que TTL nativo.

**Glossário:** Amazon DynamoDB; Time-to-Live (TTL); DynamoDB Streams; AWS Lambda.

**Explicação geral:** O TTL do DynamoDB exclui automaticamente itens expirados com base num atributo de timestamp, sem infraestrutura adicional — solução nativa, gratuita e de mínimo esforço para expurgo de dados antigos.

**Aplicação na vida real:** Sessões de usuário, tokens de autenticação e logs de telemetria com validade curta são geridos via TTL, evitando jobs de limpeza manuais e mantendo custo de armazenamento sob controle.

---

## Pergunta 4 — Domínio: Design resilient architectures
**Resposta correta: C)** Amazon EKS com AWS Fargate para computação e Amazon DocumentDB (compatível com MongoDB) para dados.

**Por que as outras estão erradas:**
- **A)** *ECS + EC2 + MongoDB no EC2:* ECS não é Kubernetes nativo; MongoDB autogerenciado aumenta overhead.
- **B)** *ECS + Fargate + DynamoDB:* DynamoDB não é compatível com a API MongoDB, exigiria reescrever a aplicação.
- **D)** *EKS + EC2 + DynamoDB:* mesmo problema de incompatibilidade com MongoDB.

**Glossário:** Amazon EKS; AWS Fargate; Amazon DocumentDB; Amazon ECS; Amazon DynamoDB.

**Explicação geral:** EKS preserva a orquestração Kubernetes nativa sem mudar manifests; Fargate remove gestão de servidores; DocumentDB é compatível com a API do MongoDB, evitando reescrever a camada de dados — atende à exigência de não alterar código nem deployment.

**Aplicação na vida real:** Migração "lift-and-shift modernizado" de workloads Kubernetes on-premises com MongoDB para a AWS, preservando compatibilidade e reduzindo esforço operacional.

---

## Pergunta 5 — Domínio: Design resilient architectures
**Resposta correta: D)** Modificar o ASG para executar 3 instâncias em cada uma de 2 AZs distintas na mesma região.

**Por que as outras estão erradas:**
- **A)** *Launch template para outra região:* não resolve HA imediata, adiciona complexidade multi-região desnecessária.
- **B)** *Round-robin no ALB:* o ALB já distribui eficientemente; não resolve indisponibilidade de AZ.
- **C)** *3 instâncias em 2 regiões:* complexidade desnecessária (DNS global, replicação) para HA dentro de uma região.

**Glossário:** Auto Scaling Group; Application Load Balancer; Zona de Disponibilidade; Alta disponibilidade.

**Explicação geral:** Distribuir instâncias entre múltiplas AZs dentro da mesma região é a forma mais simples de HA sem alterar código — o ALB redireciona automaticamente o tráfego para a AZ saudável em caso de falha.

**Aplicação na vida real:** Padrão básico de resiliência do AWS Well-Architected Framework: nunca rodar uma carga crítica em uma única AZ; distribuir em pelo menos duas é o primeiro passo antes de considerar multi-região.

---

## Pergunta 6 — Domínio: Design resilient architectures
**Resposta correta: D)** AWS Elastic Beanstalk com troca de URL entre ambientes para testes.

**Por que as outras estão erradas:**
- **A)** *EC2 + ASG + ALB manual:* maior esforço de gestão comparado a uma PaaS gerenciada.
- **B)** *S3 estático + Lambda para dinâmico:* S3 não hospeda apps Java/PHP tradicionais nativamente.
- **C)** *Containerizar + AWS Load Balancer Controller:* exige orquestração e gerenciamento complexos.

**Glossário:** AWS Elastic Beanstalk; Auto Scaling; Application Load Balancer; Ambientes de teste (blue/green via swap URL).

**Explicação geral:** Elastic Beanstalk é PaaS gerenciada com suporte nativo a Java/PHP, HA integrada e swap de URL entre ambientes para testar novos recursos com mínimo esforço operacional.

**Aplicação na vida real:** Times que precisam de deploys frequentes e testes A/B ou canário usam Beanstalk para criar ambientes paralelos e trocar o tráfego de produção via troca de URL sem downtime.

---

## Pergunta 7 — Domínio: Design secure applications and architectures
**Resposta correta: C)** CMK no KMS com rotação automática anual + SSE-KMS no bucket.

**Por que as outras estão erradas:**
- **A)** *Importar material de chave do cliente:* complexo e sem benefício claro aqui.
- **B)** *Rotação manual anual:* desnecessário, já que o KMS oferece rotação automática nativa.
- **D)** *SSE-S3:* não permite controle nem garantia de rotação anual pelo usuário.

**Glossário:** AWS KMS; SSE-KMS; SSE-S3; CMK (Customer Managed Key); Rotação automática de chaves.

**Explicação geral:** Uma CMK gerenciada pelo cliente com rotação automática habilitada, usada como padrão de criptografia SSE-KMS do bucket, atende requisito de rotação anual com mínimo esforço operacional.

**Aplicação na vida real:** Setores regulados (financeiro, saúde) usam SSE-KMS com CMK rotacionada automaticamente para atender PCI DSS, HIPAA e ISO 27001 mantendo trilha de auditoria via CloudTrail.

---

## Pergunta 8 — Domínio: Design resilient architectures
**Resposta correta: C)** API Gateway integrado ao AWS Lambda.

**Por que as outras estão erradas:**
- **A)** *API Gateway + EC2 única:* instância única não escala nem é elástica.
- **B)** *ALB + 2 instâncias EC2 fixas:* capacidade fixa não atende picos sazonais.
- **D)** *API hospedada só em EC2:* sem escalabilidade automática.

**Glossário:** Amazon API Gateway; AWS Lambda; Escalabilidade; Elasticidade; Modelo serverless.

**Explicação geral:** API Gateway + Lambda escala automaticamente conforme a demanda, cobra por uso e elimina gestão de servidores — ideal para picos sazonais imprevisíveis.

**Aplicação na vida real:** APIs de cálculo (impostos, frete, preços) com tráfego sazonal (Black Friday, Natal) usam esse padrão serverless para absorver picos sem provisionamento manual.

---

## Pergunta 9 — Domínio: Design high-performing architectures
**Resposta correta: A) e D)** Converter CSV para Apache Parquet via ETL; particionar os dados por data e região no S3.

**Por que as outras estão erradas:**
- **B)** *Kinesis Data Analytics:* voltado a streaming em tempo real, não a consultas batch/ad hoc no Athena.
- **C)** *Reduzir objetos para <126MB:* gera excesso de arquivos pequenos, aumentando overhead.
- **E)** *Objetos grandes e únicos:* força o Athena a escanear mais dados do que o necessário.

**Glossário:** Amazon Athena; Apache Parquet; Particionamento; AWS Glue (ETL); Amazon S3; Overhead.

**Explicação geral:** Formato colunar (Parquet) reduz volume de dados lidos por consulta; particionamento por colunas de filtro comum (data, região) permite ao Athena escanear só o necessário — ambos reduzem tempo de execução, falhas por timeout e custo.

**Aplicação na vida real:** Data lakes de varejo/marketing com petabytes de dados de vendas aplicam conversão para Parquet + particionamento como prática padrão antes de disponibilizar dados para BI e análises ad hoc.

---

## Pergunta 10 — Domínio: Design resilient architectures
**Resposta correta: A)** AWS Transit Gateway na conta central com rotas estáticas para cada VPC.

**Por que as outras estão erradas:**
- **B)** *VPN em cada VPC + VPC de trânsito:* complexo e caro para centenas de VPCs.
- **C)** *VPC Peering ponto a ponto:* não escala (complexidade exponencial), requer atualização manual de rotas em cada VPC.
- **D)** *NAT + Internet Gateway via internet pública:* inseguro, com custo e latência desnecessários.

**Glossário:** AWS Transit Gateway; VPC Peering; VPN Gateway; NAT Gateway; Internet Gateway.

**Explicação geral:** Transit Gateway atua como hub central que conecta centenas de VPCs sem a complexidade combinatória do peering, permitindo governança e roteamento centralizados a partir de uma única conta de rede.

**Aplicação na vida real:** Organizações multi-conta (uma conta por time/projeto) usam Transit Gateway com modelo hub-and-spoke para simplificar conectividade e permitir crescimento sem reconfigurar VPCs existentes.

---

## Pergunta 11 — Domínio: Design resilient architectures
**Resposta correta: D)** Amazon FSx for Windows File Server.

**Por que as outras estão erradas:**
- **A)** *EFS:* suporte a SMB é limitado; não replica a profundidade de integração Windows/ACLs/AD do FSx.
- **B)** *EBS:* volume de bloco preso a uma única instância por vez, não é compartilhável.
- **C)** *Storage Gateway modo volume:* voltado a cenários híbridos, não a compartilhamento simultâneo entre instâncias EC2.

**Glossário:** Amazon FSx for Windows File Server; SMB; Amazon EFS; Amazon EBS; AWS Storage Gateway; Active Directory.

**Explicação geral:** FSx for Windows File Server oferece SMB nativo, permissões NTFS e integração com Active Directory, com acesso simultâneo de múltiplas instâncias EC2 Windows em várias AZs.

**Aplicação na vida real:** Migração de aplicações Windows legadas que dependem de compartilhamento de arquivos com ACLs corporativas e autenticação AD — FSx elimina a necessidade de refatoração.

---

## Pergunta 12 — Domínio: Design resilient architectures
**Resposta correta: B) e E)** DMS para migrar Oracle on-premises → RDS Oracle Multi-AZ; re-hospedar a aplicação no Elastic Beanstalk (.NET) com Multi-AZ.

**Por que as outras estão erradas:**
- **A)** *DMS → DynamoDB:* incompatível com o modelo relacional/PL·SQL do Oracle, exigiria reescrever a aplicação.
- **C)** *Refatorar para Lambda .NET Core:* refatoração profunda, contraria o requisito de mínima alteração.
- **D)** *Replataformar para Amazon Linux AMI:* app é Windows/.NET, incompatível.

**Glossário:** AWS DMS; Amazon RDS for Oracle; Multi-AZ; AWS Elastic Beanstalk; Lift-and-shift.

**Explicação geral:** DMS migra o banco preservando compatibilidade Oracle/PL·SQL; Elastic Beanstalk hospeda a app .NET com HA integrada — combinação de "lift-and-shift otimizado" que minimiza mudanças de código.

**Aplicação na vida real:** Sistemas corporativos legados em .NET + Oracle (ex.: setor financeiro) migram assim para reduzir custo operacional sem reescrever a aplicação.

---

## Pergunta 13 — Domínio: Design resilient architectures
**Resposta correta: B) e E)** S3 envia notificação para fila SQS no upload; Lambda usa a fila SQS como fonte de invocação e exclui a mensagem após processar com sucesso.

**Por que as outras estão erradas:**
- **A)** *EventBridge + SNS + e-mail:* não automatiza o processamento, só notifica.
- **C)** *EC2 monitorando SQS + txt local:* adiciona infraestrutura e complexidade desnecessárias.
- **D)** *Lambda com estado em memória local:* Lambda é stateless por natureza; não garante rastreamento confiável.

**Glossário:** Amazon S3 Event Notifications; Amazon SQS; AWS Lambda (fonte de eventos SQS); Processamento sem estado; Resiliência.

**Explicação geral:** SQS desacopla upload e processamento, oferecendo buffer durável; Lambda consumindo diretamente da fila e excluindo a mensagem só após sucesso garante processamento exatamente uma vez, resiliente e sem estado.

**Aplicação na vida real:** Pipelines de processamento de imagem/mídia (redimensionamento, thumbnails, moderação de conteúdo) usam esse padrão S3 → SQS → Lambda como arquitetura serverless padrão.

---

## Pergunta 14 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Uma conexão Direct Connect + Transit Gateway associando as 3 VPCs.

**Por que as outras estão erradas:**
- **A)** *Dispositivo virtual + VPN IPsec por VPC:* maior latência e complexidade, sem otimizar custo.
- **B)** *3 conexões Site-to-Site VPN:* menor desempenho/latência que Direct Connect para grandes volumes.
- **C)** *3 conexões Direct Connect separadas:* custo desnecessariamente alto quando uma única conexão compartilhada via Transit Gateway resolve.

**Glossário:** AWS Direct Connect; Transit Gateway; VPN Site-to-Site; Latência; Largura de banda.

**Explicação geral:** Uma única conexão Direct Connect, compartilhada entre as VPCs via Transit Gateway, entrega baixa latência e alta largura de banda com o menor custo possível, evitando conexões dedicadas redundantes.

**Aplicação na vida real:** Empresas com múltiplas VPCs (produção, teste, dev) que trocam grandes volumes de dados com o data center consolidam a conectividade em um único Direct Connect + Transit Gateway.

---

## Pergunta 15 — Domínio: Design high-performing architectures
**Resposta correta: A)** AMI referenciando snapshot EBS com restauração rápida habilitada.

**Por que as outras estão erradas:**
- **B)** *EventBridge + AWS Backup lifecycle:* não reduz latência de boot das instâncias.
- **C)** *register-image + Step Functions:* não impacta o tempo de inicialização, só automação de criação de AMI.
- **D)** *DLM + Lambda para trocar AMI no ASG:* gerencia ciclo de vida de snapshots, não acelera o boot.

**Glossário:** AMI; Snapshot EBS; Restauração rápida de snapshot (Fast Snapshot Restore); Auto Scaling.

**Explicação geral:** A restauração rápida de snapshot elimina a latência de "lazy loading" inicial do volume EBS, permitindo que instâncias lançadas a partir dessa AMI iniciem quase instantaneamente — essencial para picos de demanda no Auto Scaling.

**Aplicação na vida real:** E-commerces e plataformas de streaming usam fast snapshot restore para escalar rapidamente durante picos (Black Friday, lançamentos) sem atraso de boot.

---

## Pergunta 16 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** S3 Intelligent-Tiering.

**Por que as outras estão erradas:**
- **A)** *One Zone-IA:* não é resiliente à perda de AZ.
- **C)** *Standard-IA:* padrão de acesso é imprevisível, custo de acesso pode se tornar alto.
- **D)** *Standard:* mais caro para arquivos pouco acessados.

**Glossário:** S3 Intelligent-Tiering; S3 One Zone-IA; S3 Standard-IA; S3 Standard; Padrão de acesso imprevisível.

**Explicação geral:** Intelligent-Tiering monitora o padrão de acesso e move objetos automaticamente entre camadas de custo, mantendo resiliência multi-AZ — ideal quando não se sabe de antemão quais arquivos serão quentes ou frios.

**Aplicação na vida real:** Plataformas de mídia com grandes acervos de vídeos/imagens de popularidade imprevisível usam Intelligent-Tiering para otimizar custo sem gestão manual de lifecycle.

---

## Pergunta 17 — Domínio: Design resilient architectures
**Resposta correta: D)** SQS como buffer + Lambda processa e grava gradualmente no DynamoDB.

**Por que as outras estão erradas:**
- **A)** *DAX:* acelera leituras, não resolve perda de gravações por limite de throughput.
- **B)** *GSI:* melhora consultas, não a capacidade de escrita.
- **C)** *Throttle no API Gateway:** mascara o problema e piora a experiência do usuário sem resolver a causa raiz.

**Glossário:** Amazon SQS; AWS Lambda; Amazon DynamoDB (throughput provisionado); DynamoDB Accelerator (DAX); Throttling; GSI.

**Explicação geral:** Inserir uma fila SQS entre a ingestão e a gravação desacopla o pico de solicitações da capacidade de escrita do DynamoDB, eliminando perda de dados sem aumentar custo do banco nem impactar usuários.

**Aplicação na vida real:** APIs de ingestão de alto volume (pedidos, eventos IoT) usam SQS como buffer para proteger bancos com throughput provisionado limitado.

---

## Pergunta 18 — Domínio: Design cost-optimized architectures
**Resposta correta: A)** Reserved Instances para a capacidade base + Spot Instances para capacidade adicional.

**Por que as outras estão erradas:**
- **B)** *Reserved + On-Demand:* On-Demand é mais caro que Spot para absorver picos.
- **C)** *Só Reserved para capacidade máxima:* gera ociosidade e custo desnecessário fora de pico.
- **D)** *Só Spot para capacidade máxima:* risco de interrupção comprometendo o processamento contínuo.

**Glossário:** Reserved Instances; On-Demand Instances; Spot Instances; Amazon SQS; Escalabilidade.

**Explicação geral:** Combinar capacidade reservada (base estável) com Spot (picos imprevisíveis e tolerantes a interrupção) equilibra custo e continuidade — desde que o processamento via SQS seja resiliente a reprocessamento.

**Aplicação na vida real:** Filas de processamento em lote (renderização, ETL) usam esse mix de instâncias para reduzir custo mantendo throughput sob demanda variável.

---

## Pergunta 19 — Domínio: Design resilient architectures
**Resposta correta: A)** Adicionar réplicas de leitura do Amazon RDS.

**Por que as outras estão erradas:**
- **B)** *Cache DNS do Route 53:* não afeta carga de consultas em banco de dados.
- **C)** *ElastiCache Memcached:* cache complementar, não substitui a necessidade de distribuir leituras estruturadas.
- **D)** *ElastiCache Redis:* mesmo caso — não é solução direta para distribuir carga transacional de leitura no RDS.

**Glossário:** Amazon RDS; Réplica de leitura; Amazon ElastiCache; Amazon Route 53.

**Explicação geral:** Read Replicas distribuem o tráfego de leitura entre múltiplas instâncias sincronizadas com a primária, reduzindo carga sem sacrificar disponibilidade de escrita.

**Aplicação na vida real:** Relatórios em lote e consultas analíticas pesadas são direcionados para réplicas de leitura, mantendo a instância primária livre para transações operacionais.

---

## Pergunta 20 — Domínio: Design resilient architectures
**Resposta correta: C)** Fila do Amazon SQS para comunicação entre microsserviços.

**Por que as outras estão erradas:**
- **A)** *SNS:* pub/sub sem persistência garantida para reprocessamento.
- **B)** *Lambda como "pass-through" de mensagens:* não é mecanismo de mensageria durável nem desacoplado.
- **D)** *DynamoDB + Streams:* voltado a replicação/captura de mudanças, não a mensageria direta entre serviços.

**Glossário:** Amazon SQS; Amazon ECS; Microsserviços; Amazon SNS; DynamoDB Streams; Processamento assíncrono.

**Explicação geral:** SQS desacopla produtores e consumidores com entrega confiável e tolerância a falhas, ideal quando a ordem de processamento não é crítica — permite paralelismo e resiliência entre microsserviços no ECS.

**Aplicação na vida real:** Arquiteturas de e-commerce com microsserviços (pedidos, estoque, pagamento) usam SQS para que falhas em um serviço não bloqueiem os demais.

---

## Pergunta 21 — Domínio: Design secure applications and architectures
**Resposta correta: C)** CloudFront + S3 com Origin Access Identity (OAI) e AWS WAF habilitado na distribuição.

**Por que as outras estão erradas:**
- **A)** *Encaminhar requisições ao WAF manualmente:* o WAF já é integrado nativamente ao CloudFront, não requer esse passo.
- **B)** *Bucket policy aceitando apenas o ARN do WAF:* WAF não faz requisições diretas ao S3, não possui ARN aplicável.
- **D)** *Security group para IPs do CloudFront:* security groups não se aplicam a buckets S3.

**Glossário:** Origin Access Identity (OAI); AWS WAF; Amazon CloudFront; Amazon S3; Política de bucket.

**Explicação geral:** OAI garante que só o CloudFront acesse o bucket S3 (bloqueando acesso direto); WAF na distribuição CloudFront inspeciona todo o tráfego antes de chegar à origem — combinação padrão de segurança para sites estáticos.

**Aplicação na vida real:** Sites estáticos corporativos ou governamentais usam OAI + WAF para blindar o bucket de origem e barrar tráfego malicioso na borda.

---

## Pergunta 22 — Domínio: Design high-performing architectures
**Resposta correta: D)** Amazon DynamoDB Accelerator (DAX).

**Por que as outras estão erradas:**
- **A)** *ElastiCache Redis:* exige integração manual no código, maior esforço operacional.
- **B)** *Tabelas globais:* replicação multi-região para DR, não otimiza leitura local.
- **C)** *ElastiCache Memcached:* mesmo problema de integração manual do Redis.

**Glossário:** DynamoDB Accelerator (DAX); Amazon ElastiCache; DynamoDB Global Tables; Latência.

**Explicação geral:** DAX é um cache totalmente gerenciado e integrado nativamente ao DynamoDB (mesmo SDK), reduzindo latência de leitura de milissegundos para microssegundos sem alterar significativamente o código nem exigir gestão de cluster separado.

**Aplicação na vida real:** Catálogos de mídia/streaming com picos de leitura simultânea (estreias) usam DAX para manter respostas rápidas sem overhead de administração.

---

## Pergunta 23 — Domínio: Design resilient architectures
**Resposta correta: D)** SQS entre remetente e processador + Dead-Letter Queue (DLQ).

**Por que as outras estão erradas:**
- **A)** *Kinesis Data Streams + KCL:* voltado a streaming contínuo, não a retenção simples com reprocessamento isolado de falhas.
- **B)** *EC2 + Redis:* exige gestão manual de infraestrutura e não tem DLQ nativa.
- **C)** *SNS:* não garante retenção/reprocessamento de mensagens não entregues.

**Glossário:** Amazon SQS; Dead-Letter Queue (DLQ); Amazon Kinesis Data Streams; Amazon SNS; Redis.

**Explicação geral:** SQS retém mensagens por até 14 dias (cobrindo a janela de até 2 dias de processamento) e a DLQ isola mensagens com falha repetida sem bloquear o fluxo principal — solução gerenciada e resiliente.

**Aplicação na vida real:** Integrações assíncronas entre sistemas (ex.: módulo de pedidos → faturamento) usam SQS + DLQ para garantir que falhas pontuais não travem o processamento geral nem percam dados.

---

## Pergunta 24 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** Amazon S3 Standard.

**Por que as outras estão erradas:**
- **A)** *OpenSearch Service:* voltado a busca/análise, custo e complexidade desnecessários para simples armazenamento.
- **C)** *RDS for PostgreSQL:* solução mais cara e complexa que o necessário.
- **D)** *S3 Glacier:* recuperação em minutos/horas, não em milissegundos como exigido.

**Glossário:** Amazon S3 Standard; Amazon S3 Glacier; Amazon OpenSearch Service; Amazon RDS; Recuperação em milissegundos.

**Explicação geral:** Para pequeno volume (300MB/mês) com exigência de recuperação imediata e retenção de 30 dias, S3 Standard equilibra custo baixo com acesso instantâneo — Glacier seria mais barato, mas não atende ao requisito de latência.

**Aplicação na vida real:** Planos de continuidade de negócio para pequenos volumes de dados críticos usam S3 Standard com lifecycle de expiração após 30 dias.

---

## Pergunta 25 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Bucket policy negando PutObject sem o cabeçalho x-amz-server-side-encryption.

**Por que as outras estão erradas:**
- **A) e D)** *x-amz-acl:* controla permissões/visibilidade, não criptografia.
- **B)** *aws:SecureTransport:* garante HTTPS (dados em trânsito), não criptografia em repouso.

**Glossário:** x-amz-server-side-encryption; x-amz-acl; aws:SecureTransport; Bucket Policy; PutObject.

**Explicação geral:** Negar uploads sem o cabeçalho de criptografia do lado do servidor força que todo objeto gravado no bucket seja criptografado em repouso, atendendo compliance de forma automática e sem depender de disciplina do desenvolvedor.

**Aplicação na vida real:** Empresas reguladas (financeiro, saúde) usam essa bucket policy para eliminar o risco de uploads não criptografados via scripts ou integrações externas.

---

## Pergunta 26 — Domínio: Design secure applications and architectures
**Resposta correta: A)** Autorizador de pool de usuários do Amazon Cognito no API Gateway.

**Por que as outras estão erradas:**
- **B)** *E-mail no header + Lambda valida:* adiciona complexidade e desenvolvimento customizado.
- **C)** *API key por usuário + Lambda:* exige gerenciamento manual de chaves.
- **D)** *Lambda authorizer genérico:* mais overhead que a integração nativa do Cognito.

**Glossário:** Amazon Cognito (user pool); Autorizador do API Gateway; Token JWT; Overhead operacional.

**Explicação geral:** O Cognito como autorizador nativo do API Gateway valida tokens automaticamente sem função Lambda intermediária, reduzindo esforço de desenvolvimento e mantendo segurança gerenciada pela AWS.

**Aplicação na vida real:** Backends de apps móveis/web com login via Cognito usam esse autorizador nativo para proteger endpoints sem código de validação customizado.

---

## Pergunta 27 — Domínio: Design secure applications and architectures
**Resposta correta: C)** IAM Role específica para o bucket, atribuída como taskRoleArn na definição da tarefa ECS.

**Por que as outras estão erradas:**
- **A)** *Usuário IAM + relançar instâncias:* credenciais estáticas, prática insegura e desnecessária.
- **B)** *"Função IAM associada ao S3":* não existe esse conceito; permissão deve estar na role da tarefa.
- **D)** *Security group:* controla tráfego de rede, não permissões de API para S3.

**Glossário:** taskRoleArn; IAM Role; Amazon ECS; Amazon S3; Menor privilégio.

**Explicação geral:** A prática recomendada no ECS é atribuir uma IAM Role à definição da tarefa (taskRoleArn), concedendo credenciais temporárias e escopadas ao container em execução, sem uso de credenciais estáticas.

**Aplicação na vida real:** Aplicações conteinerizadas que processam imagens/documentos e gravam no S3 usam taskRoleArn para acesso seguro e auditável.

---

## Pergunta 28 — Domínio: Design secure applications and architectures
**Resposta correta: C)** VPC Gateway Endpoint para S3 + bucket policy restrita ao role da EC2 e ao endpoint da VPC.

**Por que as outras estão erradas:**
- **A)** *ip-ranges.json + rota manual:* esse arquivo traz IPs públicos, não privados; abordagem desnecessariamente complexa.
- **B)** *VPC Endpoint tipo interface:* S3 usa endpoint tipo gateway, não interface.
- **D)** *nslookup + rota manual:* complexo e não recomendado pela AWS.

**Glossário:** VPC Gateway Endpoint; VPC Interface Endpoint; IAM Role; Bucket Policy; aws:SourceVpce.

**Explicação geral:** O Gateway Endpoint para S3 mantém o tráfego 100% dentro da rede AWS; combinado com bucket policy restringindo a role da EC2 e a condição de origem do endpoint, garante acesso privado e exclusivo, sem NAT/Internet Gateway.

**Aplicação na vida real:** Setores regulados usam VPC Gateway Endpoint + bucket policy restritiva para atender exigências de tráfego 100% privado (LGPD, PCI-DSS).

---

## Pergunta 29 — Domínio: Design resilient architectures
**Resposta correta: B) e C)** Configurar storage auto scaling no RDS for Oracle; configurar o ASG para escalar com base na CPU média.

**Por que as outras estão erradas:**
- **A)** *Migrar para Aurora:* Aurora não suporta PL/SQL, incompatível com a aplicação Oracle existente.
- **D)** *Memória livre média:* CPU é a métrica mais usual e recomendada para esse cenário de tráfego crescente.
- **E)** *Alarme de espaço em disco:* apenas notifica, não escala automaticamente.

**Glossário:** RDS Storage Auto Scaling; Auto Scaling Group; Métrica de CPU média; Amazon RDS for Oracle.

**Explicação geral:** Storage auto scaling evita falha por falta de espaço no RDS; ASG baseado em CPU média ajusta a capacidade de computação dinamicamente — juntos resolvem os dois gargalos (armazenamento e processamento) sem migrar a aplicação.

**Aplicação na vida real:** Aplicações Oracle legadas que não podem migrar para Aurora usam essa combinação nativa do RDS + ASG para escalar com tráfego crescente e imprevisível.

---

## Pergunta 30 — Domínio: Design secure applications and architectures
**Resposta correta: A)** Criar uma IAM Role com acesso ao bucket e anexá-la às instâncias EC2.

**Por que as outras estão erradas:**
- **B)** *Política IAM anexada diretamente à instância:* não é possível; políticas se anexam a roles/usuários/grupos.
- **C)** *Grupo IAM associado a instâncias:* grupos IAM são para usuários, não para instâncias EC2.
- **D)** *Usuário IAM com credenciais manuais:* prática insegura, sem rotação automática.

**Glossário:** IAM Role; Instância EC2; Credenciais temporárias; Rotação automática de permissões.

**Explicação geral:** Roles IAM atribuídas a instâncias EC2 fornecem credenciais temporárias renovadas automaticamente pela AWS, eliminando a necessidade de armazenar ou rotacionar credenciais manualmente.

**Aplicação na vida real:** Prática padrão em qualquer workload EC2 que acessa S3: usar instance role em vez de qualquer forma de credencial estática.

---

## Pergunta 31 — Domínio: Design secure applications and architectures
**Resposta correta: A) e B)** Usage plan com API key compartilhada com usuários legítimos; regra do AWS WAF para bloquear tráfego malicioso.

**Por que as outras estão erradas:**
- **C)** *IAM role por usuário:* inviável e não escalável para controlar acesso público de API.
- **D)** *Lógica de bloqueio de IP dentro do Lambda:* impacta performance/escalabilidade da função; deve ser tratado antes do Lambda.
- **E)** *Converter API pública em privada:* inviabiliza o acesso público necessário à aplicação.

**Glossário:** Usage Plan; Chave de API; AWS WAF; API privada; Botnet.

**Explicação geral:** WAF filtra tráfego malicioso na borda antes de atingir o backend; usage plan com API key limita e autentica quem pode consumir a API — combinação que protege sem afetar usuários legítimos.

**Aplicação na vida real:** APIs públicas de parceiros/integrações usam WAF + usage plans/API keys como primeira linha de defesa contra abuso automatizado.

---

## Pergunta 32 — Domínio: Design secure applications and architectures
**Resposta correta: C)** AWS Lake Formation + conexão JDBC do Glue para o RDS + registro do bucket S3 no Lake Formation.

**Por que as outras estão erradas:**
- **A)** *Redshift + Lambda copiando periodicamente:* aumenta complexidade e exige sincronização constante entre sistemas.
- **B)** *Migrar tudo para RDS:* RDS não é ideal para grandes volumes de dados não estruturados do S3.
- **D)** *Lambda copia RDS→S3 + Glue crawler + Athena + políticas S3:* controle de permissões fragmentado entre serviços, maior overhead.

**Glossário:** AWS Lake Formation; AWS Glue (conexão JDBC); Amazon Athena; Amazon Redshift; Permissões granulares de data lake.

**Explicação geral:** Lake Formation centraliza governança e permissões granulares sobre dados de múltiplas fontes (S3 e RDS via Glue) sem duplicar ou mover dados, atendendo à necessidade de acesso controlado por múltiplas equipes com mínimo esforço operacional.

**Aplicação na vida real:** Varejistas com dados de compras (S3) e cadastro de clientes (RDS) usam Lake Formation para dar acesso controlado a equipes de marketing, vendas e analytics a partir de uma única camada de governança.

---

## Pergunta 33 — Domínio: Design high-performing architectures
**Resposta correta: A)** Amazon S3 com Amazon CloudFront.

**Por que as outras estão erradas:**
- **B)** *DynamoDB:* não é feito para armazenar arquivos binários estáticos.
- **C)** *EBS:* preso a uma instância, sem distribuição global.
- **D)** *RDS Multi-AZ:* banco relacional, não serve para hospedar imagens.

**Glossário:** Amazon S3; Amazon CloudFront; Amazon DynamoDB; Amazon EBS; Amazon RDS.

**Explicação geral:** S3 armazena os objetos de forma durável e barata; CloudFront distribui via edge locations globais, reduzindo latência e custo de tráfego para usuários em qualquer região.

**Aplicação na vida real:** Catálogos de produtos de e-commerce hospedam imagens no S3 e as servem via CloudFront para garantir carregamento rápido em qualquer país.

---

## Pergunta 34 — Domínio: Design secure applications and architectures
**Resposta correta: D)** IAM Role com permissão de leitura específica no Parameter Store + permissão Decrypt no KMS, atribuída à instância EC2.

**Por que as outras estão erradas:**
- **A) e C)** *Trust relationship IAM entre Parameter Store/RDS e EC2:* não é assim que o acesso é controlado; o controle é via permissões IAM da role da instância.
- **B)** *Usuário IAM com permissões administrativas:* viola o menor privilégio, expõe credenciais estáticas.

**Glossário:** AWS Systems Manager Parameter Store; AWS KMS; IAM Role; Menor privilégio; Decrypt.

**Explicação geral:** Uma role IAM restrita ao parâmetro específico e à permissão de decrypt na chave KMS usada, atribuída à instância EC2, garante acesso seguro e mínimo às credenciais do banco sem exposição de segredos em texto plano.

**Aplicação na vida real:** Aplicações que buscam credenciais de banco no boot usam Parameter Store criptografado + role restrita, auditável via CloudTrail e IAM Access Analyzer.

---

## Pergunta 35 — Domínio: Design high-performing architectures
**Resposta correta: C)** Amazon CloudFront com o bucket S3 como origem.

**Por que as outras estão erradas:**
- **A)** *URLs preassinadas:* controla acesso, não otimiza latência/distribuição global.
- **B)** *Route 53 geoproximidade:* roteia DNS, mas não distribui/cacheia conteúdo.
- **D)** *Replicação entre regiões para todas as regiões:* não otimiza latência de entrega nem é escalável/econômico.

**Glossário:** Amazon CloudFront; Pontos de Presença (PoPs); Amazon Route 53; Replicação entre regiões (CRR); URLs preassinadas.

**Explicação geral:** CloudFront fazendo cache do conteúdo estático do S3 em edge locations globais entrega páginas HTML rapidamente a milhões de usuários, sem replicar infraestrutura em múltiplas regiões.

**Aplicação na vida real:** Eventos globais (esportivos, corporativos) que publicam relatórios diários usam CloudFront + S3 para garantir baixa latência mundial com custo controlado.

---

## Pergunta 36 — Domínio: Design secure applications and architectures
**Resposta correta: D)** Endpoint de VPC (Gateway Endpoint) para o DynamoDB.

**Por que as outras estão erradas:**
- **A)** *Internet Gateway:* expõe o tráfego à internet pública.
- **B) e C)** *NAT Gateway / instância NAT:* o tráfego ainda sai para a internet, mesmo que via NAT.

**Glossário:** VPC Endpoint (Gateway); Internet Gateway; NAT Gateway; Instância NAT; Amazon DynamoDB.

**Explicação geral:** O VPC Gateway Endpoint para DynamoDB cria uma rota privada dentro da rede AWS, eliminando qualquer necessidade de saída para a internet — a única opção entre as listadas que garante 100% de tráfego interno.

**Aplicação na vida real:** Aplicações financeiras em sub-redes privadas usam VPC endpoints para acessar DynamoDB sem expor tráfego à internet, atendendo requisitos de segurança e reduzindo custo de NAT Gateway.

---

## Pergunta 37 — Domínio: Design resilient architectures
**Resposta correta: D)** Amazon S3 com a classe S3 Glacier.

**Por que as outras estão erradas:**
- **A)** *EFS:* mais caro para grandes volumes de arquivos estáticos, não otimiza custo de arquivamento.
- **B)** *RDS:* banco relacional, não serve para dados não estruturados como vídeo/imagem.
- **C)** *EBS:* preso a uma instância, sem escalabilidade nem custo adequado para picos e crescimento.

**Glossário:** Amazon S3; S3 Glacier; Amazon EFS; Amazon RDS; Amazon EBS; Arquivamento de longo prazo.

**Explicação geral:** S3 escala automaticamente para grandes volumes com alta durabilidade; Glacier reduz drasticamente o custo de arquivamento de longo prazo para conteúdo raramente acessado.

**Aplicação na vida real:** Empresas de mídia com acervos crescentes de vídeo movem conteúdo antigo do S3 Standard para Glacier via lifecycle policy, reduzindo custo sem perder os dados.

---

## Pergunta 38 — Domínio: Design high-performing architectures
**Resposta correta: A)** Amazon RDS Proxy entre a Lambda e o Aurora PostgreSQL.

**Por que as outras estão erradas:**
- **B)** *Migrar para DynamoDB via DMS:* reescrita significativa da aplicação, contraria requisito de mínima alteração.
- **C)** *Concorrência provisionada + banco global multi-região:* não resolve o excesso de conexões simultâneas.
- **D)** *Read replica em outra região + query string no API GW:* não gerencia pool de conexões nem resolve gravações.

**Glossário:** Amazon RDS Proxy; AWS Lambda; Amazon Aurora PostgreSQL; Pool de conexões.

**Explicação geral:** RDS Proxy reutiliza e agrupa conexões entre as invocações concorrentes de Lambda, evitando esgotamento de conexões no banco durante picos — exige apenas trocar o endpoint de conexão na função Lambda.

**Aplicação na vida real:** Backends serverless (API Gateway + Lambda + RDS/Aurora) com picos de tráfego usam RDS Proxy como prática padrão para evitar timeouts de conexão.

---

## Pergunta 39 — Domínio: Design secure applications and architectures
**Resposta correta: B)** AWS Shield Advanced.

**Por que as outras estão erradas:**
- **A)** *GuardDuty:* detecta ameaças, não mitiga DDoS ativamente.
- **C)** *Macie:* focado em descoberta/proteção de dados sensíveis no S3, não DDoS.
- **D)** *Amazon Inspector:* avaliação de vulnerabilidades em EC2/contêineres, não proteção DDoS.

**Glossário:** AWS Shield Advanced; AWS Shield Standard; Amazon GuardDuty; Amazon Macie; Amazon Inspector; DDoS.

**Explicação geral:** Shield Advanced oferece mitigação automática de ataques DDoS volumosos, monitoramento contínuo e suporte 24x7 do DDoS Response Team, protegendo o ALB sem impacto operacional perceptível.

**Aplicação na vida real:** Portais públicos de alto tráfego (e-commerce, eventos) habilitam Shield Advanced sobre ALB/CloudFront para garantir continuidade durante picos ou ataques.

---

## Pergunta 40 — Domínio: Design resilient architectures
**Resposta correta: A)** ASG + fila SQS + instâncias EC2 consumindo mensagens assincronamente.

**Por que as outras estão erradas:**
- **B)** *SNS + Lambda + SSM Run Command:* não garante processamento confiável nem reprocessamento automático.
- **C)** *ALB direto sem fila:* não persiste solicitações em caso de falha, sem reprocessamento.
- **D)** *EventBridge + tarefas ECS:* não oferece a mesma garantia de persistência/reprocessamento que uma fila.

**Glossário:** Amazon SQS; Auto Scaling Group; Amazon SNS; Amazon EventBridge; Amazon ECS; Processamento assíncrono.

**Explicação geral:** Desacoplar a ingestão de pedidos via SQS garante que nenhuma solicitação seja perdida em caso de falha nas instâncias — as mensagens permanecem na fila até serem processadas com sucesso, e o ASG garante capacidade de consumo.

**Aplicação na vida real:** Sistemas de pedidos e-commerce usam fila SQS entre front-end e processamento para garantir resiliência e reprocessamento automático sem intervenção manual.

---

## Pergunta 41 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Política de Controle de Serviço (SCP) na unidade organizacional raiz.

**Por que as outras estão erradas:**
- **A)** *Cross-account roles em cada conta:* não escalável, requer configuração individual.
- **B)** *Security group:* controla tráfego de rede, não permissões de serviço/ação.
- **D)** *ACL:* usada para tráfego de rede ou objetos S3, não para restringir serviços no nível organizacional.

**Glossário:** AWS Organizations; Service Control Policy (SCP); Cross-account roles; ACL; Governança centralizada.

**Explicação geral:** SCPs aplicadas na raiz da organização definem o teto máximo de permissões para todas as contas-filhas automaticamente, garantindo governança centralizada, consistente e escalável sem configuração por conta.

**Aplicação na vida real:** Empresas com múltiplas contas (prod/dev/test) usam SCPs para bloquear serviços não aprovados ou regiões fora de política em toda a organização de uma vez.

---

## Pergunta 42 — Domínio: Design high-performing architectures
**Resposta correta: B)** S3 (estático) + CloudFront + API Gateway + Lambda + DynamoDB.

**Por que as outras estão erradas:**
- **A)** *EC2 + ASG + 2 ALBs + RDS MySQL:* maior esforço operacional de gestão de infraestrutura.
- **C)** *EKS + Cluster Autoscaler + RDS MySQL:* exige gerenciar cluster Kubernetes, mais complexo.
- **D)** *Múltiplos buckets S3 + dados de pedidos no S3:* S3 não é adequado para dados transacionais.

**Glossário:** Amazon S3; Amazon CloudFront; Amazon API Gateway; AWS Lambda; Amazon DynamoDB; Arquitetura serverless.

**Explicação geral:** Arquitetura 100% serverless (S3+CloudFront para front-end estático, API Gateway+Lambda para backend, DynamoDB para dados) escala automaticamente para milhões de requisições/hora com latência mínima e sem gestão de servidores.

**Aplicação na vida real:** Sites de "oferta do dia" com picos extremos e imprevisíveis usam esse padrão serverless para absorver tráfego sem provisionamento manual, pagando apenas pelo uso.

---

## Pergunta 43 — Domínio: Design resilient architectures
**Resposta correta: B)** Amazon ElastiCache para armazenar dados de sessão de forma distribuída.

**Por que as outras estão erradas:**
- **A)** *Session Manager do Systems Manager:* ferramenta de acesso remoto a instâncias, não gerenciamento de sessão de aplicação.
- **C)** *STS GetSessionToken:* gera credenciais temporárias de acesso à AWS, não dados de sessão de usuário.
- **D)** *Sticky sessions do ALB:* cria dependência de uma instância específica, prejudicando a escalabilidade horizontal.

**Glossário:** Amazon ElastiCache; Afinidade de sessão (sticky sessions); AWS STS; Escalabilidade horizontal; Dados de sessão.

**Explicação geral:** ElastiCache centraliza os dados de sessão em uma camada compartilhada acessível por todas as instâncias, eliminando a dependência de uma instância específica (sticky sessions) e permitindo real escalabilidade horizontal.

**Aplicação na vida real:** E-commerces com ASG dinâmico usam ElastiCache (Redis) para manter carrinho de compras e login do usuário consistentes independentemente de qual instância atende a requisição.

---

## Pergunta 44 — Domínio: Design high-performing architectures
**Resposta correta: B)** Amazon FSx for Lustre integrado com o Amazon S3.

**Por que as outras estão erradas:**
- **A)** *S3 Glacier + EBS:* Glacier tem alta latência; EBS não é compartilhável entre múltiplas instâncias.
- **C)** *Bucket S3 + endpoint VPC + EBS gp2:* EBS gp2 não é compartilhado, não atende acesso concorrente HPC.
- **D)** *FSx for Windows + S3:* otimizado para Windows/SMB, não para workloads Linux HPC.

**Glossário:** Amazon FSx for Lustre; Amazon S3; HPC (High Performance Computing); Amazon EBS; Amazon FSx for Windows File Server.

**Explicação geral:** FSx for Lustre oferece um sistema de arquivos paralelo de altíssimo desempenho com acesso concorrente de múltiplas instâncias, integrado nativamente ao S3 para persistência durável dos resultados — ideal para HPC com Spot Instances.

**Aplicação na vida real:** Simulações de risco financeiro, renderização e pesquisa científica usam FSx for Lustre + S3 para I/O paralelo de alta performance com persistência econômica.

---

## Pergunta 45 — Domínio: Design high-performing architectures
**Resposta correta: D)** CloudFront com o ALB como origem, cache baseado no cabeçalho Accept-Language.

**Por que as outras estão erradas:**
- **A)** *NGINX em cada região + Route 53 geolocalização:* replica infraestrutura, complexidade operacional alta.
- **B)** *API Gateway integrado ao ALB com cache:* mais voltado a arquiteturas de API, não a sites dinâmicos completos.
- **C)** *Substituir por S3 estático:* aplicação é dinâmica, S3 não hospeda backend com lógica de servidor.

**Glossário:** Amazon CloudFront (origem custom); Accept-Language; Application Load Balancer; Amazon Route 53.

**Explicação geral:** CloudFront com o ALB como origem reduz latência global para conteúdo dinâmico via cache nas edge locations, sem replicar toda a infraestrutura em múltiplas regiões — a personalização por idioma é feita pelo cabeçalho Accept-Language.

**Aplicação na vida real:** Aplicações dinâmicas com usuários globais e backend centralizado usam CloudFront na frente do ALB para reduzir latência sem duplicar ambientes regionais.

---

## Pergunta 46 — Domínio: Design resilient architectures
**Resposta correta: A)** Infraestrutura pronta ("pilot light") + Route 53 failover ativo-passivo + réplica Aurora em segunda região.

**Por que as outras estão erradas:**
- **B)** *Failover ativo-ativo + Aurora restaurado de snapshot:* restauração de snapshot é mais lenta que promover uma réplica, e ativo-ativo não é necessário aqui.
- **C)** *Implantação reduzida ativa + failover ativo-ativo:* mantém custo ativo desnecessário; o requisito é standby, não ativo.
- **D)** *AWS Backup + segunda instância primária:* restauração via backup tende a exceder 30 minutos de RTO.

**Glossário:** Aurora Global Database (réplica cross-region); Amazon Route 53 (failover ativo-passivo/ativo-ativo); RTO; RPO; Pilot Light; Warm Standby.

**Explicação geral:** Manter a réplica Aurora atualizada continuamente em segunda região com failover ativo-passivo via Route 53 garante RTO ≤ 30 min com perda mínima de dados, sem custo de manter a infraestrutura de DR totalmente ativa.

**Aplicação na vida real:** Planos de recuperação de desastre para aplicações críticas (e-commerce, financeiro) usam esse padrão para equilibrar custo e velocidade de recuperação.

---

## Pergunta 47 — Domínio: Design operationally excellent architectures
**Resposta correta: D)** Regra do Amazon EventBridge para a chamada CreateImage, com destino em um tópico SNS.

**Por que as outras estão erradas:**
- **A)** *CloudTrail + SNS + Athena:* exige consultas manuais nos logs, maior latência de resposta.
- **B)** *SQS FIFO + Lambda + SNS:* adiciona complexidade e atraso desnecessários.
- **C)** *Lambda consultando logs do CloudTrail:* exige consultas contínuas, maior overhead operacional.

**Glossário:** Amazon EventBridge; AWS CloudTrail; Amazon SNS; CreateImage (API EC2); Amazon Athena.

**Explicação geral:** EventBridge captura a chamada de API CreateImage em tempo real (via CloudTrail integrado nativamente) e aciona diretamente o SNS, sem necessidade de consultas manuais ou processamento adicional — solução simples, gerenciada e de baixa latência.

**Aplicação na vida real:** Times de segurança monitoram criação não autorizada de AMIs em contas AWS usando EventBridge + SNS para alertas em tempo real, reduzindo janela de exposição a riscos.

---

## Pergunta 48 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** Amazon Athena consultando diretamente o S3.

**Por que as outras estão erradas:**
- **A)** *EC2 + MySQL + EBS:* exige gestão de infraestrutura e migração dos dados.
- **C)** *Redshift:* custo e complexidade desnecessários para consultas ocasionais.
- **D)** *RDS MySQL + réplica:* exige migração de dados e não aproveita o S3 existente.

**Glossário:** Amazon Athena; Amazon S3; Amazon Redshift; Amazon RDS; Eficiência operacional.

**Explicação geral:** Athena é serverless e consulta diretamente arquivos no S3 via SQL, sem provisionar infraestrutura, cobrando apenas pelo volume de dados escaneado — ideal para análises ad hoc sobre dados já armazenados.

**Aplicação na vida real:** Relatórios financeiros diários no S3 são consultados via Athena para análises rápidas, sem duplicar dados em um data warehouse dedicado.

---

## Pergunta 49 — Domínio: Design resilient architectures
**Resposta correta: A)** Amazon RDS Proxy entre as funções Lambda e o cluster Aurora MySQL.

**Por que as outras estão erradas:**
- **B)** *Read replica + endpoint leitor:* resolve escalabilidade de leitura, não o limite de conexões simultâneas.
- **C)** *Redimensionar nós + retry logic:* não resolve o gerenciamento ineficiente de conexões, adiciona complexidade ao código.
- **D)** *ElastiCache Redis:* reduz carga de leitura, não o problema central de excesso de conexões.

**Glossário:** Amazon RDS Proxy; AWS Lambda; Amazon Aurora MySQL; Pool de conexões; Endpoint leitor/gravador.

**Explicação geral:** RDS Proxy agrupa e reutiliza conexões entre as milhares de invocações concorrentes do Lambda, evitando que o banco atinja o limite máximo de conexões simultâneas mesmo com CPU/memória/disco ociosos.

**Aplicação na vida real:** Aplicações event-driven de alta concorrência (Lambda + Aurora) adotam RDS Proxy como prática padrão para evitar timeouts sob carga.

---

## Pergunta 50 — Domínio: Design resilient architectures
**Resposta correta: B)** ECR + ECS com AWS Fargate + rastreamento de destino (target tracking) para escalar automaticamente.

**Por que as outras estão erradas:**
- **A)** *ECS com EC2 launch type:* exige gerenciar instâncias subjacentes, maior overhead.
- **C)** *Repositório em EC2 + instâncias EC2 monitoradas manualmente:* alta complexidade operacional.
- **D)** *AMI com imagem do container + ASG + alarme CloudWatch:* gestão manual de instâncias, mais complexo que Fargate.

**Glossário:** Amazon ECR; Amazon ECS; AWS Fargate; Target Tracking (rastreamento de destino); Auto Scaling Group.

**Explicação geral:** ECS com Fargate elimina o gerenciamento de servidores subjacentes; target tracking ajusta automaticamente o número de tarefas conforme métricas (CPU/memória), garantindo alta disponibilidade e escalabilidade com o menor esforço operacional.

**Aplicação na vida real:** Startups migrando cargas conteinerizadas para milhares de usuários usam ECS+Fargate+target tracking para focar no produto em vez de gerenciar infraestrutura.

---

## Pergunta 51 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Amazon S3 Glacier.

**Por que as outras estão erradas:**
- **A)** *Glacier Deep Archive:* mais barato, mas recuperação pode levar 12h+, não atende "algumas horas".
- **B)** *S3 Standard:* muito mais caro para dados raramente acessados.
- **C)** *EFS Standard:* custo elevado, feito para acesso frequente e concorrente, não para arquivamento frio.

**Glossário:** Amazon S3 Glacier; S3 Glacier Deep Archive; S3 Standard; Amazon EFS Standard; Tempo de recuperação.

**Explicação geral:** S3 Glacier equilibra baixo custo de armazenamento com recuperação em 1 a 5 horas, atendendo a exigência de disponibilidade "em algumas horas" com o menor custo possível dentre as opções compatíveis.

**Aplicação na vida real:** Startups com orçamento limitado guardam backups de logs/auditoria pouco acessados no S3 Glacier, aplicando lifecycle policies para migração automática desde o Standard.

---

## Pergunta 52 — Domínio: Design secure applications and architectures
**Resposta correta: B), C) e D)** URLs assinadas do CloudFront; regras do AWS WAF; criptografia em repouso com AWS KMS.

**Por que as outras estão erradas:**
- **A)** *Cookies assinados:* menos granular/seguro que URLs assinadas para esse cenário.
- **E)** *Logs de acesso:* auxiliam auditoria, mas não adicionam proteção ativa aos dados.
- **F)** *Forçar apenas HTTPS:* o enunciado já informa que HTTPS está em uso; não é uma camada adicional nova.

**Glossário:** URLs assinadas do CloudFront; AWS WAF; Criptografia em repouso; AWS KMS; Cookies assinados; Logs de acesso do CloudFront.

**Explicação geral:** Proteção em camadas: URLs assinadas restringem quem acessa o conteúdo; WAF bloqueia tráfego malicioso na borda; criptografia em repouso com KMS protege os dados armazenados mesmo após a entrega — juntas cobrem controle de acesso, defesa ativa e confidencialidade em repouso.

**Aplicação na vida real:** Aplicações que processam dados sensíveis de usuários (financeiro, saúde) combinam essas três camadas para atender LGPD/GDPR/ISO 27001 de ponta a ponta.

---

## Pergunta 53 — Domínio: Design resilient architectures
**Resposta correta: C)** Banco de dados global Amazon Aurora com implantação "pilot light".

**Por que as outras estão erradas:**
- **A) e B)** *RDS Multi-AZ:* não replica entre regiões, gerando maior latência de atualização na região de DR.
- **D)** *Aurora Global + warm standby:* mantém mais capacidade ativa que o necessário, custo maior sem ganho relevante de RTO.

**Glossário:** Aurora Global Database; RDS Multi-AZ; Pilot Light; Warm Standby; RTO.

**Explicação geral:** Aurora Global Database replica quase em tempo real entre regiões com baixa latência; "pilot light" mantém infraestrutura mínima pronta para escalar rapidamente em caso de desastre — combinação de menor RTO com menor custo.

**Aplicação na vida real:** E-commerces em rápido crescimento adotam Aurora Global + pilot light como estratégia de DR custo-eficiente antes de justificar um modelo ativo-ativo mais caro.

---

## Pergunta 54 — Domínio: Design operationally excellent architectures
**Resposta correta: C)** Substituir instâncias M5 por R5 + usar métricas de memória nativas do CloudWatch.

**Por que as outras estão erradas:**
- **A)** *Aumentar capacidade manualmente no ASG:* não resolve o gargalo de tipo de instância, exige intervenção manual constante.
- **B)** *Instâncias T3:* voltadas a cargas de CPU variável, não a processamento intensivo em memória.
- **D)** *R5 + agente CloudWatch para métricas customizadas:* adiciona complexidade desnecessária quando as métricas nativas já bastam.

**Glossário:** Instâncias EC2 R5 (otimizadas para memória); Instâncias M5 (uso geral); Amazon CloudWatch (métricas integradas vs. customizadas); AWS CloudFormation.

**Explicação geral:** Trocar para instâncias R5 (mais memória por vCPU) resolve diretamente o gargalo de uma aplicação stateful intensiva em memória; as métricas integradas do CloudWatch já são suficientes para monitorar e planejar capacidade, sem overhead de agente customizado.

**Aplicação na vida real:** Aplicações com cache em memória ou processamento de grandes datasets in-memory migram de M5 para R5 quando identificam gargalo de RAM, mantendo o restante da arquitetura inalterado.

---

## Pergunta 55 — Domínio: Design high-performing architectures
**Resposta correta: D)** Distribuição Amazon CloudFront na frente do bucket S3.

**Por que as outras estão erradas:**
- **A) e C)** *ElastiCache (Redis/Memcached):* cache de dados dinâmicos/sessão, não indicado para distribuição global de mídia estática.
- **B)** *Global Accelerator:* melhora latência de TCP/UDP, mas não faz cache de conteúdo como o CloudFront.

**Glossário:** Amazon CloudFront; AWS Global Accelerator; Amazon ElastiCache; Carga na origem; CDN.

**Explicação geral:** CloudFront funciona como CDN, fazendo cache do conteúdo do S3 em edge locations globais, reduzindo drasticamente a carga na origem e o custo de transferência, além de acelerar a entrega para milhões de usuários.

**Aplicação na vida real:** Plataformas de mídia com vídeos/imagens idênticos para todos os usuários usam CloudFront na frente do S3 como arquitetura padrão de entrega de conteúdo global.

---

## Pergunta 56 — Domínio: Design resilient architectures
**Resposta correta: D)** AWS Snowball.

**Por que as outras estão erradas:**
- **A)** *S3 Transfer Acceleration:* acelera upload via internet, mas não contorna o limite físico de 15 Mbps.
- **B)** *AWS DataSync:* também depende da rede, inviável com a largura de banda e a janela de tempo dadas.
- **C)** *VPN:* mesma limitação de banda da rede física.

**Glossário:** AWS Snowball; AWS DataSync; Amazon S3 Transfer Acceleration; VPN; Largura de banda.

**Explicação geral:** Com 15 Mbps limitados a 70% de uso, é matematicamente inviável transferir 20 TB em 30 dias pela rede — o Snowball contorna essa limitação transferindo os dados fisicamente via dispositivo dedicado e criptografado.

**Aplicação na vida real:** Migrações de grandes volumes de dados a partir de filiais ou data centers com infraestrutura de rede limitada usam Snowball para cumprir prazos sem saturar a rede corporativa.

---

## Pergunta 57 — Domínio: Design secure applications and architectures
**Resposta correta: D)** AWS WAF no ALB com regras de geolocalização.

**Por que as outras estão erradas:**
- **A)** *Network ACL:* filtra por IP/porta, não por país.
- **B) e C)** *Security groups:* também filtram por IP/porta, sem suporte a geolocalização.

**Glossário:** AWS WAF (regras de geolocalização); Network ACL; Security Group; Application Load Balancer.

**Explicação geral:** Apenas o AWS WAF permite regras baseadas na localização geográfica do IP de origem, bloqueando ou permitindo tráfego por país diretamente na borda, antes de atingir as instâncias EC2.

**Aplicação na vida real:** Aplicações financeiras que devem restringir acesso a um único país por exigência regulatória usam WAF com regras de geolocalização integradas ao ALB.

---

## Pergunta 58 — Domínio: Design high-performing architectures
**Resposta correta: A)** Job ETL no AWS Glue, agendado, convertendo CSV e carregando no Redshift.

**Por que as outras estão erradas:**
- **B)** *EventBridge + EMR semanal:* maior complexidade e custo de gestão de cluster comparado ao Glue gerenciado.
- **C)** *Lambda + DynamoDB:* DynamoDB não é adequado para consultas SQL complexas exigidas pelo app COTS.
- **D)** *Script Python em EC2:* exige gerenciar infraestrutura e manutenção de código, maior overhead.

**Glossário:** AWS Glue (ETL); Amazon Redshift; Amazon EMR; Amazon DynamoDB; AWS Lambda.

**Explicação geral:** Um job Glue agendado processa os CSVs automaticamente e carrega os dados já no formato necessário no Redshift, sem alterar o aplicativo legado nem exigir infraestrutura gerenciada manualmente — menor overhead operacional entre as opções.

**Aplicação na vida real:** Integração entre sistemas legados que geram CSV e novas ferramentas de BI/COTS que exigem SQL usa Glue como camada de ETL transparente e totalmente gerenciada.

---

## Pergunta 59 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Gateway Load Balancer (GWLB) na VPC de inspeção, com endpoint do GWLB encaminhando para o appliance de firewall.

**Por que as outras estão erradas:**
- **A)** *Transit Gateway:* conecta VPCs, mas não faz balanceamento/inspeção de pacotes nativamente.
- **B)** *NLB:* não tem integração nativa de inspeção de tráfego com appliances de terceiros.
- **D)** *ALB:* opera em camada 7 HTTP/HTTPS, não faz inspeção de pacotes em nível de rede.

**Glossário:** Gateway Load Balancer (GWLB); GENEVE (encapsulamento); Network Load Balancer; Application Load Balancer; Transit Gateway; Appliance de firewall virtual.

**Explicação geral:** GWLB foi desenhado especificamente para integrar appliances de segurança de terceiros, combinando balanceamento de carga com encapsulamento GENEVE, garantindo que todo o tráfego seja inspecionado antes de chegar aos servidores web com o menor esforço de configuração.

**Aplicação na vida real:** Empresas que migram firewalls tradicionais (Palo Alto, Fortinet, Check Point) para a nuvem usam GWLB para inspecionar tráfego de forma transparente e escalável antes de atingir a aplicação.

---

## Pergunta 60 — Domínio: Design resilient architectures
**Resposta correta: D)** Amazon RDS MySQL com Multi-AZ ativado.

**Por que as outras estão erradas:**
- **A)** *Read replica em outra região:* replicação assíncrona, sem failover automático imediato.
- **B)** *3 nós com replicação síncrona:* RDS MySQL Multi-AZ suporta replicação síncrona apenas entre 2 AZs, não 3 nós diretamente.
- **C)** *EC2 + MySQL + Lambda customizado:* complexo, arriscado e sem failover automático nativo.

**Glossário:** Amazon RDS Multi-AZ; Failover automático; Replicação síncrona; Réplica de leitura (assíncrona).

**Explicação geral:** Multi-AZ replica os dados de forma síncrona para uma segunda AZ e promove failover automático em caso de falha, minimizando downtime e perda de dados sem necessidade de scripts ou soluções customizadas.

**Aplicação na vida real:** Bancos de dados transacionais críticos migrados de on-premises para a AWS habilitam Multi-AZ como primeira camada de resiliência, antes de considerar soluções mais complexas.

---

## Pergunta 61 — Domínio: Design cost-optimized architectures
**Resposta correta: C)** Amazon Athena consultando diretamente o S3.

**Por que as outras estão erradas:**
- **A)** *Redshift:* exige carregar todo o conteúdo, custo e complexidade desnecessários para consultas simples.
- **B)** *Glue + EMR Spark transitório:* adequado a pipelines complexos, excessivo para consultas ad hoc.
- **D)** *CloudWatch Logs:* não suporta SQL sobre arquivos JSON já armazenados no S3.

**Glossário:** Amazon Athena; AWS Glue; Amazon EMR; Amazon CloudWatch Logs; Consultas serverless.

**Explicação geral:** Athena consulta os logs JSON diretamente no S3 via SQL padrão, sem mover dados nem provisionar infraestrutura — a opção de menor impacto na arquitetura atual e menor sobrecarga operacional para consultas periódicas simples.

**Aplicação na vida real:** Times de operações consultam logs de aplicação armazenados no S3 via Athena para troubleshooting e auditoria pontual, sem manter um data warehouse dedicado.

---

## Pergunta 62 — Domínio: Design high-performing architectures
**Resposta correta: A)** Cluster placement group + volume EBS SSD com IOPS provisionado usando EBS Multi-Attach.

**Por que as outras estão erradas:**
- **B)** *Spread placement group:* prioriza tolerância a falhas espalhando instâncias em racks diferentes, aumentando a latência entre elas — contrário ao requisito de HPC.
- **C)** *Partition placement group + EFS:* EFS não garante a latência/IOPS consistentes exigidos por HPC.
- **D)** *Cluster placement group + EFS:* cluster resolve a latência de rede, mas EFS não entrega a performance de bloco necessária.

**Glossário:** Cluster Placement Group; Spread Placement Group; Partition Placement Group; EBS Multi-Attach; IOPS provisionado; Amazon EFS.

**Explicação geral:** Cluster placement group minimiza latência de rede entre instâncias (mesmo rack); EBS com IOPS provisionado e Multi-Attach garante armazenamento compartilhado de alta performance e latência consistente — combinação ideal para HPC com processamento paralelo.

**Aplicação na vida real:** Simulações científicas e modelagem de risco financeiro usam essa combinação para maximizar throughput de comunicação entre nós e I/O de armazenamento compartilhado.

---

## Pergunta 63 — Domínio: Design high-performing architectures
**Resposta correta: B)** Amazon Transcribe (reconhecimento de falantes) + S3 (armazenamento) + Athena (consultas).

**Por que as outras estão erradas:**
- **A) e D)** *Rekognition:* voltado a imagem/vídeo, não a reconhecimento de fala/múltiplos falantes.
- **C)** *Translate + Redshift:* Translate é tradução de idiomas, não reconhecimento de voz; Redshift é excessivo para esse volume/caso de uso.

**Glossário:** Amazon Transcribe (speaker diarization); Amazon Athena; Amazon S3; Amazon Rekognition; Amazon Translate; Amazon Textract.

**Explicação geral:** Transcribe converte áudio em texto com identificação de múltiplos falantes; S3 armazena as transcrições com durabilidade e retenção de longo prazo; Athena permite consultas SQL diretas sem infraestrutura adicional — solução completa e econômica para auditoria de 7 anos.

**Aplicação na vida real:** Centrais de atendimento usam Transcribe + S3 + Athena para transformar gravações de chamadas em dados pesquisáveis, apoiando auditoria de qualidade e compliance.

---

## Pergunta 64 — Domínio: Design high-performing architectures
**Resposta correta: A)** AWS Application Auto Scaling com políticas de rastreamento de destino (target tracking) via alarmes do CloudWatch.

**Por que as outras estão erradas:**
- **B)** *Lambda customizado para escalar o ECS:* reinventa uma funcionalidade já nativa do Application Auto Scaling.
- **C)** *EC2 Auto Scaling:* não se aplica a tarefas Fargate, que abstraem a infraestrutura subjacente.
- **D)** *EC2 Auto Scaling baseado em horário:* não reage dinamicamente a variações reais de tráfego.

**Glossário:** AWS Application Auto Scaling; Target Tracking Policy; Amazon ECS (Fargate); Amazon CloudWatch (alarmes).

**Explicação geral:** Application Auto Scaling com target tracking ajusta automaticamente o número de tarefas Fargate com base em métricas reais (CPU/memória), otimizando custo ao reduzir capacidade quando a demanda cai — integração nativa e gerenciada com o ECS.

**Aplicação na vida real:** Lançamentos de aplicativos com tráfego imprevisível (campanhas, eventos) usam ECS+Fargate com target tracking para escalar automaticamente sem intervenção manual.

---

## Pergunta 65 — Domínio: Design secure applications and architectures
**Resposta correta: A) e C)** AWS WAF protegendo o API Gateway; AWS Shield Advanced protegendo o Network Load Balancer.

**Por que as outras estão erradas:**
- **B)** *Shield Standard:* proteção básica, insuficiente contra ataques DDoS volumosos e sofisticados.
- **D)** *WAF no NLB:* WAF não é compatível com NLB (camada 4); só funciona com ALB, API Gateway e CloudFront.
- **E)** *GuardDuty + Shield Standard:* GuardDuty detecta, não mitiga; Shield Standard não cobre ataques de grande escala.

**Glossário:** AWS WAF (camada 7); AWS Shield Advanced (DDoS); AWS Shield Standard; Amazon GuardDuty; Network Load Balancer (camada 4); Amazon API Gateway.

**Explicação geral:** WAF protege a camada de aplicação (API Gateway) contra injeção de SQL/XSS; Shield Advanced protege a camada de rede (NLB) contra DDoS volumétricos com mitigação automática e suporte especializado — cobertura complementar nas camadas 4 e 7.

**Aplicação na vida real:** Fintechs com APIs críticas expostas via NLB + API Gateway combinam WAF e Shield Advanced para atender exigências de segurança de dados sensíveis e alta disponibilidade (PCI DSS, ISO 27001).
