## Como usar este guia

- Use as seções por categoria para revisão de conteúdo.
- Use a **Tabela de decisão rápida** (seção 11) como cheat sheet de véspera de prova.
- Use os **Padrões recorrentes consolidados** (seção 12) para revisar as pegadinhas e distratores mais recorrentes do exame.
- Use o **Mapa de Domínios** (seção 13) para priorizar revisão conforme o peso de cada domínio na nota final.
- Use o **Cheat Sheet Numérico** (seção 14) para revisar limites e números exatos que costumam confundir entre serviços — mas veja a ressalva de atualização de valores no início dela.
- Use o **Autoteste** (seção 15) para revisão ativa: os flashcards em callout do Obsidian escondem a resposta até você clicar, forçando recall em vez de releitura passiva.

## Domínios do exame SAA-C03 (pesos oficiais)

| Domínio | Peso |
|---|---|
| Design Secure Architectures | 30% |
| Design Resilient Architectures | 26% |
| Design High-Performing Architectures | 24% |
| Design Cost-Optimized Architectures | 20% |

---

## 1. Computação

### EC2 — modelos de compra
- **On-Demand**: paga por uso, sem compromisso, cobrado por segundo (na maioria dos serviços); preço mais alto entre todas as opções. Ideal para produção crítica com carga imprevisível, testes, picos de curto prazo, ou quando ainda não se conhece o padrão de uso.
- **Reserved Instances (RI)**: compromisso de 1 ou 3 anos em troca de desconto significativo (até ~70% vs. On-Demand); ideal para carga base previsível e contínua. Específico para EC2, mas existe modalidade equivalente própria para outros serviços (RDS, ElastiCache, Redshift, OpenSearch) — não é a mesma reserva nem a mesma cobrança entre eles.
  - **Tipos de pagamento**: All Upfront (maior desconto), Partial Upfront, No Upfront (menor desconto, mas sem desembolso inicial).
  - **Standard RI**: maior desconto, porém pouca flexibilidade para mudar o tipo de instância.
  - **Convertible RI**: desconto um pouco menor, mas permite trocar a família/tipo de instância durante o período de compromisso.
  - **Regional vs. zonal**: RI regional é flexível entre AZs de uma região; RI zonal garante capacidade reservada em uma AZ específica.
- **Savings Plans**: compromisso de 1 ou 3 anos, mas em vez de reservar uma instância específica, o compromisso é sobre um valor de gasto por hora (ex.: "$10/hora de compute"). Mais flexível que RI: o desconto se aplica automaticamente independente de família de instância, tamanho, SO ou região (dependendo do tipo).
  - **Compute Savings Plans**: mais flexível — cobrem EC2 + Fargate + Lambda simultaneamente, em qualquer região, família de instância ou SO.
  - **EC2 Instance Savings Plans**: desconto maior que o Compute SP, mas restrito a uma família de instância específica em uma região (ex.: só instâncias m5 em us-east-1), embora flexível entre tamanho, SO e tenancy.
- **Spot Instances**: usa capacidade ociosa da AWS com desconto de até ~90% vs. On-Demand. Grande porém: a AWS pode interromper a instância a qualquer momento (aviso de ~2 minutos) quando a capacidade é necessária de volta — nunca usar em produção crítica/stateful. Ideal para workloads tolerantes a interrupção: batch processing, jobs de CI/CD, processamento de dados, workloads stateless com auto-healing, ou tasks do ECS/EKS que aguentam reagendamento.
- **Hosts Dedicados / Instâncias Dedicadas**: não é bem um "desconto por compromisso", e sim uma modalidade de isolamento de hardware — pode ser combinada com Reservation para obter desconto também. **Dedicated Hosts** dão um servidor físico inteiro dedicado, com visibilidade/controle de sockets e núcleos, útil para licenciamento por socket/core (Windows Server, SQL Server) ou requisitos de compliance. **Dedicated Instances** rodam em hardware dedicado a você, mas sem essa visibilidade/controle do servidor físico.
- **Padrão de menor custo recorrente**: combinar Reserved/Savings Plans (carga base) + Spot (picos tolerantes a interrupção) — padrão clássico de otimização de custo cobrado no exame.

### Auto Scaling
- **Scheduled scaling**: para cargas previsíveis e recorrentes (mesmo dia/horário toda semana/mês) — resposta padrão quando o padrão é fixo e conhecido.
- **Dynamic scaling (target tracking / step scaling)**: reage a métricas em tempo real (ex.: CPU, tamanho de fila); é sempre reativo, nunca antecipa um pico já conhecido. Target tracking (manter métrica-alvo constante) é mais simples que simple/step scaling baseado em alarmes manuais.
- **Predictive scaling**: usa ML para prever demanda; útil quando a carga tem componente previsível **mas com variação** (não é perfeitamente fixa) — nesses casos pode ser a resposta certa. Só é complexidade desnecessária quando o padrão já é fixo e 100% conhecido (aí scheduled basta).
- Ajustar apenas a **capacidade desejada** (não min/max) via ação agendada é suficiente para eliminar lentidão em horários de pico sem manter custo elevado o dia todo.
- Escalar consumidores de fila pelo **número de mensagens na fila** é mais preciso que escalar por CPU/rede.
- **Política de encerramento padrão (default termination policy)**: ao reduzir a escala, o ASG segue uma ordem fixa de critérios: (1) primeiro identifica a AZ com **mais instâncias** e escolhe encerrar dentro dela (mantém o balanceamento entre AZs); (2) em empate entre AZs, prioriza a instância com o **launch template/configuration mais antigo**; (3) em novo empate, a instância **mais próxima da próxima hora de faturamento**; (4) em empate final, escolha aleatória. Instâncias protegidas contra scale-in nunca são candidatas. Nunca assuma "aleatório" ou "mais antiga" como primeiro critério — o primeiro critério é sempre o balanceamento entre AZs.

### Placement Groups
- **Cluster**: instâncias na mesma AZ, latência mínima e throughput máximo — ideal para HPC fortemente acoplado e bancos em memória.
- **Partition**: distribui em partições isoladas (racks distintos) para tolerância a falhas em big data distribuído (ex.: Hadoop/Cassandra).
- **Spread**: instâncias em hardware distinto, para cargas críticas de poucas instâncias que não podem falhar juntas.

### Contêineres
- **Amazon ECS**: orquestração de contêineres gerenciada pela AWS. Permissões a outros serviços via IAM Role atribuída como `taskRoleArn` na definição da tarefa (nunca via security group ou usuário IAM).
- **AWS Fargate**: modo serverless de execução para ECS/EKS, elimina gerenciamento de servidores/cluster. Combinado com Service Auto Scaling / Application Auto Scaling (target tracking baseado em métricas do CloudWatch) escala tarefas automaticamente.
- **Amazon EKS**: Kubernetes gerenciado; migra clusters on-premises sem alterar manifests. Multi-AZ dentro da mesma região (com Load Balancer) já garante alta disponibilidade suficiente na maioria dos casos — multi-região com Route 53 é reservado para DR geográfico explícito.
- **Amazon EKS Anywhere / EKS Distro**: **EKS Anywhere** estende o Kubernetes gerenciado da AWS para rodar em infraestrutura on-premises, com suporte comercial da AWS (equivalente ao ECS Anywhere, mas para Kubernetes). **EKS Distro** é a distribuição Kubernetes open-source usada internamente pelo próprio EKS, disponível para quem quer rodar em qualquer lugar a mesma versão testada pela AWS — mas sem o suporte gerenciado do EKS Anywhere.
- **Amazon ECS Anywhere**: estende a orquestração ECS para servidores on-premises, com gestão centralizada híbrida via IAM.
- **Amazon ECR**: registry de imagens de contêiner. Repositórios separados por ambiente (dev/test/prod) com IAM roles específicas por repositório é o padrão de isolamento e controle de custo/segurança.
- **ECS Capacity Providers**: permitem que um mesmo cluster/serviço ECS combine EC2 On-Demand, EC2 Spot e Fargate de forma gerenciada, com uma estratégia de distribuição de peso entre eles — resposta padrão para "otimizar custo misturando capacidade Spot/On-Demand/Fargate dentro do mesmo serviço ECS" sem gerenciar múltiplos Auto Scaling Groups manualmente.
- **AWS ParallelCluster**: clusters de HPC; não serve para apps web conteinerizadas comuns.

### AWS Batch
- **AWS Batch**: serviço gerenciado de processamento em lote que planeja, agenda e executa jobs enfileirados, provisionando automaticamente o tipo e a quantidade ideal de capacidade de computação (EC2 sob demanda/Spot, ou Fargate) conforme o volume e os requisitos de vCPU/memória dos jobs submetidos — elimina o gerenciamento manual de cluster/fila. Diferente do **Lambda**: usado quando os jobs são longos ou excedem os limites de execução/recursos do Lambda (ex.: processamento que passa de 15 minutos). Diferente do **EMR**: não é voltado a processamento distribuído de big data (Hadoop/Spark), e sim à execução de filas de jobs em lote independentes (containers/scripts).

### Serverless
- **AWS Lambda**: computação orientada a eventos. Armazenamento local (`/tmp`) é efêmero. Acesso a outros serviços deve vir sempre de uma IAM Role anexada à função (nunca credenciais estáticas). Pode consumir diretamente de uma fila SQS como fonte de invocação, excluindo a mensagem só após sucesso. Para controlar *quem pode invocar* a função (ex.: EventBridge), usa-se uma **política baseada em recurso** anexada à própria função com o `Service principal` correto e ação mínima (`lambda:InvokeFunction`) — diferente da execution role, que controla o que a Lambda pode acessar durante a execução.
  - **Reserved concurrency**: reserva (e também limita) um número fixo de execuções concorrentes só para essa função — garante capacidade disponível mesmo se outras funções da conta consumirem toda a cota compartilhada, mas também funciona como teto: acima dele, invocações extras são throttled (erro `429`/`TooManyRequestsException`), não enfileiradas automaticamente.
  - **Provisioned concurrency**: mantém um número de execution environments **pré-inicializados e "quentes"**, eliminando cold start — resposta padrão para "latência p99 inaceitável em picos súbitos de tráfego" ou APIs sensíveis a latência, ao custo de pagar pela capacidade provisionada mesmo ociosa (diferente de reserved concurrency, que não elimina cold start, só reserva/limita capacidade).
  - **Lambda em uma VPC**: necessário quando a função precisa acessar recursos privados (ex.: RDS em sub-rede privada); a função ganha ENIs na sub-rede configurada. Para acessar a internet a partir daí (ex.: chamar uma API externa), ainda é preciso um NAT Gateway na sub-rede privada — uma Lambda em VPC não tem acesso à internet "de graça" só por estar dentro da VPC.
  - **Versões e Alias**: uma versão é um snapshot imutável do código+configuração; um alias é um ponteiro nomeado (ex.: `PROD`) para uma versão, que pode ser repontado sem alterar o ARN usado pelos clientes. **Traffic shifting com alias com pesos** permite canary/blue-green deployment (ex.: 90% na versão atual, 10% na nova), reduzindo risco de deploys — o mecanismo nativo de deploy gradual do Lambda.
  - **Destinations (destinos assíncronos)**: para invocações assíncronas, envia o resultado (sucesso **ou** falha) automaticamente para SQS, SNS, EventBridge ou outra Lambda — captura o payload completo da execução (request+response), diferente da DLQ (que só captura a mensagem original em caso de falha, sem o contexto do resultado). Destinations é o mecanismo mais moderno e recomendado; DLQ ainda é válida mas mais limitada.
  - **Lambda@Edge vs. CloudFront Functions**: ambos executam código na borda de distribuições CloudFront. **CloudFront Functions** é mais leve/rápido (só JavaScript, sub-milissegundo, para manipulações simples de header/URL/cache key) — resposta padrão para transformações leves de alta escala; **Lambda@Edge** suporta runtimes completos (Node.js/Python) e execução mais pesada (ex.: chamar outro serviço), com maior latência/custo.
- **AWS Serverless Application Repository (SAR)**: catálogo de aplicações serverless reutilizáveis e prontas para implantação (publicadas pela AWS, por parceiros ou pela comunidade), integrado ao AWS SAM/CloudFormation — resposta padrão para "reaproveitar um padrão de arquitetura serverless comum sem construir do zero".
- **AWS Elastic Beanstalk**: PaaS que orquestra EC2 + Auto Scaling + ELB automaticamente, com suporte nativo a várias linguagens e múltiplos ambientes (troca de URL entre eles). Costuma ser descartado quando existe alternativa serverless mais simples (S3 + Lambda).

### Edge e híbrido
- **AWS Outposts**: estende a infraestrutura AWS (incluindo EC2) para datacenters on-premises, com baixa latência local. Backups devem ir para o S3 na região AWS pública (não apenas localmente no Outposts) para garantir DR robusto.
- **AWS Wavelength**: traz computação/armazenamento para a borda de redes 5G, reduzindo latência para usuários móveis; deve ser integrado a uma VPC na região mais próxima via AWS Direct Connect para acessar serviços gerenciados com segurança.
- **VMware Cloud on AWS**: executa cargas de trabalho VMware (vSphere, vSAN, NSX) nativamente sobre a infraestrutura AWS — resposta padrão para "migrar workloads VMware on-premises para a nuvem sem re-arquitetar aplicações ou converter formatos de VM" (diferente do MGN, que replica servidores convertendo-os para instâncias EC2 nativas).

### Mobile e Frontend
- **AWS Amplify**: plataforma para desenvolver e implantar aplicações web/mobile full-stack rapidamente, com backend integrado (autenticação via Cognito, API via AppSync/API Gateway, storage via S3) e CI/CD de frontend — resposta padrão para "acelerar o desenvolvimento de uma aplicação web/mobile com backend AWS totalmente gerenciado". Diferente do Elastic Beanstalk (orquestração mais ampla de infraestrutura de aplicação, não focado em frontend mobile/web nem em backend-as-a-service).
- **AWS Device Farm**: testa aplicações mobile e web em uma frota real de dispositivos físicos e emuladores na nuvem — resposta padrão para "testar compatibilidade de um app em múltiplos dispositivos reais sem manter um laboratório de hardware próprio".
- **Amazon Pinpoint**: serviço gerenciado de engajamento de usuários que envia campanhas de marketing/notificações multicanal (push, e-mail, SMS, in-app) segmentadas por comportamento do usuário, com análise de entrega/engajamento embutida — resposta padrão para "enviar campanhas de comunicação direcionadas e medir engajamento" (diferente de SNS/SES, que enviam notificações/e-mails simples sem segmentação de audiência nem analytics de campanha nativos).

---

## 2. Armazenamento

### Amazon S3
- Armazenamento de objetos, 11 noves de durabilidade, escala automática — base de quase toda arquitetura serverless.
- **Classes de armazenamento**: Standard (acesso frequente) → Standard-IA (pouco acesso, mas imediato, mesma resiliência multi-AZ) → One Zone-IA (mais barata, porém uma única AZ — nunca para dados críticos/que exigem "mesma resiliência") → Intelligent-Tiering (padrão de acesso **imprevisível**, move automaticamente entre camadas incluindo arquivamento) → **Glacier Instant Retrieval** (arquivamento com acesso em milissegundos) → **Glacier Flexible Retrieval** (antigo "S3 Glacier"; recuperação em minutos a horas) → **Glacier Deep Archive** (mais barata, recuperação tipicamente 12h+). Quando o padrão de acesso é previsível ao longo do tempo, lifecycle policy direta é mais barata que Intelligent-Tiering.
- **S3 Lifecycle Policies**: automatiza transições entre classes (ex.: Standard → Standard-IA após 30 dias → Glacier Deep Archive); resposta padrão para retenção de longo prazo com custo mínimo.
- **S3 Object Lock (WORM)**: exige versionamento habilitado. **Governance Mode** (permissão especial pode sobrepor) vs **Compliance Mode** (imutável mesmo para a conta raiz durante a retenção — sempre a resposta quando o requisito é imutabilidade absoluta/regulatória). **Legal Hold**: trava sem data de expiração definida, usada quando a liberação depende de decisão futura/indefinida (ex.: processos judiciais), diferente de um período de retenção fixo.
- **S3 Versioning + MFA Delete**: protege contra exclusão **acidental** — não é solução para retenção regulatória (isso é Object Lock).
- **S3 Cross-Region Replication (CRR)**: replica objetos entre buckets de regiões diferentes; gera custo extra de transferência.
- **S3 Multi-Region Access Points (MRAP)**: endpoint global único que roteia automaticamente as requisições para o bucket replicado mais próximo/com menor latência entre múltiplas regiões (via rede AWS Global Accelerator), com failover automático entre regiões em caso de indisponibilidade — resposta padrão para "aplicação global precisa de um único endpoint S3 com a menor latência possível e resiliência multi-região". Geralmente combinado com CRR bidirecional para manter os buckets subjacentes sincronizados.
- **S3 Transfer Acceleration**: acelera uploads/downloads de longa distância usando a rede de edge locations do CloudFront como ponto de entrada (endpoint dedicado `bucketname.s3-accelerate.amazonaws.com`), roteando pela backbone privada da AWS até o bucket — resposta padrão para "usuários geograficamente distantes do bucket enviando arquivos com lentidão pela internet pública". Diferente do MRAP (que roteia entre **múltiplos buckets replicados** em regiões diferentes): Transfer Acceleration acelera o caminho até um **único** bucket.
- **S3 Access Points**: endpoints de acesso nomeados anexados a um bucket, cada um com sua própria política e configuração de rede (inclusive restrito a uma VPC específica) — resposta padrão para "simplificar o gerenciamento de acesso de dezenas de aplicações/times diferentes compartilhando um mesmo bucket", evitando uma única bucket policy gigante e difícil de auditar. Cada aplicação usa o hostname do seu próprio access point em vez do bucket diretamente.
- **S3 Select**: recupera apenas um subconjunto dos dados de um objeto (CSV/JSON/Parquet) via expressão semelhante a SQL, sem baixar o objeto inteiro — reduz custo e latência quando a aplicação só precisa de algumas colunas/linhas de arquivos grandes, em vez de processar o objeto completo do lado do cliente.
- **Consistência forte (strong read-after-write)**: desde dezembro de 2020, todas as operações do S3 (inclusive sobrescrita de objeto e LIST após PUT) são fortemente consistentes — não existe mais o cenário clássico de "eventual consistency" onde uma leitura logo após a escrita podia retornar dado desatualizado ou 404. Pegadinha para quem estudou por material mais antigo.
- **S3 Event Notifications**: dispara SQS/SNS/Lambda em eventos do bucket — padrão para pipelines assíncronos de processamento de upload. **EventBridge** oferece mais flexibilidade de destinos que notificações de evento S3 tradicionais.
- **Presigned URL**: permite upload/download direto entre o cliente e o S3, sem passar pelo servidor de aplicação — reduz acoplamento e gargalo.
- **S3 Storage Lens**: métricas agregadas de uso do S3 em escala de conta/organização (ex.: uploads multipartes incompletos) — não confundir com AWS Config (compliance de configuração) ou SCP (apenas restrição).
- **S3 Requester Pays**: quem solicita o objeto paga a transferência, não o dono do bucket.
- **VPC Gateway Endpoint para S3**: ver seção de Rede.
- **Segurança de bucket**: Block Public Access (nível de conta) + política de bucket restritiva + IAM é a combinação padrão de proteção. **Origin Access Control (OAC)** é o mecanismo atual recomendado pela AWS para restringir um bucket a ser acessado só via CloudFront (substitui o antigo **Origin Access Identity — OAI**, que ainda aparece em provas e ambientes legados, mas não deve ser usado em novos designs). **Signed URLs do CloudFront** dão controle granular por usuário sobre conteúdo sensível.
- **Forçar criptografia no upload via política de bucket**: uma bucket policy com `Deny` em `s3:PutObject` condicionado à ausência do cabeçalho `x-amz-server-side-encryption` (ou de um valor específico, ex.: `aws:kms`) rejeita qualquer upload não criptografado — resposta padrão para "garantir que todo objeto enviado ao bucket seja criptografado, sem depender de o cliente lembrar de configurar isso"; mais forte que apenas habilitar criptografia padrão do bucket (que não bloqueia uploads que tentam explicitamente sobrescrever com SSE diferente).

### Amazon EBS
- Armazenamento em bloco preso a uma única instância EC2 dentro de uma AZ; não escala para volumes compartilhados entre instâncias (exceto **EBS Multi-Attach**, disponível em volumes **io1/io2** e restrito a instâncias **Nitro na mesma AZ**, com limite de **até 16 instâncias** por volume). Combinado com cluster placement group, é a arquitetura ideal para HPC com armazenamento de bloco compartilhado — **mas atenção**: o EBS não gerencia a consistência de escrita entre as instâncias anexadas; a aplicação precisa implementar I/O fencing ou usar um sistema de arquivos cluster-aware (ex.: GFS2). Sistemas de arquivos comuns como EXT4/XFS **não** são cluster-native e não devem ser assumidos como seguros nesse cenário.
- **gp3 vs io2**: gp3 tem limite máximo de 16.000 IOPS; para cargas que exigem mais, migrar para io2 (até 64.000 IOPS por volume) — e para o patamar mais alto ainda, **io2 Block Express** sustenta até 256.000 IOPS e 4.000 MB/s por volume. O ganho de IOPS só se concretiza se a instância for otimizada para EBS (EBS-optimized).
- **Criptografia**: só é garantida criando o volume já criptografado (ou habilitando criptografia padrão da conta); tags, políticas de KMS isoladas ou IAM roles não ativam criptografia automaticamente.
- **ModifyVolume (Elastic Volumes)**: altera tipo/tamanho/IOPS/throughput de um volume **sem downtime**, mas só permite **aumentar** o tamanho — nunca reduzir (para "diminuir" um volume, é preciso criar um novo volume menor e migrar os dados). Para decidir se vale a pena rebaixar um volume io2 subutilizado para gp3 (reduzindo custo), usar `GetMetricData` do CloudWatch para checar IOPS/throughput reais do volume antes de trocar.
- **AWS Data Lifecycle Manager (Amazon DLM)**: automatiza a criação, retenção e exclusão de snapshots de EBS (e AMIs) conforme uma política agendada — é o mecanismo nativo de ciclo de vida de snapshots do EBS; não é possível gerenciar esse ciclo de vida via política de bucket do S3, pois snapshots do EBS não residem no S3 e não podem ser movidos manualmente para o S3 Glacier.
- **EBS Fast Snapshot Restore (FSR)**: elimina a latência de inicialização ("first touch penalty") ao criar um volume a partir de um snapshot, entregando 100% da performance provisionada (IOPS/throughput) desde o primeiro I/O — resposta padrão para "lançar em massa instâncias a partir de uma AMI/snapshot com performance máxima imediata" (ex.: Auto Scaling que precisa escalar rapidamente sob demanda), quando volumes restaurados normalmente sofreriam degradação de performance nos primeiros acessos.
- **EC2 Instance Store (armazenamento efêmero)**: disco físico local da instância (ex.: instâncias otimizadas para armazenamento), sem custo adicional além da instância, com IOPS aleatórias altíssimas — mas os dados são perdidos se a instância for parada/encerrada/falhar. Resposta padrão para "throughput/IOPS máximos ao menor custo, sem exigir persistência além do ciclo de vida da instância" (ex.: cache local, dados de scratch); quando a persistência é necessária, a resposta correta volta a ser EBS (io1/io2), mesmo custando mais.

### Amazon EFS
- Sistema de arquivos NFS gerenciado, elástico, compartilhado entre instâncias e AZs (é regional). Não suporta SMB/Active Directory nem protocolo Lustre. Resposta padrão para "servidores Linux acessando armazenamento compartilhado sem alteração na aplicação".
- **EFS Replication**: replicação nativa e automática entre regiões, com acesso simultâneo de baixa latência — solução recomendada para armazenamento compartilhado multi-regional resiliente (superior a VPC Peering com NFS ou EBS replicado manualmente).
- **Modos de throughput**: **Bursting** (padrão) — a taxa de transferência escala junto com o tamanho do sistema de arquivos (mais dados armazenados = mais throughput disponível); se o sistema de arquivos é pequeno mas precisa de alto throughput constante, bursting não resolve. **Provisioned** — define uma taxa de transferência fixa (em MiB/s) independente do tamanho armazenado, sempre que o requisito é "throughput alto sem depender do volume de dados". **Elastic** — ajusta automaticamente o throughput conforme a demanda real da carga, sem precisar provisionar nem monitorar manualmente (equivalente ao Intelligent-Tiering do S3, mas para performance de I/O). Nota: EBS Multi-Attach exige que todas as instâncias estejam na **mesma AZ**; para acesso compartilhado *entre* múltiplas AZs, EFS é a resposta correta (EBS não serve, mesmo com Multi-Attach).

### Amazon FSx
- **FSx for Windows File Server**: sistema de arquivos gerenciado com SMB nativo, permissões NTFS e integração com Active Directory; substitui NAS/servidores de arquivo Windows on-premises. Resposta padrão sempre que o requisito envolve SMB + AD + alta disponibilidade multi-AZ (ex.: migração de SharePoint, compartilhamento entre equipes Windows, arquivos confidenciais com AWS Client VPN).
- **FSx for Lustre**: sistema de arquivos paralelo de altíssima performance para HPC, renderização e simulações científicas; integra nativamente com o S3 para persistência durável.
- **FSx File Gateway**: gateway on-premises com acesso local de baixa latência a um FSx for Windows na nuvem, preservando ACLs e AD.

### Storage Gateway e migração de dados
- **AWS Storage Gateway**: família de gateways híbridos — **File Gateway** (expõe bucket S3 como NFS/SMB on-premises, sem ACLs/AD nativos), **Volume Gateway** (expõe volume de bloco, não compartilhável entre múltiplas instâncias), **Tape Gateway** (backup em fita virtual).
- **AWS DataSync + agente on-premises**: transferência automatizada, otimizada e **recorrente** de grandes volumes entre on-premises e AWS (ou entre serviços AWS), com compressão e verificação de integridade; exige agente instalado localmente com uma "location" configurada. Depende de largura de banda de rede.
- **AWS Transfer Family**: serviço gerenciado de transferência de arquivos que expõe endpoints totalmente gerenciados para os protocolos **SFTP, FTPS, FTP e AS2**, usando S3 ou EFS como armazenamento de backend — resposta padrão para "migrar um workflow de transferência de arquivos legado (SFTP) para a nuvem sem mudar processos/credenciais dos parceiros externos que já usam esse protocolo". Diferente do DataSync (movimentação em massa/recorrente entre sistemas, sem expor um endpoint de protocolo de transferência a terceiros).
- **AWS Snowball / Snowball Edge**: dispositivo físico para transferência offline de grandes volumes quando a largura de banda é insuficiente para o prazo (regra prática: se a transferência pela rede levaria mais de ~1 semana, considerar Snowball). Storage Optimized foca em armazenamento; a versão com computação permite rodar apps no dispositivo.
- **AWS Snowcone**: Snowball portátil (~8 TB), inadequado para grandes volumes (dezenas/centenas de TB).

### Backup
- **AWS Backup**: backup centralizado e gerenciado com políticas de retenção, integrado a EC2/RDS/EFS/EBS/DynamoDB; suporta tiering automático para S3 Glacier Deep Archive. Resposta padrão para retenção de longo prazo (ex.: 7 anos) — não confundir com PITR do DynamoDB (cobre só 35 dias).
- **AWS Backup Vault Lock**: aplica proteção WORM (write-once-read-many) a um cofre de backup, impedindo exclusão ou alteração dos backups armazenados — mesmo por usuários administrativos — durante o período de retenção. Em **modo compliance**, nem a conta raiz consegue burlar a trava após o período de carência; é o equivalente do S3 Object Lock Compliance Mode, mas aplicado ao AWS Backup — resposta padrão para imutabilidade regulatória de backups.

---

## 3. Banco de Dados

### Amazon RDS
- Banco relacional gerenciado (MySQL, PostgreSQL, SQL Server, Oracle etc.).
- **Multi-AZ (instância única/standby)**: réplica **síncrona** em standby em outra AZ, com failover automático — só para disponibilidade/failover, nunca para leitura nem staging (o standby não aceita conexões). É a única opção com RPO próximo de zero entre os mecanismos de recuperação do RDS/Aurora (DMS/CDC e réplicas de leitura são assíncronos). Failover tipicamente leva 60-120 segundos.
- **Multi-AZ DB Cluster**: variante mais nova, com **dois standbys legíveis** (em vez de um standby oculto) usando replicação semi-síncrona — permite descarregar leituras nos standbys (diferente do Multi-AZ tradicional) e reduz o failover para tipicamente **~35 segundos**. Resposta padrão quando o requisito combina alta disponibilidade **e** necessidade de failover mais rápido que o Multi-AZ padrão, sem migrar para Aurora.
- **Read Replica**: réplica **assíncrona** para descarregar tráfego de leitura; deve ter recursos equivalentes à origem para não virar novo gargalo. **Multi-AZ ≠ Read Replica** é a confusão proposital mais recorrente do exame.
- **RDS Proxy**: agrupa/reutiliza um pool de conexões entre a aplicação (tipicamente Lambda) e o banco; resposta padrão quando o sintoma é "timeout de conexão apesar de CPU/memória/disco baixos" (esgotamento de conexões, não de capacidade computacional). Não resolve indisponibilidade total durante updates.
- **RDS Storage Autoscaling**: expande automaticamente o armazenamento sem downtime quando o espaço livre cai abaixo de um limite.
- **RDS Custom**: permite acesso ao sistema operacional subjacente para customizações específicas (ex.: Oracle), mantendo parte da automação gerenciada — diferente do RDS padrão (sem acesso ao SO) e do EC2 puro (sem automação).
- **Backups automáticos (PITR)**: restaura a qualquer ponto dentro do período de retenção configurado — resposta padrão para "restaurar a X minutos antes de uma alteração".
- **RDS Blue/Green Deployments**: cria um ambiente de staging (green) totalmente gerenciado que espelha a produção (blue) via replicação lógica, permitindo testar com segurança upgrades de versão de engine e mudanças de schema antes de promovê-los. O switchover entre blue e green é controlado pelo usuário e tipicamente leva menos de 1 minuto de downtime — resposta padrão para "atualizar a versão de um banco de produção com risco e downtime mínimos" (mais seguro que atualizar in-place a instância diretamente).
- **Parar (stop) uma instância RDS**: forma mais econômica para bancos usados só em janelas específicas e recorrentes.
- **RDS Reserved Instances**: assim como no EC2, o RDS tem sua própria opção de instância reservada — desconto por compromisso de 1-3 anos sobre uma instância de banco com carga base previsível e contínua (não é o mesmo compromisso nem a mesma cobrança da Reserved Instance do EC2).
- **RDS Event Notifications**: o RDS **emite sim** eventos nativos para SNS/EventBridge — mas apenas eventos de **gerenciamento/infraestrutura** (failover, criação/exclusão de instância, conclusão de backup, mudança de parâmetro, etc.). O que o RDS **não** emite nativamente são eventos de **alteração de dados** (ex.: "linha X foi atualizada na tabela Y"). Para reagir a mudanças de dados em uma tabela é preciso um mecanismo intermediário (trigger no banco + polling, ou AWS DMS com CDC), publicando depois em SQS/SNS para os destinos.
- Quando o problema envolve tanto disponibilidade quanto lentidão por relatórios pesados, a resposta correta frequentemente exige Multi-AZ **+** réplica de leitura combinados.
- **IAM Database Authentication**: alternativa a usuário/senha para conectar na instância (MySQL/PostgreSQL) usando **tokens temporários de autenticação** (validade de 15 minutos) gerados via IAM, dispensando gerenciar/rotacionar senha do banco na aplicação — diferente do Secrets Manager (que rotaciona a senha em si, mas a aplicação ainda autentica com usuário/senha). Não é suportado por todas as engines/serviços: por exemplo, o **Amazon DocumentDB não suporta autenticação via IAM para conexões ao banco** — só usuário/senha tradicionais; IAM no DocumentDB serve apenas para controlar ações de gerenciamento no nível da AWS (criar/modificar cluster), nunca para autenticação direta no banco.
- **Criptografar uma instância RDS já existente e não criptografada**: não é possível ativar criptografia em uma instância já criada (nem via checkbox no console, nem habilitando criptografia no bucket S3 de backups automáticos — o usuário nem tem acesso a esse bucket). O único caminho é: criar um **snapshot** da instância → copiar esse snapshot **como snapshot criptografado** (informando uma chave do KMS) → **restaurar** uma nova instância a partir do snapshot criptografado. O mesmo vale para réplicas de leitura: não é possível criar uma réplica criptografada de uma origem não criptografada.

### Amazon Aurora
- Banco relacional gerenciado de alta performance, compatível com MySQL/PostgreSQL.
- **Aurora Global Database**: replica quase em tempo real (tipicamente <1s) entre regiões via infraestrutura dedicada de replicação (não usa os Aurora Replicas comuns) — combinado com estratégia *pilot light*, atinge RTO baixo com menor custo que warm standby ou ativo-ativo. **Write forwarding**: opcional, permite que a região secundária (somente leitura por padrão) encaminhe automaticamente comandos de escrita para a região primária — simplifica a aplicação, que não precisa distinguir endpoint de escrita vs. leitura por região, ao custo de latência adicional na escrita.
- **Aurora Auto Scaling com Aurora Replicas**: escala automaticamente réplicas de leitura conforme a demanda, mantendo HA multi-AZ — resposta padrão para cargas de leitura imprevisíveis. Em caso de failover do writer, a promoção de um Aurora Replica a novo writer segue **tiers de prioridade** configuráveis (0 a 15) definidos por instância.
- **Aurora Serverless**: modo sem servidor que escala a capacidade de computação automaticamente conforme a demanda, cobrando pela capacidade efetivamente consumida — resposta padrão para cargas de banco com tráfego intermitente/imprevisível ou ambientes de dev/test que não justificam capacidade provisionada fixa. **v1** escala em minutos e chega a pausar completamente em ociosidade (cobrança zero de computação); **v2** escala em segundos, de forma granular, e não pausa completamente — v2 é a versão recomendada atualmente e a mais citada na prova. Diferente do Aurora provisionado (capacidade fixa, mais previsível/econômica para cargas estáveis e constantes).
- **Aurora Backtrack**: "rebobina" o cluster para um ponto no tempo específico dentro de uma janela configurada **sem precisar restaurar um novo cluster a partir de snapshot** — mais rápido que PITR tradicional para reverter um erro operacional recente (ex.: DELETE/UPDATE indevido), mas só disponível para Aurora MySQL (não PostgreSQL).
- **Database Cloning**: cria cópias consistentes em minutos compartilhando armazenamento (copy-on-write) — ideal para staging sob demanda, sem `mysqldump`.

### Amazon DynamoDB
- NoSQL serverless com escala automática.
- **Capacidade sob demanda** escala instantaneamente para tráfego imprevisível; **provisionada + auto scaling** é mais econômica para carga estável e previsível, mas reage mais devagar a picos súbitos.
- **DynamoDB Global Tables**: réplicas ativas automáticas e bidirecionais entre regiões — para DR/replicação multi-região, não para absorver picos de tráfego local.
- **DAX**: cache in-memory nativo do DynamoDB, resposta padrão para "reduzir latência de leitura sem alterar a aplicação nem gerenciar infraestrutura" (ao contrário do ElastiCache, que exige integração manual no código).
- **PITR**: restaura a qualquer ponto dos últimos 35 dias; **Streams**: captura ordenada de alterações, usada para auditoria e triggers.
- **TTL**: exclui automaticamente itens expirados via atributo de timestamp — solução nativa e gratuita para expurgo de dados antigos.
- **DynamoDB Standard-IA**: classe de custo reduzido para dados de acesso pouco frequente, combinável com capacidade provisionada para cargas estáveis.
- Não é indicado para armazenar arquivos binários grandes (isso é S3); GSI melhora consultas, não custo/tráfego.
- **Partição quente (hot partition) e design de partition key**: o throughput do DynamoDB é distribuído entre partições físicas com base na partition key — uma key com baixa cardinalidade ou acesso muito desigual (ex.: `status` com poucos valores possíveis, ou um ID de cliente "celebridade" concentrando tráfego) cria uma **partição quente**, gargalo mesmo com capacidade total da tabela alta e ociosa nas demais partições. **Adaptive Capacity** (nativo, sem configuração) redistribui automaticamente capacidade não usada para partições quentes em segundos — mas a correção estrutural real é desenhar a partition key com **alta cardinalidade** (ex.: incluir um sufixo/hash, ou compor com outro atributo) para espalhar o acesso uniformemente.
- **Exportação nativa para S3 (point-in-time export)**: exporta o conteúdo de uma tabela (ou histórico via PITR) direto para o S3 sem consumir capacidade de leitura provisionada nem afetar a performance da tabela — resposta padrão para "analisar dados históricos do DynamoDB via Athena/EMR sem impactar a carga de produção", combinado tipicamente com DAX (acesso rápido aos itens recentes) + exportação para S3 (consulta analítica dos dados históricos).

### Amazon ElastiCache (Redis/Memcached)
- Cache gerenciado em memória; requer integração explícita no código (mais esforço que o DAX nativo do DynamoDB). Usado também para gerenciamento distribuído de sessões entre instâncias EC2 atrás de um ALB (elimina *sticky sessions*).
- **Redis com Multi-AZ + failover automático** é a única configuração que garante recuperação sem perda de dados em falha de AZ; Memcached não possui replicação/failover nativo, e Redis sem Multi-AZ (mesmo com cluster/sharding) não garante alta disponibilidade entre zonas.
- **Estratégias de cache**: **Write-through** (a aplicação escreve simultaneamente no cache e no banco a cada gravação, mantendo o cache sempre atualizado — ideal quando a leitura logo após a escrita precisa refletir o dado mais recente) vs **Lazy loading / cache-aside** (só popula o cache sob demanda, na primeira leitura de um item — mais simples, mas pode servir dados desatualizados até o TTL expirar). A escolha certa depende de o cenário exigir consistência imediata pós-escrita (write-through) ou tolerar leitura levemente defasada em favor de menos escrita desnecessária no cache (lazy loading).

### Outros bancos de dados
- **Amazon Neptune**: banco de dados de grafos totalmente gerenciado, otimizado para armazenar e consultar relacionamentos altamente conectados (redes sociais, sistemas de recomendação, detecção de fraude baseada em grafos) via Gremlin, SPARQL ou openCypher — resposta padrão quando o requisito menciona explicitamente "relacionamentos"/"grafo" como modelo de dados central, diferente de um banco relacional (RDS/Aurora) ou de documento (DocumentDB).
- **Amazon Keyspaces (for Apache Cassandra)**: banco de dados wide-column gerenciado e compatível com a API do Apache Cassandra (CQL), serverless e com escala automática — resposta padrão para migrar cargas Cassandra existentes para a AWS sem gerenciar cluster, ou para novas cargas que precisam do modelo de dados wide-column com alta taxa de escrita.
- **Amazon DocumentDB**: compatível com MongoDB; para HA e DR, distribuir em múltiplas AZs com backups automáticos e snapshots no S3.
- **Amazon QLDB**: banco ledger imutável e verificável, já multi-AZ nativamente; para análise sem impactar performance, exportar dados para S3 e consultar via Amazon Athena.
- **Amazon Redshift**: data warehouse gerenciado para OLAP; não serve para ingestão contínua de IoT nem para servir dados via API de baixa latência.
- **Amazon Timestream**: banco de dados serverless otimizado para séries temporais (métricas de IoT, telemetria, monitoramento de aplicações), com armazenamento em camadas automático (dados recentes na memória, dados antigos em storage mais barato) e funções analíticas nativas de séries temporais — resposta padrão quando o requisito menciona explicitamente "dados de série temporal" em grande escala, diferente de usar um RDS/DynamoDB genérico para o mesmo fim.

---

## 4. Rede e Entrega de Conteúdo

### VPC — fundamentos
- **Security Groups**: firewall stateful por instância/interface, allow-list, sem regra de "deny" explícita.
- **Network ACLs**: firewall stateless por sub-rede, permite allow e deny explícitos; raramente é a causa de falhas de comunicação quando configurada com regras padrão (o security group do recurso de destino é o ponto de checagem mais comum).
- **Internet Gateway (IGW)**: comunicação entre VPC e internet, exclusivo de sub-redes públicas; uma VPC só pode ter um IGW.
- **NAT Gateway**: permite que instâncias privadas iniciem conexões de saída à internet; deve haver **um NAT Gateway por AZ** (gerenciado pela AWS, não instâncias NAT autogerenciadas) para evitar ponto único de falha e manter tráfego dentro da AZ.
- **VPC Gateway Endpoint (S3 e DynamoDB)**: rota 100% privada dentro da rede AWS, sem passar por internet/NAT — resposta padrão sempre que o requisito é "tráfego não pode passar pela internet" ao acessar S3/DynamoDB. NAT Gateway **nunca** resolve esse requisito, pois ainda envolve rota pública. Para restringir um bucket S3 a só aceitar tráfego vindo de um endpoint específico (mesmo com credenciais IAM válidas usadas de fora), combinar o endpoint com uma bucket policy usando a condição `aws:SourceVpce` (ou `aws:SourceVpc`) — nega qualquer requisição que não passe por aquele endpoint/VPC.
- **VPC Interface Endpoint (via AWS PrivateLink)**: usado para a maioria dos demais serviços gerenciados (Comprehend, Translate, Step Functions, AMP, KMS etc.) — S3 e DynamoDB usam especificamente o tipo *gateway*, não interface (pegadinha recorrente).
- **AWS PrivateLink**: acesso privado a serviços críticos entre VPCs sem exposição à internet — recomendado tanto para comunicação entre microserviços quanto para acesso a serviços AWS gerenciados.
- **Bastion Host**: ponto único de acesso administrativo em sub-rede pública; instâncias privadas devem aceitar SSH apenas do IP **privado** do bastion (nunca do público).
- **AWS Systems Manager Session Manager**: resposta padrão para "eliminar chaves SSH compartilhadas" mantendo acesso seguro, auditável e escalável — combinado com VPC Endpoints para gerenciar EC2 totalmente privado, sem bastion hosts.
- **AWS Client VPN**: acesso remoto seguro a recursos em VPC; habilitar logs de conexão no S3 com ciclo de vida para Glacier é a prática recomendada de segurança e custo.
- **VPC Flow Logs**: captura metadados de tráfego IP (origem, destino, porta, protocolo, ACCEPT/REJECT) entrando/saindo de interfaces de rede, sub-redes ou toda a VPC — **não captura o conteúdo/payload do tráfego**, só metadados de conexão. Pode ser publicado em CloudWatch Logs (consulta em tempo quase real) ou S3 (análise em lote/custo menor); é a fonte de dados de rede usada pelo GuardDuty e Amazon Detective. Resposta padrão para "diagnosticar por que o tráfego entre dois recursos está sendo bloqueado" (permite ver rejeições REJECT) ou para auditoria de rede — diferente do CloudTrail (chamadas de API, não pacotes de rede).

### Interconexão de redes
- **AWS Transit Gateway**: hub central que conecta centenas de VPCs/contas e redes on-premises via rotas (inclusive inter-regionais) — resposta padrão para conectar muitas VPCs de forma centralizada e escalável; VPC Peering não escala (complexidade combinatória) e múltiplas VPNs/Direct Connect dedicados são caras.
- **VPC Peering**: conexão ponto a ponto entre duas VPCs; não transitiva, não escala para muitas VPCs.
- **AWS Direct Connect**: conexão privada dedicada on-premises ↔ AWS, baixa latência previsível. Estratégia recomendada: Direct Connect como principal + VPN Site-to-Site como backup barato (duplicar Direct Connect é caro); uma única conexão compartilhada via Transit Gateway entre várias VPCs é mais barata que múltiplas conexões dedicadas.
- **Ordem de avaliação de rotas no Transit Gateway (Direct Connect vs. VPN)**: quando um Transit Gateway tem tanto uma conexão Direct Connect quanto uma Site-to-Site VPN anexadas para o mesmo destino, a avaliação de rotas prioriza automaticamente o **Direct Connect primeiro, depois a VPN** — essa ordem não é configurável nem invertida simplesmente "definindo a VPN como ativa"; tentar usar a VPN como conexão ativa e o DX como failover não funciona como esperado nesse desenho.
- **Resiliência máxima do Direct Connect**: exige conexões terminando em **dispositivos separados em mais de um DX location** — múltiplas interfaces virtuais sobre uma única conexão física continuam com ponto único de falha (mesmo hardware), e usar "o parceiro de DX mais confiável" não elimina esse risco. Só múltiplas conexões físicas em locais distintos removem o ponto único de falha de verdade.
- **AWS VPN Site-to-Site**: túnel IPsec sobre a internet pública, usado como backup do Direct Connect. Cada conexão VPN tem exatamente **2 túneis** (não é possível adicionar mais túneis a uma conexão existente) e um teto de **~1,25 Gbps de throughput por túnel**. Quando esse limite não é suficiente, a solução é anexar as conexões VPN a um **Transit Gateway** e usar **roteamento ECMP (Equal-Cost Multi-Path)** para agregar múltiplas conexões VPN em paralelo — ECMP para Site-to-Site VPN só é suportado com Transit Gateway, não com Virtual Private Gateway.
- **AWS VPC Lattice**: serviço de application networking (camada 7) que conecta, monitora e protege a comunicação **entre serviços** — não entre redes inteiras — através de múltiplas VPCs e contas, sem exigir gerenciamento manual de peering/rotas. Diferente do **Transit Gateway** (camada 3, conecta VPCs/redes inteiras via rotas IP): o VPC Lattice entende HTTP/HTTPS/gRPC e permite políticas de acesso granulares por serviço (via IAM). Resposta padrão quando o requisito é service-to-service networking e observabilidade em arquiteturas de microsserviços multi-conta, não conectividade de rede em larga escala.

### Load Balancers
- **Application Load Balancer (ALB)**: camada 7 (HTTP/HTTPS), health checks de conteúdo real da aplicação (detecta erros 5xx via requisição HTTP); suporta AWS WAF diretamente e roteamento por path/host/header; origem recomendada no CloudFront para conteúdo dinâmico.
- **Network Load Balancer (NLB)**: camada 4 (TCP/UDP), IP estático, altíssima performance. **Também suporta health checks** (TCP, HTTP ou HTTPS) — a diferença real para o ALB não é "ausência de health check", mas sim a ausência de roteamento por conteúdo HTTP (path/host/header) e a falta de integração nativa com AWS WAF; único LB que suporta tráfego UDP (jogos, streaming).
- **Deregistration delay (connection draining)**: tempo que o load balancer aguarda antes de finalizar a remoção de um alvo do target group (ex.: durante scale-in), permitindo que requisições em andamento terminem antes da instância sair de circulação. Padrão de **300 segundos**, ajustável até **3.600 segundos** — resposta padrão para "requisições de longa duração sendo interrompidas quando o Auto Scaling remove uma instância", diferente de sticky sessions (afinidade de sessão, não protege requisições em andamento) e de cooldown do Auto Scaling (evita novas ações de scaling em sequência rápida, não afeta requisições já em curso).
- **Gateway Load Balancer (GWLB)**: especializado para integrar appliances de segurança de terceiros (firewalls virtuais), combinando balanceamento com encapsulamento GENEVE (porta 6081) — resposta padrão para "inspecionar todo o tráfego antes de chegar aos servidores".
- **Cross-zone load balancing**: distribui o tráfego igualmente entre **todos** os alvos de **todas** as AZs registradas, independente de quantos alvos existem em cada uma. No **ALB** vem **habilitado por padrão e sem custo extra**; no **NLB/GWLB** vem **desabilitado por padrão**, e habilitar gera cobrança de transferência de dados entre AZs — resposta padrão quando o sintoma é "uma AZ com poucos alvos recebe tráfego desproporcional" atrás de um NLB.
- **Sticky sessions (afinidade de sessão)**: mantém um cliente sempre no mesmo alvo. No ALB, via cookie (gerado pelo próprio LB ou pela aplicação, com duração configurável); no NLB, via IP de origem do cliente. Contraindicado quando o objetivo é distribuição uniforme de carga — é sempre um trade-off entre consistência de sessão e balanceamento perfeito.
- **Tipos de destino do ALB (target types)**: `instance` (EC2 por ID), `IP` (endereço IP, inclusive on-premises via VPN/Direct Connect ou em outra VPC via peering) e `Lambda` (invoca a função diretamente; não requer health check porque a escala do Lambda já é automática/gerenciada).
- **Classic Load Balancer (CLB)**: geração legada (camada 4 básica e camada 7 limitada), sem paridade de recursos com ALB/NLB — na prova, quase nunca é a resposta certa quando a pergunta pede um requisito específico (WAF, path-based routing, IP estático, UDP); existe majoritariamente como distrator.

### Entrega de conteúdo e DNS
- **Amazon Route 53**: DNS gerenciado com políticas de roteamento (simples, ponderado, latência, geolocalização, geoproximidade, failover, multivalue) + health checks. **Roteamento ponderado** é o mecanismo padrão para implantações **blue/green graduais em nível de infraestrutura completa** (não só de banco de dados): direcionar uma fração pequena do tráfego a um ambiente de teste implantado à parte (ex.: via uma stack CloudFormation separada da produção) e aumentar o peso progressivamente conforme os testes passam — diferente do roteamento de **failover**, que serve para recuperação de desastre (só ativa o ambiente secundário se o primário ficar não íntegro), não para migração gradual e controlada de tráfego.
- **Amazon CloudFront**: CDN global; suporta origem S3 (estático) e ALB/origem personalizada on-premises (dinâmico) simultaneamente em uma mesma distribuição (multi-origem, com cache behaviors por path); absorve picos/DDoS na borda antes da origem; cache pode ser personalizado por cabeçalho (ex.: `Accept-Language`).
- **AWS Global Accelerator**: usa IPs anycast e a rede backbone da AWS para rotear tráfego TCP/UDP ao endpoint mais próximo e saudável, com failover automático; não faz cache de conteúdo (diferente do CloudFront) — ideal para apps multi-região não-HTTP ou que precisam de IP estático (combinado com NLB/ALB como endpoints).

---

## 5. Segurança, Identidade e Criptografia

### IAM
- Usuários, grupos, roles e políticas seguindo o **princípio do menor privilégio**: evitar `*` como principal, ações amplas (`lambda:*`), ou permissões concedidas a todos os recursos quando só um é necessário.
- **IAM Role > qualquer credencial estática**: sempre que EC2, Lambda ou ECS precisam acessar outro serviço AWS de forma segura, a resposta é uma IAM Role (nunca usuário IAM, grupo IAM, ou credenciais copiadas/hardcoded). Role de instância EC2, `taskRoleArn` do ECS, e execution role do Lambda são os mecanismos corretos conforme o serviço.
- **Condições em políticas**: podem combinar múltiplas condições (ex.: `aws:PrincipalOrgID`, região, IP) — restringem a permissão apenas quando *todas* as condições se cumprem simultaneamente.
- **Política de senha global do IAM**: aplica requisitos de complexidade/comprimento centralizadamente; rotação periódica obrigatória não é nativa do IAM.
- **Lógica de avaliação de políticas**: um **deny explícito sempre vence um allow explícito**, não importa em quantas outras políticas (ou de quantos outros princípios) o allow apareça — pegadinha clássica em questões que combinam múltiplas policies/statements na mesma pergunta. Por padrão (sem statement algum), o resultado é *implicit deny*; basta um único `Deny` explícito para anular qualquer `Allow` concorrente.
- **Security Group referenciando outro Security Group como origem/destino** (em vez de um CIDR/IP): permite que a regra acompanhe automaticamente o grupo de instâncias associado ao SG referenciado (ex.: "permitir porta do banco só a partir do SG da camada de aplicação"), sem precisar atualizar IPs manualmente conforme instâncias são criadas/destruídas — mais robusto e escalável que regras baseadas em IP fixo para comunicação entre camadas.
- **Política baseada em identidade vs. baseada em recurso — elemento `Principal`**: toda política baseada em **recurso** (bucket policy do S3, política de fila do SQS, política de chave do KMS, resource policy do Lambda) precisa declarar explicitamente um elemento `Principal` indicando quem tem acesso — sem ele, a permissão não é concedida (causa clássica de "acesso entre contas negado apesar da política parecer correta"). Já uma política baseada em **identidade** (anexada a um usuário/grupo/role) nunca leva `Principal`, pois o principal já é a própria identidade à qual a política está anexada.
- **STS AssumeRole (acesso entre contas)**: mecanismo padrão para um principal da Conta A acessar recursos na Conta B — a role na Conta B define uma **trust policy** (quem pode assumi-la) separada da **permission policy** (o que ela pode fazer), e o AWS STS emite credenciais temporárias via `sts:AssumeRole`. Sempre preferível a criar um usuário IAM duplicado em cada conta ou compartilhar credenciais de longo prazo entre contas.
- **Permission Boundaries**: definem o **teto máximo** de permissões que um usuário/role pode ter, independente do que as policies baseadas em identidade anexadas a ele concedem — a permissão efetiva é sempre a intersecção entre a policy identity-based e o boundary. Resposta padrão para "delegar a criação de roles/policies a administradores menos confiáveis sem risco de escalonamento de privilégio" (ex.: um admin júnior pode criar uma role com `AdministratorAccess`, mas se o boundary limitar a S3 read-only, o resultado efetivo nunca ultrapassa isso).
- **IAM Access Analyzer**: analisa políticas baseadas em recurso (bucket policy, política de role, de fila, de chave KMS) e identifica proativamente recursos compartilhados com entidades externas à conta/organização (acesso público ou entre contas não intencional) — resposta padrão para "detectar antecipadamente um bucket/role exposto por engano", antes mesmo de um GuardDuty ou Security Hub agregarem o achado.
- **ABAC (Attribute-Based Access Control)**: concede permissões com base em **tags** do principal e do recurso (via condições como `aws:ResourceTag/chave` e `aws:PrincipalTag/chave`) em vez de listar ARNs de recursos específicos (RBAC tradicional) — escala melhor quando o número de recursos/times cresce dinamicamente, pois uma única policy baseada em tag cobre recursos futuros automaticamente, sem precisar editar a policy a cada novo recurso criado.

### AWS Organizations
- **Service Control Policies (SCPs)**: aplicadas em Unidades Organizacionais (OUs), definem o teto de permissões para todas as contas-filhas de forma centralizada e escalável — resposta padrão para restringir serviços/ações em toda a organização (ex.: impedir criação de Internet Gateway, restringir regiões permitidas).
- **AWS RAM (Resource Access Manager)**: compartilha recursos AWS (sub-redes de uma VPC, Transit Gateway attachments, licenças, regras do Route 53 Resolver) entre múltiplas contas de uma AWS Organization sem duplicar o recurso nem usar peering/replicação — resposta padrão para "compartilhar centralmente um recurso caro ou de infraestrutura compartilhada (ex.: Transit Gateway, sub-rede) entre várias contas sem replicar infraestrutura", reduzindo custo e complexidade de gerenciamento multi-conta.
- **S3 Block Public Access (nível de conta) + SCP**: combinação preventiva para garantir que nenhum bucket fique público, à prova de alteração por usuários — soluções baseadas em detecção/remediação (GuardDuty, Trusted Advisor) são sempre reativas.
- Contatos alternativos da conta + listas de distribuição de e-mail para a conta raiz: prática recomendada para notificações críticas sem expor a caixa raiz a todos os usuários.

### Criptografia e certificados
- **AWS KMS**: gerenciamento central de chaves de criptografia. **SSE-KMS com CMK e rotação automática** (anual ou programável) permite auditoria via CloudTrail — sempre superior a **SSE-S3** (sem controle/rotação de chave) e **SSE-C** (cliente gerencia tudo).
- **AWS CloudHSM**: HSM dedicado; para alta disponibilidade, implantar em múltiplas AZs com sincronização entre elas — nunca instância única, nem armazenar chaves em EC2 Instance Store (efêmero).
- **AWS Certificate Manager (ACM)**: provisiona/gerencia certificados SSL/TLS com renovação automática — mas isso só funciona para certificados **emitidos pelo próprio ACM**; certificados importados de CA externa exigem monitoramento (AWS Config + EventBridge + SNS) e rotação **manual**. ACM Private CA emite de uma CA privada gerenciada.
- Compartilhar AMI criptografada entre contas: ajustar `launchPermission` da AMI **e** a política da CMK do KMS para permitir `kms:Decrypt` pela conta destino — nunca tornar a AMI pública.

### Segredos
- **AWS Secrets Manager**: resposta padrão para rotação **automática** de credenciais de banco de dados (RDS/Aurora), com replicação multi-região de segredos — sempre vence alternativas que envolvam Lambda customizada para rotacionar segredos em S3/EFS/Parameter Store. O período de rotação é **configurável** (ex.: a cada 14, 30 ou 90 dias via `RotationRules`), não um valor fixo único.
- **AWS Systems Manager Parameter Store**: armazena parâmetros criptografados via KMS, mas **sem rotação automática nativa** (diferença chave frente ao Secrets Manager); acesso requer IAM Role com permissão de leitura do parâmetro + `kms:Decrypt`.

### Proteção de rede e aplicação
- **AWS WAF**: firewall de aplicação (camada 7) contra SQL Injection, XSS e regras de taxa (rate-based, contra HTTP flood); suporta regras de geolocalização; funciona com ALB, API Gateway e CloudFront — **não** com NLB. Não fornece HTTPS (isso é ACM).
- **AWS Shield Standard vs. Shield Advanced**: Standard é básico/gratuito e não protege contra SQLi/XSS; Advanced oferece mitigação automática de DDoS volumétrico, monitoramento contínuo e suporte 24x7 do DRT. Shield Advanced pode proteger diretamente Elastic IP, Network Load Balancer, Application Load Balancer, CloudFront, Global Accelerator e Route 53 — inclusive recursos de camada 4 (NLB/EIP) que o WAF nunca alcança, já que o WAF só se aplica a ALB/API Gateway/CloudFront.
- **AWS Firewall Manager**: gerenciamento centralizado de regras WAF/Shield/Security Groups em múltiplas contas/regiões.
- **AWS Network Firewall**: firewall de rede gerenciado com filtragem stateful em nível de VPC (regras baseadas em domínio, IPS/IDS, inspeção de payload) — diferente do AWS WAF (camada 7, HTTP, aplicado a ALB/API Gateway/CloudFront) e do AWS Firewall Manager (gerencia centralmente regras de WAF/Shield/Security Groups em várias contas, mas não é ele mesmo um firewall de rede); resposta padrão para "inspecionar e filtrar tráfego de rede genérico (não só HTTP/HTTPS) dentro de uma VPC".
- WAF trata camada de aplicação; Shield trata DDoS de rede/transporte — um nunca substitui o outro.

### Detecção, auditoria e conformidade
- **AWS CloudTrail**: registra todas as chamadas de API (quem, quando, o quê); só monitora/audita, não impede nem reverte ações.
- **AWS Config**: avalia continuamente a conformidade de recursos contra regras (gerenciadas ou customizadas com Lambda); combinado com triggers → Lambda permite correção automática e alertas em tempo real; combinado com CloudTrail forma a dupla padrão de auditoria/rastreabilidade. **Conformance Packs**: coleções implantáveis de regras do Config + ações de remediação, aplicáveis como uma unidade única em uma conta/região ou centralizadamente em todas as contas-membro de uma AWS Organization — resposta padrão para "padronizar avaliação e remediação de governança em várias contas com baixo esforço operacional" (diferente do Security Hub, focado em postura/padrões de segurança agregados, não em pacotes de regras de governança com remediação embutida).
- **Amazon GuardDuty**: detecção de ameaças via análise de logs (VPC Flow Logs, CloudTrail, DNS); gera alertas, **não bloqueia** automaticamente.
- **Amazon Detective**: correlaciona VPC Flow Logs, CloudTrail e GuardDuty para investigação aprofundada de atividades suspeitas.
- **Amazon Macie**: descoberta e proteção de dados sensíveis (PII) no S3; combinado com EventBridge + SNS notifica automaticamente sem Lambda intermediária.
- **Amazon Inspector**: avalia vulnerabilidades periodicamente; não bloqueia tráfego em tempo real.
- **AWS Security Hub**: agrega, prioriza e correlaciona findings de segurança de múltiplos serviços (GuardDuty, Inspector, Macie, Config, IAM Access Analyzer, Firewall Manager) e de ferramentas de parceiros terceiros em um painel único, com verificações automatizadas contra padrões de conformidade (CIS, PCI DSS) — resposta padrão para "visão centralizada e priorizada de postura de segurança em toda a conta/organização", diferente do GuardDuty (só detecta ameaças) e do Config (só avalia conformidade de configuração de recursos individuais).
- **AWS Audit Manager**: coleta evidências continuamente para simplificar auditorias de conformidade contra frameworks pré-construídos (PCI DSS, HIPAA, GDPR) — diferente do AWS Artifact (portal estático de documentos de conformidade produzidos pela própria AWS, não coleta evidências do ambiente do cliente) e do AWS Config (avalia configuração técnica de recursos, não organiza evidências de auditoria de processo).
- **AWS Trusted Advisor**: recomendações de custo/segurança/performance; não monitora expiração de certificados ACM nem substitui Config.
- **AWS Artifact**: portal de documentos de conformidade e auditoria (SOC, ISO, PCI DSS); não monitora em tempo real nem configura serviços automaticamente.

### Identidade federada e autorização
- **Amazon Cognito**: autenticação/autorização de usuários finais. **User Pool Authorizer** nativo do API Gateway valida tokens sem Lambda intermediária. **Identity Pool** concede credenciais temporárias assumindo uma IAM Role — erro de acesso pós-login geralmente é a Role incorreta configurada no Identity Pool. Grupos/atributos personalizados (refletidos no JWT) resolvem autorização por atributo de negócio (ex.: assinatura premium).
- **AWS IAM Identity Center (AWS SSO) + SAML 2.0**: federação de identidades para SSO centralizado em múltiplas contas AWS e sistemas de terceiros; para manter o Active Directory local como fonte de identidade, exige confiança bidirecional com o AWS Managed Microsoft AD (AWS Directory Service).
- **AWS Directory Service — as 3 opções**: **AWS Managed Microsoft AD** (Active Directory real, gerenciado pela AWS, compatível nativamente e com suporte a confiança bidirecional com AD on-premises — é a opção que integra com IAM Identity Center acima); **AD Connector** (não é um diretório em si, e sim um proxy que redireciona a autenticação para um Active Directory on-premises existente, sem replicar nenhum dado de diretório para a AWS — resposta padrão quando o requisito é manter o AD on-premises como única fonte de identidade); **Simple AD** (implementação simplificada compatível com Samba, sem recursos completos de AD como confiança de floresta/domínio ou replicação — opção mais barata, usada quando não há necessidade dos recursos completos do AD). A escolha entre as três depende de precisar ou não do conjunto completo de recursos do AD e de manter (ou não) o diretório on-premises como fonte única de identidade.

### Dados sensíveis em escala
- **AWS Lake Formation**: cria um data lake governado sobre fontes existentes (S3 + RDS via Glue), com permissões granulares centralizadas — incluindo segurança em nível de **linha e coluna/célula** — sem duplicar ou mover dados fisicamente.

---

## 6. Integração, Mensageria e Streaming

### Filas e notificações
- **Amazon SQS**: fila gerenciada para desacoplamento assíncrono. **Standard** (alta taxa, pode duplicar/desordenar) vs **FIFO** (ordem garantida + deduplicação via Message Deduplication ID — resposta padrão para "ordem exata" ou "prevenção de duplicação"). **Visibility Timeout** deve ser maior que o tempo de processamento, senão causa reprocessamento/duplicidade — quando o processamento de uma mensagem específica está demorando mais do que o previsto, a API `ChangeMessageVisibility` estende o timeout dinamicamente em runtime, sem precisar esperar o timeout original expirar. **Dead-Letter Queue (DLQ)**: retém mensagens com falha sem impactar o processamento das demais, após um número configurável de tentativas de recebimento (`maxReceiveCount`). Usada como buffer entre S3→Lambda, API→DynamoDB, ou como camada de confirmação imediata com processamento assíncrono em segundo plano (miniaturas de imagem, picos de vendas).
- **Padrão de fila com prioridade**: SQS não tem priorização nativa de mensagens (nem FIFO, nem visibility timeout, nem short/long polling resolvem isso). A resposta padrão é usar **duas filas Standard separadas** (ex.: uma para tráfego "pago"/prioritário, outra para "gratuito") e fazer a **aplicação consumidora sondar (poll) a fila prioritária primeiro**, só recorrendo à fila secundária quando a primeira estiver vazia — a priorização acontece na lógica do consumidor, nunca dentro do próprio SQS.
- **Amazon SNS**: pub/sub para notificações e fan-out (distribui para múltiplas filas SQS); não garante persistência/reentrega como o SQS — não deve ser usado sozinho como camada de comunicação garantida. **SNS + SQS com filtragem de mensagens**: tópico único roteando para múltiplas filas separadas por tipo, sem múltiplos pipelines. **SNS com destino de fallback SQS**: retém mensagens não entregues por falhas transitórias.
- **Amazon EventBridge** (antigo CloudWatch Events): barramento de eventos serverless para regras baseadas em evento ou cron; permite rotear um único evento para múltiplos destinos simultaneamente (mais flexível que notificações de evento S3 tradicionais); captura chamadas de API via CloudTrail em tempo real.
- **Amazon MQ**: broker gerenciado compatível com ActiveMQ/RabbitMQ, com failover automático ativo/standby multi-AZ — substitui broker autogerenciado em EC2; sem integração nativa direta com Lambda como fonte de invocação.
- **Amazon SES (Simple Email Service)**: envio/recebimento de e-mail transacional e em massa gerenciado, com gestão de bounce/complaint e alta capacidade de entrega — aparece ocasionalmente em simulados como resposta para "enviar e-mails a partir de uma aplicação sem gerenciar servidor de e-mail próprio". ⚠️ Não consta na lista oficial de serviços em escopo do exam guide SAA-C03 (apêndice AWS) — trate como conhecimento complementar, não como alvo prioritário de estudo.

### APIs
- **Amazon API Gateway**: cria/publica/protege APIs REST/HTTP/WebSocket, tipicamente na frente de Lambda; integra nativamente com Cognito (autorização), WAF (proteção) e Usage Plans/API Keys (controle de consumo).
- **AWS AppSync**: API GraphQL gerenciada com sincronização em tempo real; integra fontes de dados (RDS, DynamoDB) via **resolvers personalizados que invocam Lambda** — AppSync não roda dentro de uma VPC.
- **AWS Step Functions**: orquestração de workflows serverless coordenando múltiplos serviços; para acessar recursos em VPC privada, usar VPC Endpoints (S3/RDS) + Systems Manager Session Manager (EC2), nunca Internet Gateway/NAT para esse fim.
- **Amazon AppFlow**: serviço de integração totalmente gerenciado que transfere dados de forma segura entre aplicações SaaS de terceiros (Salesforce, Slack, ServiceNow, Zendesk etc.) e serviços AWS (S3, Redshift) sem escrever código de integração customizado — resposta padrão para "sincronizar dados entre uma aplicação SaaS de terceiros e um data lake/data warehouse na AWS" sem construir um pipeline ETL próprio do zero.

### Streaming
- **Amazon Kinesis Data Streams**: ingestão/processamento de streams em tempo real com escala automática (sensores IoT, telemetria) antes de persistir no S3/RDS.
- **Amazon Data Firehose** (renomeado de "Kinesis Data Firehose"): entrega gerenciada de streams a S3/OpenSearch/Redshift, com transformação via Lambda embutida — resposta padrão para levar logs (CloudWatch Logs subscription filter) ao OpenSearch quase em tempo real.
- **Amazon Kinesis Data Analytics** (renomeado para **Amazon Managed Service for Apache Flink**): processa/consulta streams continuamente via SQL/Flink **antes** dos dados serem persistidos — resposta padrão quando o requisito é consultar/transformar dados de streaming em tempo quase real, mais rápido do que gravar primeiro no S3 e consultar depois via Athena/Firehose. Não serve para consultar dados já persistidos em lote (isso é Athena) nem para escalar capacidade de EC2 (não tem relação com Auto Scaling). Pipeline recorrente: **Kinesis Data Streams (captura) → Managed Service for Apache Flink (consulta em tempo real) → Data Firehose (persiste no S3/Redshift/OpenSearch)**.
- **Kinesis Agent**: agente instalável em servidores para enviar dados a streams; mais esforço operacional que subscription filter direto.
- **Amazon Kinesis Video Streams**: ingestão de vídeo em tempo real; combinado com Rekognition Video (análise) + CloudWatch (alertas) + S3 (armazenamento) forma o pipeline padrão de monitoramento de vídeo.
- **Amazon Elastic Transcoder**: serviço gerenciado de transcodificação de mídia (conversão de formatos de vídeo/áudio) sem gerenciar servidores — serviço mais simples e legado; hoje muitas arquiteturas novas usam o AWS Elemental MediaConvert para casos avançados (mas o MediaConvert está fora do escopo oficial do exame SAA-C03). O Elastic Transcoder ainda pode ser a resposta correta quando a pergunta pede "converter formatos de mídia sem gerenciar servidores" de forma simples.
- **Amazon MSK (Managed Streaming for Kafka)**: streaming resiliente via clusters multi-AZ + Auto Scaling baseado em métricas do CloudWatch.

---

## 7. Migração de Dados e Big Data / Analytics

### Migração
- **AWS DMS (Database Migration Service)**: migração/replicação contínua de bancos de dados com **CDC (Change Data Capture)** para alterações incrementais quase em tempo real, mantendo o banco de origem online durante toda a migração; para segurança, usar múltiplas instâncias de replicação em sub-redes privadas, Multi-AZ e criptografia em trânsito e em repouso. Não serve para mover grandes volumes de arquivos (isso é DataSync).
- **AWS Application Migration Service (MGN)**: migração de servidores com replicação contínua e mínima interrupção; combinar com **AWS Application Discovery Service** antes da migração para mapear dependências. Sucessor recomendado do **AWS Server Migration Service (SMS)** — SMS ainda consta como "em escopo" no exam guide oficial, mas hoje é considerado legado; se uma questão apresentar SMS como opção junto de MGN para uma migração nova, MGN é a resposta mais atual.
- **AWS Migration Hub**: painel central que agrega e rastreia o progresso de migrações de servidores/aplicações e bancos de dados em andamento através de múltiplas ferramentas da AWS (Application Discovery Service, MGN, DMS) e de parceiros, em um único local — resposta padrão para "ter visibilidade centralizada do status de uma migração em larga escala que usa várias ferramentas diferentes", não uma ferramenta de migração em si.

### ETL e análise
- **AWS Glue**: ETL serverless gerenciado. **Job Bookmarks** rastreiam execuções anteriores para processar só dados novos (evita reprocessamento); `FindMatches` é ML para identificar duplicados, não controla o que já foi processado. Para segurança e custo, combinar VPC Endpoint Gateway (tráfego privado ao S3) com formatos colunares comprimidos (Parquet/ORC), reduzindo volume processado.
- **AWS Glue DataBrew**: ferramenta visual de preparação/limpeza de dados **sem escrever código**, com fórmulas pré-construídas para mascarar/substituir/padronizar dados sensíveis — resposta padrão para "limpar ou mascarar dados diretamente de uma fonte como o RDS sem esforço de desenvolvimento", diferente do Athena (exigiria escrever SQL/regex manualmente) e do Macie (só descobre dados sensíveis no S3, não conecta diretamente ao RDS nem faz a limpeza).
- **Amazon Athena**: consultas SQL serverless ad hoc direto sobre dados no S3 — resposta padrão para análises simples e sob demanda sem provisionar infraestrutura; particionamento e formato colunar melhoram performance e reduzem custo por consulta. **Tamanho de arquivo é uma pegadinha de performance**: arquivos únicos grandes demais e não divisíveis limitam o paralelismo (a consulta espera um único leitor terminar o arquivo inteiro); arquivos pequenos demais (regra prática: abaixo de ~128 MB) geram overhead de metadados (abrir/listar/ler cabeçalho de cada arquivo). O ponto ideal é converter para um formato colunar comprimido (Parquet/ORC via Glue ETL) e particionar por colunas de filtro comum (ex.: data, região).
- **Amazon EMR**: processamento de big data em larga escala (Hadoop/Spark); excessivo para poucos arquivos pequenos.
- **Amazon Redshift**: data warehouse gerenciado para OLAP (ver seção Banco de Dados).
- **Amazon OpenSearch Service**: busca e análise gerenciada com dashboards; CloudWatch Logs não entrega diretamente — precisa de subscription filter ou Firehose no meio.
- **Amazon Quick** (renomeado de "QuickSight"): BI/visualização de dados; não serve para servir dados em tempo real via API.
- **AWS Data Exchange**: assinatura de datasets de terceiros; combinado com S3 + IAM/políticas de bucket para controle de acesso granular, sem necessidade de EC2 para armazenamento.
- **AWS Data Pipeline**: orquestração de ETL entre serviços AWS/EC2; para segurança e custo, combinar escalabilidade horizontal (múltiplas instâncias pequenas) com IAM roles de menor privilégio.

---

## 8. Machine Learning

- **Amazon Textract**: extrai texto e dados estruturados de documentos (PDF, imagem escaneada) — OCR, não confundir com Rekognition.
- **Amazon Comprehend**: NLP para análise de sentimento/entidades em texto genérico.
- **Amazon Comprehend Medical**: NLP pré-treinado para identificar entidades médicas e PHI, sem treinar modelo próprio.
- **Amazon Rekognition**: análise de imagem/vídeo (objetos, rostos, cenas); não faz OCR de documentos.
- **Amazon Transcribe**: converte áudio em texto, com identificação de múltiplos falantes e **redação automática de PII**.
- **Amazon Translate**: tradução automática de idiomas; acesso seguro via VPC Endpoint + IAM restritivo.
- **Amazon Kendra**: busca inteligente sobre documentos (ex.: em buckets S3), com controle via IAM Role de menor privilégio + políticas de bucket restritivas.
- **Amazon Lex**: constrói interfaces conversacionais (chatbots) usando a mesma tecnologia de NLU/reconhecimento de fala da Alexa — resposta padrão para "criar um chatbot de atendimento" via voz ou texto.
- **Amazon Polly**: converte texto em fala (text-to-speech) realista — usado tipicamente em conjunto com o Lex (para dar resposta em voz a um chatbot) ou para acessibilidade/narração automática de conteúdo. **Léxicos personalizados** definem a pronúncia de termos/siglas/nomes específicos sem precisar editar manualmente tags SSML em cada ocorrência do texto — resposta padrão para "pronúncia customizada de vocabulário específico em larga escala". Para processar textos longos de forma assíncrona (ex.: capítulos de um manual) e salvar o áudio gerado no S3, usar a API `StartSpeechSynthesisTask` (não confundir com `StartDocumentTextDetection`, do Textract, ou `StartTranscriptionJob`, do Transcribe — APIs de serviços de IA diferentes com nomes parecidos são pegadinha recorrente).
- **Amazon Fraud Detector**: detecção de fraude em tempo real com modelos próprios/pré-treinados; arquitetura serverless padrão é Lambda + S3 + Fraud Detector.
- **Amazon Forecast**: previsão de séries temporais usando ML totalmente gerenciado (demanda de estoque, previsão financeira, recursos), sem exigir conhecimento prévio de ML — resposta padrão para "prever valores futuros com base em dados históricos de série temporal" sem treinar um modelo customizado no SageMaker.
- **Amazon SageMaker**: plataforma completa para treinar/implantar modelos customizados; usá-la para algo já resolvido por um serviço pré-treinado (Comprehend Medical, Textract etc.) é esforço desnecessário.

Padrão recorrente: para processamento de mídia/texto sob demanda com picos irregulares (imagens, sentimento, áudio), a arquitetura serverless S3 (evento) → Lambda → serviço de IA gerenciado é sempre mais econômica que EC2 dedicado/EMR batch.

---

## 9. Governança, Monitoramento e Custos

- **Amazon CloudWatch**: monitoramento (métricas, logs, alarmes, dashboards, composite alarms). **Composite Alarms** combinam múltiplas condições (ex.: CPU E IOPS) para reduzir falsos positivos. Logs Subscription Filter encaminha logs em tempo real sem agentes. Métricas nativas geralmente bastam para planejamento de capacidade — agente customizado só se justifica quando as nativas são insuficientes. **Cross-Account Observability** centraliza métricas/logs de múltiplas contas-membro sem usuários IAM por conta.
- **AWS Health Dashboard**: fornece visibilidade personalizada sobre eventos que afetam a conta e os recursos AWS específicos do usuário (manutenções programadas, degradações de serviço) — diferente do Service Health Dashboard público (status geral da AWS para todos os clientes), o AWS Health Dashboard é personalizado por conta.
- **Amazon Managed Grafana + Amazon Managed Service for Prometheus**: observabilidade open-source gerenciada — Prometheus coleta/armazena métricas (especialmente úteis para cargas em contêineres/Kubernetes/EKS), Grafana visualiza essas métricas em dashboards. Combinação recomendada para monitorar cargas EKS/containerizadas sem operar a infraestrutura de observabilidade manualmente (alternativa gerenciada ao stack Prometheus+Grafana autogerenciado em EC2).
- **AWS X-Ray**: rastreamento distribuído; o daemon instalado localmente em cada instância EC2 é o componente nativo para coleta com mínimo impacto de performance.
- **AWS Well-Architected Tool**: avaliação estruturada de workloads contra as melhores práticas; combinado com AWS Config + Lambda permite avaliações automatizadas após mudanças significativas no ambiente.
- **AWS Well-Architected Framework — os 6 pilares**: base conceitual usada pela ferramenta acima para avaliar workloads.
  1. **Operational Excellence** (Excelência Operacional): operar e monitorar sistemas para entregar valor de negócio e melhorar processos/procedimentos continuamente (IaC, deploys pequenos e reversíveis, resposta a eventos).
  2. **Security** (Segurança): proteger informação, sistemas e ativos através de gestão de risco, princípio do menor privilégio e defesa em profundidade.
  3. **Reliability** (Confiabilidade): garantir que um workload funcione corretamente e de forma consistente, incluindo recuperação de falhas e escalonamento dinâmico de demanda.
  4. **Performance Efficiency** (Eficiência de Performance): usar recursos computacionais de forma eficiente para atender requisitos, mantendo essa eficiência conforme demanda e tecnologia evoluem.
  5. **Cost Optimization** (Otimização de Custos): evitar gastos desnecessários e entregar valor de negócio pelo menor custo possível.
  6. **Sustainability** (Sustentabilidade): pilar mais recente (adicionado em 2021); minimizar impactos ambientais de workloads em nuvem (eficiência energética, otimização de recursos).
  
  Os 4 domínios oficiais do SAA-C03 (seção "Domínios do exame SAA-C03") mapeiam diretamente para 4 destes pilares: **Security → Domain 1** (Design Secure Architectures), **Reliability → Domain 2** (Design Resilient Architectures), **Performance Efficiency → Domain 3** (Design High-Performing Architectures), **Cost Optimization → Domain 4** (Design Cost-Optimized Architectures). Já **Operational Excellence** e **Sustainability** permeiam todos os domínios da prova, mas não têm peso isolado no exame.
- **AWS CloudFormation**: Infrastructure as Code (IaC) serverless gerenciado, define e provisiona infraestrutura AWS via templates declarativos (YAML/JSON), permitindo infraestrutura imutável e repetível entre ambientes — resposta padrão para "provisionar/versionar infraestrutura de forma consistente e repetível". Diferente do Elastic Beanstalk (PaaS que orquestra automaticamente EC2+ASG+ELB para uma aplicação, sem controle granular de template) e do AWS Config (audita conformidade de recursos já existentes, não provisiona).
- **AWS Systems Manager** (visão completa — a Seção 4 já cita o Session Manager isoladamente): conjunto de ferramentas operacionais para gerenciar frotas de instâncias (EC2 e on-premises) em escala, incluindo Patch Manager (aplica patches de SO automaticamente), Automation (runbooks para tarefas operacionais repetíveis), Run Command (executa comandos remotamente sem SSH) e State Manager (mantém configuração desejada de instâncias). Resposta padrão para "gerenciar infraestrutura híbrida (on-premises + AWS) de forma centralizada e auditável, sem acesso direto às máquinas".
- **AWS Control Tower**: orquestra a criação de uma landing zone multi-conta com boas práticas de governança pré-configuradas (estrutura de OUs, SCPs, logging centralizado) sobre o AWS Organizations — resposta padrão para "configurar rapidamente um ambiente multi-conta seguro e em conformidade desde o início", em vez de configurar Organizations/SCPs manualmente do zero.
- **AWS Service Catalog**: permite que administradores criem catálogos de produtos de TI aprovados (tipicamente templates CloudFormation) que usuários finais lançam de forma self-service dentro de restrições de governança predefinidas — resposta padrão para "permitir que equipes provisionem recursos padronizados sem dar acesso total ao console/CloudFormation".
- **AWS Proton**: plataforma de entrega gerenciada que padroniza e automatiza o provisionamento de infraestrutura e CI/CD para aplicações em contêineres/serverless, através de templates curados centralmente por equipes de plataforma — resposta padrão para "dar a times de desenvolvimento um caminho self-service para implantar microsserviços/serverless seguindo padrões de infraestrutura definidos centralmente", mais opinativo/completo (inclui pipeline) que o Service Catalog (cataloga produtos genéricos, não é focado em contêineres/serverless).
- **AWS License Manager**: monitoramento de uso de licenças de software em todas as regiões, com alertas automáticos de conformidade.
- **AWS Service Quotas**: consulta e solicita aumento dos limites padrão (cotas) de conta/serviço (ex.: número máximo de instâncias EC2 sob demanda simultâneas) — resposta padrão sempre que o sintoma é um erro explícito de "cota/limite excedido" (ex.: "EC2 quota exceeded" ao tentar lançar instâncias). Não confundir com ajustar o máximo de um Auto Scaling Group (isso só define o teto *dentro* da cota da conta, não aumenta a cota da conta em si) nem com métricas do CloudWatch (não têm relação com o erro).
- **AWS Auto Scaling** (o serviço "guarda-chuva", diferente do "EC2 Auto Scaling" já citado na Seção 1): gerencia scaling de **múltiplos tipos de recurso simultaneamente** (EC2, ECS, DynamoDB, Aurora Replicas) através de um único painel de target tracking unificado — resposta padrão quando o requisito envolve escalar vários serviços diferentes de forma coordenada com uma única política, não apenas um Auto Scaling Group de EC2.
- **AWS Compute Optimizer**: usa machine learning para analisar métricas históricas de utilização (CloudWatch) e recomendar configurações ideais de tipo/tamanho para EC2, EBS, Lambda e Auto Scaling Groups — resposta padrão para "identificar recursos superdimensionados (over-provisioned)" e otimizar custo/performance sem análise manual; serviço gratuito, complementar ao Cost Explorer (que mostra gasto, não recomendação de rightsizing).
- **AWS Cost Explorer**: análise histórica detalhada de custos e uso, com filtragem granular — resposta padrão para investigar aumentos de custo ou gerar relatórios segmentados.
- **AWS Budgets**: alertas proativos quando o gasto se aproxima/ultrapassa um limite definido — combinado com Cost Explorer forma a dupla padrão de FinOps.
- **AWS Cost and Usage Report (CUR) + Athena + Amazon Quick**: análise avançada de custos quando Cost Explorer/Budgets não têm granularidade suficiente (mais configuração, usar só quando necessário).
- **Savings Plans para computação vs. específico de EC2**: quando há expectativa de crescimento em Lambda/Fargate além de EC2, o Compute Savings Plan maximiza a economia.
- **Pegadinhas clássicas de cobrança "invisível"** (Domínio 4): (1) **volumes EBS continuam sendo cobrados por gigabyte-mês mesmo com a instância EC2 parada** — parar a instância elimina o custo de computação, não o de armazenamento; (2) **Elastic IP tem cobrança por hora sempre que não está associado a uma instância em execução** (inclusive quando ainda associado a uma instância *parada*) — só é gratuito enquanto anexado a uma instância ativa; (3) **aumentar a memória alocada de uma função Lambda pode reduzir o custo total**, não aumentá-lo: memória e vCPU escalam juntas, então se dobrar a memória mais que dobra a velocidade de execução, o custo por invocação cai (o preço é função de memória × duração, não só de memória).

---

## 10. Estratégias de Disaster Recovery

Do menor para o maior custo/complexidade (e menor para o maior RTO/RPO):

1. **Backup & Restore**: backups regulares (ex.: AWS Backup, S3 CRR de snapshots) restaurados sob demanda na região de DR. Maior RTO/RPO, menor custo — a estratégia mais barata do framework de DR da AWS.
2. **Pilot Light**: infraestrutura mínima já pronta na região de DR (ex.: banco replicado continuamente, como Aurora Global Database), com o restante provisionado só na hora do failover. Bom equilíbrio de RTO baixo com custo controlado quando a região de DR não precisa processar carga em operação normal.
3. **Warm Standby**: versão reduzida mas funcional do ambiente de produção sempre ativa na região de DR — RTO menor que Pilot Light, custo maior.
4. **Multi-Site Active/Active**: ambiente completo rodando simultaneamente em múltiplas regiões, atendendo tráfego real em todas — menor RTO/RPO possível, maior custo; desnecessário quando o requisito é só failover (não balanceamento de carga multi-região).

**AWS Resilience Hub**: avalia a resiliência de uma aplicação contra metas de RTO/RPO definidas pelo usuário, identifica pontos de falha na arquitetura atual (com base no AWS Well-Architected Framework) e recomenda melhorias específicas (configurações, alarmes, testes, SOPs de recuperação) com RTO/RPO e custo estimados para cada opção — resposta padrão para "medir/validar objetivamente se uma arquitetura atende a metas de RTO/RPO já definidas", diferente de simplesmente escolher entre as quatro estratégias de DR acima.

Aurora Global Database, DynamoDB Global Tables e S3 CRR são os blocos de construção mais comuns para essas estratégias.

---

## 11. Tabela de decisão rápida (cheat sheet)

| Cenário / requisito | Resposta correta | Distratores clássicos |
|---|---|---|
| Tráfego não pode passar pela internet (S3/DynamoDB) | VPC Gateway Endpoint | NAT Gateway, Internet Gateway, VPN |
| Tráfego privado para outros serviços gerenciados (Comprehend, Translate, Step Functions...) | VPC Interface Endpoint / PrivateLink | VPC Peering, NAT Gateway |
| Alta disponibilidade / failover de banco relacional | RDS/Aurora Multi-AZ | Read Replica, backups automáticos |
| Descarregar tráfego de leitura de um banco | Read Replica | Multi-AZ |
| Timeout de conexão com CPU/memória baixos | RDS Proxy | Aumentar instância, Read Replica |
| Rotação automática de credenciais de banco | AWS Secrets Manager | Parameter Store, S3, EFS |
| Imutabilidade regulatória absoluta no S3 | S3 Object Lock — Compliance Mode | Governance Mode, Versioning+MFA Delete, ACL |
| Retenção sem prazo definido / decisão futura | S3 Object Lock — Legal Hold | Retention period fixo |
| Ataques de camada de aplicação (SQLi, XSS) | AWS WAF | Shield, Security Groups, NACLs |
| DDoS volumétrico em grande escala | AWS Shield Advanced | Shield Standard, GuardDuty |
| Compartilhamento de arquivos Windows com AD/SMB | Amazon FSx for Windows File Server | EFS, S3, Storage Gateway |
| Compartilhamento POSIX/NFS entre instâncias Linux | Amazon EFS | EBS, S3 |
| HPC com protocolo Lustre | Amazon FSx for Lustre | EFS, EBS |
| Cache de leitura sem alterar código da aplicação | DynamoDB DAX (se DynamoDB) | ElastiCache (exige integração manual) |
| Carga stateless tolerante a interrupção | EC2 Spot / Spot Fleet | On-Demand, Reserved |
| Carga base previsível + picos variáveis | Reserved/Savings Plan (base) + Spot (picos) | On-Demand para tudo, Spot para tudo |
| UDP / IP estático / baixa latência multi-região | AWS Global Accelerator + NLB | CloudFront, ALB, Route 53 sozinho |
| CDN para conteúdo HTTP(S) cacheável | Amazon CloudFront | Global Accelerator |
| Ordem garantida e sem duplicação de mensagens | SQS FIFO | SQS Standard, SNS |
| Confirmação imediata + processamento assíncrono pesado | SQS como buffer + worker consumidor | Lambda síncrona, Step Functions direto |
| Grandes volumes de dados, rede insuficiente para o prazo | AWS Snowball / Snowball Edge | DataSync, Direct Connect, Transfer Acceleration |
| Transferência recorrente e automatizada on-premises ↔ AWS | AWS DataSync | Snowball (é para transferência pontual) |
| Capturar mudanças (CDC) de um banco relacional | AWS DMS com CDC | EventBridge direto, trigger simples |
| Conectar dezenas/centenas de VPCs de forma centralizada | AWS Transit Gateway | VPC Peering manual, múltiplos VGW |
| Inspecionar todo o tráfego com appliance de terceiros | Gateway Load Balancer | NLB, ALB, Transit Gateway |
| Health check de conteúdo de aplicação (erro 5xx, path específico) | Application Load Balancer | Network Load Balancer |
| Restringir SCP/permissões em todas as contas de uma organização | AWS Organizations SCP | IAM policy por conta, Security Groups |
| Investigar rapidamente aumento de custo | AWS Cost Explorer | AWS Budgets, CUR+Athena |
| Alertar quando o gasto se aproxima do limite | AWS Budgets | Cost Explorer |
| Eliminar chaves SSH compartilhadas | AWS Systems Manager Session Manager | Bastion Host, STS |
| Dimensionamento para carga recorrente e conhecida (fixa) | Scheduled Scaling | Dynamic Scaling, Predictive Scaling |
| Dimensionamento para carga com componente previsível mas variável | Predictive Scaling | Scheduled Scaling (não se ajusta à variação) |
| Erro "cota/limite excedido" ao lançar recursos (ex.: EC2) | AWS Service Quotas (solicitar aumento) | Ajustar máximo do ASG, métricas do CloudWatch |
| Criptografar uma instância RDS já existente e não criptografada | Snapshot → copiar como criptografado → restaurar | Habilitar criptografia via console, criptografar bucket de backup |
| Conectar app ao RDS/Aurora sem gerenciar senha na aplicação | IAM Database Authentication (token de 15 min) | Secrets Manager (rotaciona a senha, mas ainda usa usuário/senha) |
| Requisição de longa duração cortada durante scale-in do ALB | Aumentar Deregistration Delay (target group) | Sticky sessions, cooldown do Auto Scaling |
| Site-to-Site VPN não atinge o throughput necessário (>1,25 Gbps) | Transit Gateway + ECMP com múltiplos túneis VPN | Mais túneis na mesma conexão, VGW com ECMP |
| Resiliência máxima de conexão Direct Connect | Conexões em múltiplos DX locations (dispositivos separados) | Múltiplas VIFs numa única conexão, parceiro "mais confiável" |
| Priorizar processamento de um tipo de mensagem sobre outro no SQS | Duas filas Standard + polling priorizado na aplicação | SQS FIFO com prioridade, visibility timeout diferenciado |
| Duas policies do IAM conflitantes (uma allow, uma deny) para a mesma ação | Deny explícito sempre vence | Allow "mais específico" vence |
| Throughput de I/O alto e fixo independente do tamanho do sistema de arquivos (EFS) | EFS Provisioned Throughput | EFS Bursting Throughput (escala só com o tamanho armazenado) |
| Autenticar diretamente no banco Amazon DocumentDB | Usuário/senha tradicionais | IAM (só serve para ações de gerenciamento no nível da AWS) |

---

## 12. Padrões recorrentes consolidados (top pitfalls do exame)

1. **"Menor esforço operacional" quase sempre = serverless/gerenciado**: S3 + Lambda + SQS/EventBridge/API Gateway vence EC2/EBS/EFS com Auto Scaling manual; serviços gerenciados (RDS Proxy, Secrets Manager, AWS Backup, Fargate) vencem soluções customizadas equivalentes.
2. **VPC Gateway Endpoint é a resposta-símbolo de "tráfego não pode sair para a internet"** ao acessar S3/DynamoDB — NAT Gateway é o distrator mais repetido nesse tipo de questão, pois "parece" resolver mas ainda envolve rota pública.
3. **RDS/Aurora Multi-AZ ≠ Read Replica ≠ RDS Proxy ≠ backups/PITR**: quatro mecanismos com propósitos totalmente distintos (disponibilidade síncrona; performance de leitura assíncrona; pool de conexões; restauração pontual) — a confusão entre eles é a pegadinha mais recorrente do exame inteiro.
4. **IAM Role > qualquer atalho de credencial**: em toda situação de "serviço A precisa acessar serviço B com segurança", a resposta é uma role específica (instance role, `taskRoleArn`, execution role, resource-based policy) — nunca usuário IAM, credenciais no código, ou permissões amplas (`*`).
5. **AWS Secrets Manager > Parameter Store** sempre que houver exigência de rotação **automática** de credenciais — Parameter Store só rotaciona com automação customizada (Lambda).
6. **S3 Object Lock (Compliance) é a única resposta para imutabilidade regulatória** — versionamento, ACL ou lifecycle isoladamente nunca bastam.
7. **WAF (camada de aplicação) ≠ Shield (DDoS de rede)**: nunca um substitui o outro; combinam-se em defesa por camadas junto com CloudFront/Route 53.
8. **RDS emite eventos de gerenciamento, não de dados**: Event Notifications cobrem failover, backup, mudança de parâmetro etc. — mas qualquer arquitetura que precise reagir a mudanças em uma **tabela/linha** ainda precisa de um intermediário (trigger+polling, ou DMS/CDC), nunca uma integração direta dado→EventBridge/SNS/Lambda.
9. **SQS como buffer universal**: aparece repetidamente resolvendo perda de dados, picos de tráfego, necessidade de confirmação imediata com processamento assíncrono, e comunicação resiliente entre serviços desacoplados.
10. **Reserved/Savings Plan (base) + Spot (picos)** é o mix de custo dominante para cargas com componente fixo previsível + variável tolerante a interrupção.
11. **Scheduled → Dynamic → Predictive scaling**: escolha depende do formato do padrão de carga — fixo e 100% conhecido pede scheduled; reativo a métricas em tempo real pede dynamic; previsível **com variação** (não perfeitamente fixo) é o caso de uso real de predictive, não "sempre a opção mais complexa e desnecessária".
12. **Multi-AZ dentro da região (não multi-região) já basta** para a maioria dos requisitos de alta disponibilidade contra falha de AZ — multi-região é reservado para DR geográfico explícito, sendo sempre mais caro/complexo que o necessário quando não exigido.
13. **FSx for Windows File Server é sempre a resposta para SMB + Active Directory** — EFS (NFS/Linux) e S3 (objetos) nunca atendem esse requisito, por mais parecido que o cenário pareça.
14. **Certificados importados no ACM (de CA externa) nunca têm renovação automática** — só certificados emitidos pelo próprio ACM têm esse benefício.
15. **Signed/Presigned URLs para acesso controlado e temporário**: padrão recorrente tanto para upload direto do usuário ao S3 (contornando o servidor de aplicação) quanto para download controlado de conteúdo sensível via CloudFront.
16. **Global Accelerator (rede/IP estático/UDP) ≠ CloudFront (cache de conteúdo HTTP)**: nunca confundir o propósito dos dois ao otimizar performance multi-região.
17. **Deny explícito sempre vence allow explícito** em avaliação de políticas do IAM — em cenários com múltiplas policies (identity-based, resource-based, SCP), basta um único `Deny` em qualquer uma delas para anular qualquer `Allow` concorrente, não importa quão específico ou "mais recente" pareça o allow.
18. **APIs de serviços de IA com nomes parecidos são pegadinha proposital**: `StartSpeechSynthesisTask` (Polly) vs `StartDocumentTextDetection` (Textract) vs `StartTranscriptionJob` (Transcribe) — cada verbo "Start...Task/Job" pertence a um serviço diferente e faz o oposto do que a pergunta às vezes sugere.
19. **"Sem servidor / sem gerenciar infraestrutura / sem escrever código" aponta para a ferramenta gerenciada mais específica, não a mais genérica**: ex. mascarar/limpar dados de um RDS → Glue DataBrew (visual, sem código) vence Athena com regex (exige SQL) ou Macie (só cobre S3, não RDS diretamente).

---

## 13. Mapa de Domínios do Exame

Cada domínio oficial tem um peso diferente na nota final (30/26/24/20%). Esta seção cruza os tópicos das seções 1-9 com o domínio que eles mais provavelmente testam, para priorizar a revisão pelo que realmente pesa na prova. Muitos tópicos aparecem em mais de um domínio — o "domínio principal" indicado é o ângulo mais comum cobrado na prova.

### Domínio 1 — Design Secure Architectures (30%)

| Tópico | Onde revisar |
|---|---|
| IAM (roles, políticas, condições, menor privilégio) | Seção 5 |
| SCPs, AWS Organizations, Control Tower | Seções 5, 9 |
| AWS Service Catalog (self-service governado) | Seção 9 |
| KMS, CloudHSM, ACM, criptografia em repouso/trânsito | Seção 5 |
| Secrets Manager vs Parameter Store | Seção 5 |
| WAF, Shield, Firewall Manager | Seção 5 |
| CloudTrail, Config, GuardDuty, Detective, Macie, Inspector, Security Hub, Audit Manager | Seção 5 |
| Cognito, IAM Identity Center, federação SAML, Directory Service (Managed AD/AD Connector/Simple AD) | Seção 5 |
| Lake Formation (segurança de dados em escala) | Seção 5 |
| S3 Object Lock, Block Public Access, OAC/OAI | Seção 2 |
| Security Groups vs NACLs | Seção 4 |
| Bastion Host vs Session Manager vs AWS Systems Manager (Patch Manager, Automation, Run Command) | Seções 4, 9 |
| VPC Endpoints (Gateway vs Interface/PrivateLink) | Seção 4 |
| AWS Network Firewall (filtragem stateful de VPC) | Seção 5 |
| AWS RAM (compartilhamento de recursos entre contas) | Seção 5 |
| Compartilhamento seguro de AMI/snapshot entre contas | Seção 5 |
| IAM Database Authentication (RDS/Aurora) vs usuário/senha (DocumentDB) | Seção 3 |
| Lógica de avaliação de políticas do IAM (deny explícito > allow explícito) | Seção 5 |
| Security Group referenciando outro Security Group (regras dinâmicas entre camadas) | Seção 5 |
| AWS Glue DataBrew (mascaramento/limpeza de dados sensíveis sem código) | Seção 7 |
| Resource-based policy exige elemento `Principal` (S3, SQS, KMS, Lambda) | Seção 5 |
| Restringir bucket S3 a um VPC Endpoint específico (`aws:SourceVpce`) | Seção 4 |

### Domínio 2 — Design Resilient Architectures (26%)

| Tópico | Onde revisar |
|---|---|
| RDS/Aurora Multi-AZ, Read Replica, Global Database | Seção 3 |
| DynamoDB Global Tables, PITR, Streams | Seção 3 |
| ElastiCache Redis Multi-AZ vs Memcached | Seção 3 |
| Estratégias de DR (Backup & Restore → Pilot Light → Warm Standby → Multi-Site) | Seção 10 |
| S3 CRR, EFS Replication, Aurora Global Database (blocos de DR) | Seções 2, 3, 10 |
| SQS (Standard/FIFO, DLQ, visibility timeout) | Seção 6 |
| SNS fan-out, filtragem, fallback | Seção 6 |
| ECS/EKS multi-AZ, ECS Anywhere, EKS Anywhere/EKS Distro | Seção 1 |
| VMware Cloud on AWS (migração de VMware sem re-arquitetar) | Seção 1 |
| NAT Gateway por AZ, Transit Gateway, Direct Connect + VPN backup | Seção 4 |
| Auto Scaling (scheduled/dynamic/predictive) para resiliência de capacidade | Seção 1 |
| Route 53 health checks e failover routing | Seção 4 |
| AWS Backup, snapshots, versionamento | Seção 2 |
| DMS com CDC (migração com mínima interrupção) | Seção 7 |
| AWS CloudFormation (IaC — infraestrutura imutável e repetível) | Seção 9 |
| Direct Connect — resiliência multi-location, ECMP com VPN via Transit Gateway | Seção 4 |
| Auto Scaling — política de encerramento padrão (balanceamento entre AZs) | Seção 1 |
| ALB Deregistration Delay (finalizar requisições em andamento no scale-in) | Seção 4 |
| Blue/green via Route 53 weighted routing + ambiente CloudFormation separado | Seção 4 |
| AWS Service Quotas (cota excedida bloqueando capacidade/disponibilidade) | Seção 9 |
| Ordem de avaliação de rotas no Transit Gateway (Direct Connect > VPN) | Seção 4 |
| AWS Migration Hub (visibilidade centralizada de migrações em andamento) | Seção 7 |

### Domínio 3 — Design High-Performing Architectures (24%)

| Tópico | Onde revisar |
|---|---|
| EC2 (tipos, placement groups, EBS-optimized) | Seção 1 |
| EBS gp3/io2/io2 Block Express, Multi-Attach | Seção 2 |
| EFS Provisioned Throughput, FSx for Lustre | Seção 2 |
| DynamoDB DAX, capacidade sob demanda | Seção 3 |
| Escolha de tipo de banco (relacional, grafo Neptune, wide-column Keyspaces) | Seção 3 |
| ElastiCache como cache de aplicação | Seção 3 |
| CloudFront (cache, multi-origem), Global Accelerator | Seção 4 |
| ALB vs NLB vs GWLB (escolha por camada/protocolo) | Seção 4 |
| Kinesis (Data Streams, Firehose, Analytics, Video Streams) | Seção 6 |
| Amazon Elastic Transcoder (transcodificação de mídia gerenciada) | Seção 6 |
| AppFlow (ingestão gerenciada de dados SaaS para S3/Redshift) | Seção 6 |
| Lambda (concorrência, memória, timeout, `/tmp`) | Seção 1 |
| Glue, Athena, EMR, Redshift (performance de analytics) | Seção 7 |
| SageMaker vs serviços de IA pré-treinados (custo-performance) | Seção 8 |
| Amazon Lex, Amazon Polly (chatbot conversacional e text-to-speech) | Seção 8 |
| X-Ray, CloudWatch (métricas para tuning) | Seção 9 |
| EC2 Instance Store vs EBS (IOPS máximas sem custo extra vs persistência) | Seção 2 |
| EFS Throughput modes (Bursting vs Provisioned vs Elastic) | Seção 2 |
| Amazon Managed Service for Apache Flink (streaming SQL antes de persistir) | Seção 6 |
| Estratégias de cache: write-through vs lazy loading (ElastiCache) | Seção 3 |
| Amazon Timestream (banco de séries temporais) | Seção 3 |
| EBS Fast Snapshot Restore — FSR (performance imediata de volume restaurado) | Seção 2 |
| Amazon Forecast (previsão de séries temporais via ML gerenciado) | Seção 8 |

### Domínio 4 — Design Cost-Optimized Architectures (20%)

| Tópico | Onde revisar |
|---|---|
| Modelos de compra EC2 (On-Demand, Reserved, Spot, Savings Plans) | Seção 1 |
| Hosts Dedicados vs Instâncias Dedicadas (custo de licenciamento) | Seção 1 |
| S3 Lifecycle Policies, classes de armazenamento, Intelligent-Tiering | Seção 2 |
| Parar instância RDS, Storage Autoscaling | Seção 3 |
| DynamoDB Standard-IA, capacidade provisionada vs sob demanda | Seção 3 |
| Snowball vs DataSync vs AWS Transfer Family (custo/formato de transferência) | Seção 2 |
| Cost Explorer, Budgets, CUR + Athena + Amazon Quick | Seção 9 |
| Compute Savings Plan vs EC2 Instance Savings Plan | Seções 1, 9 |
| Transit Gateway compartilhado vs múltiplas conexões dedicadas | Seção 4 |
| Athena/Glue com formatos colunares (reduz custo por consulta) | Seção 7 |
| AWS Serverless Application Repository (reuso de padrões serverless) | Seção 1 |
| Arquitetura serverless (S3→Lambda→IA) vs EC2/EMR dedicado | Seção 8 |
| Amazon Data Lifecycle Manager — DLM (ciclo de vida automatizado de snapshots EBS) | Seção 2 |
| Pegadinhas de cobrança: EBS parado, Elastic IP ocioso, memória Lambda vs custo | Seção 9 |
| ModifyVolume do EBS (só aumenta, nunca reduz) + CloudWatch para rightsizing io2→gp3 | Seção 2 |
| ECS Capacity Providers (mix gerenciado de On-Demand/Spot/Fargate no mesmo serviço) | Seção 1 |
| RDS Reserved Instances (compromisso de 1-3 anos, análogo ao EC2 RI) | Seção 3 |

### Observação sobre o modelo de pontuação

O SAA-C03 usa pontuação **compensatória**: não é preciso atingir a nota mínima em cada domínio separadamente, só na prova como um todo. Ainda assim, como Segurança (30%) e Resiliência (26%) somam 56% da nota, dominar as seções 3, 4, 5 e 10 deste guia tem o maior retorno por hora de estudo.

---

## 14. Cheat Sheet Numérico (limites e números que caem na prova)

Números exatos verificados na documentação oficial da AWS (docs.aws.amazon.com) em agosto de 2026. **Vários limites clássicos de material de estudo mudaram recentemente** (2025) — onde isso ocorre, o valor atual e o valor "clássico" antigo estão ambos indicados, pois bancas/cursos desatualizados ainda podem cobrar o número antigo.

### SQS

| Métrica | Valor | Observação |
|---|---|---|
| Tamanho máximo de mensagem | **1.024 KiB (1 MiB)** | ⚠️ Aumentado de 256 KB para 1 MiB em ago/2025. Muito material de estudo (e vários bancos de questões) ainda usa 256 KB — hoje tecnicamente desatualizado. |
| Retenção de mensagem (padrão) | 4 dias | |
| Retenção de mensagem (máxima) | 14 dias | |
| Visibility timeout (padrão) | 30 segundos | |
| Visibility timeout (máximo) | 12 horas | Range permitido: 0s a 12h |
| Long polling — wait time máximo | 20 segundos | `ReceiveMessageWaitTimeSeconds` |
| Long polling — padrão | 0s (short polling) | Precisa ser configurado explicitamente para virar long polling |

### Lambda

| Métrica | Valor | Observação |
|---|---|---|
| Timeout máximo de execução | **15 minutos (900s)** | Número clássico, ainda vigente — o mais citado em provas |
| Memória | 128 MB – 10.240 MB | Incrementos de 1 MB; vCPU escala junto com a memória |
| Tamanho de `/tmp` (ephemeral storage) | 512 MB – 10.240 MB | Configurável; 512 MB é o padrão/mínimo |
| Pacote de deploy — .zip direto (console/CLI/API) | 50 MB | |
| Pacote de deploy — descompactado (código + layers) | 250 MB | Vale mesmo fazendo upload via S3: o S3 só contorna o limite de 50 MB do .zip em si, não o de 250 MB descompactado |
| Imagem de container | até 10 GB | |
| Concorrência padrão por conta/região | 1.000 execuções concorrentes | Cota ajustável via Service Quotas |

### S3

| Métrica | Valor | Observação |
|---|---|---|
| Tamanho máximo de objeto | **50 TB** | ⚠️ Aumentado de 5 TB em dez/2025 — mudança muito recente. 5 TB ainda é o valor "clássico" citado na maioria do material de estudo. |
| PUT single (sem multipart), via API/SDK | 5 GB | |
| PUT single via console | até 160 GB | |
| Ponto recomendado para começar a usar multipart | a partir de ~100 MB | Recomendação da AWS, não um limite rígido |
| Tamanho mínimo de parte em multipart | 5 MiB | Exceto a última parte, que não tem mínimo |
| Número máximo de partes / tamanho máx. por parte | 10.000 partes / 5 GiB cada | |
| Presigned URL — SigV4 com usuário IAM (credenciais de longo prazo) | até **7 dias** (604.800s) | Também é o teto do `aws s3 presign` via CLI |
| Presigned URL — credenciais temporárias (IAM Role/STS) | limitada pela duração da sessão STS | A URL nunca excede a validade do token temporário usado para assiná-la (tipicamente até 12h, conforme `MaxSessionDuration` da role) — **nunca chega aos 7 dias** nesse caso |
| Presigned URL gerada pelo Console S3 | até 12 horas | |

### DynamoDB

| Métrica | Valor | Observação |
|---|---|---|
| Tamanho máximo de item | 400 KB | O nome do atributo entra no cálculo do tamanho |
| Janela do PITR | até **35 dias** (padrão) | Desde jan/2025 é configurável de 1 a 35 dias via `RecoveryPeriodInDays` — antes era fixo em 35 |
| Capacidade sob demanda — comportamento de escala | escala instantaneamente; cria headroom de até 2× o pico de tráfego anterior | Não é um "burst" de 5 minutos — esse conceito (capacidade não usada acumulada) é do modo **provisioned**, não do on-demand; cuidado para não confundir os dois |
| LSI — limite de tamanho | 10 GB por *item collection* (mesma partition key) | Soma da tabela base + todas as projeções dos LSIs daquela partição; GSI **não** tem esse limite |

### RDS / Aurora

| Métrica | Valor | Observação |
|---|---|---|
| Retenção de backup automático — mínimo | 1 dia | Default via API/CLI |
| Retenção de backup automático — máximo | 35 dias | Default 7 dias via Console |
| Storage máximo — RDS MySQL/PostgreSQL/MariaDB | até 64 TiB | |
| Storage máximo — RDS Oracle/SQL Server | até 256 TiB | ⚠️ Com múltiplos volumes de armazenamento adicionais — recurso de dez/2025, muito recente |
| Storage máximo — Aurora | 128 TiB (clássico) / até 256 TiB em engines recentes | Varia por versão do engine (desde jul/2025 para Aurora PostgreSQL 15.13+/16.9+/17.5+ e Aurora MySQL 3.10+); 128 TiB continua sendo o valor mais citado em material de estudo |
| Réplicas de leitura — RDS (MySQL/MariaDB/PostgreSQL/SQL Server) | até 15 | RDS Oracle: até 5 |
| Réplicas de leitura — Aurora | até 15 Aurora Replicas por cluster | RDS "padrão" e Aurora convergiram para o mesmo número — a distinção real hoje não é a quantidade, e sim replicação **síncrona via storage compartilhado** (Aurora) vs. **assíncrona** (RDS) |

### EBS

| Métrica | Valor | Observação |
|---|---|---|
| gp3 — IOPS baseline (incluído, sem custo extra) | 3.000 IOPS | |
| gp3 — throughput baseline (incluído) | 125 MiB/s | |
| gp3 — IOPS máximo provisionável | **80.000 IOPS** | ⚠️ Aumentado de 16.000 IOPS em set/2025 |
| gp3 — throughput máximo provisionável | **2.000 MiB/s** | ⚠️ Aumentado de 1.000 MiB/s em set/2025 |
| gp3 — tamanho máximo de volume | **64 TiB** | ⚠️ Aumentado de 16 TiB em set/2025 |
| io2 — IOPS máximo por volume | 64.000 IOPS | Não mudou |
| io2 Block Express — IOPS máximo | 256.000 IOPS | |
| io2 Block Express — throughput máximo | 4.000 MB/s | |
| io2 / io2 Block Express — tamanho máximo de volume | 64 TiB | |

⚠️ **Pegadinha clássica desatualizada**: "gp3 tem no máximo 16.000 IOPS, io2 sempre tem mais" **não é mais categoricamente verdade** — com os novos limites, gp3 pode chegar a 80.000 IOPS provisionados, superando o io2 padrão (64.000). A distinção real hoje é **durabilidade** (io2 oferece 99,999% vs. 99,8–99,9% do gp3) e **IOPS sustentado por GB provisionado**, não mais "quem tem o teto mais alto".

### EC2 Spot

| Métrica | Valor | Observação |
|---|---|---|
| Aviso de interrupção (interruption notice) | 2 minutos | Não se aplica ao modo hibernação, que não garante esse aviso prévio |

### CloudWatch

| Métrica | Valor | Observação |
|---|---|---|
| Granularidade padrão (standard resolution) | 60 segundos (1 min) | |
| Granularidade de alta resolução (high resolution) | 1 segundo (armazenamento) | Leitura possível em períodos de 1s/5s/10s/30s ou múltiplos de 60s |
| Período mínimo de avaliação de alarme | 10 segundos | Só para alarmes de alta resolução (10s/20s/30s); alarmes padrão exigem múltiplos de 60s |

### Route 53 Health Checks

| Métrica | Valor | Observação |
|---|---|---|
| Intervalo padrão entre checagens | 30 segundos | |
| Intervalo "fast" | 10 segundos | Custo adicional; não pode ser alterado após a criação do health check |

### ACM

| Métrica | Valor | Observação |
|---|---|---|
| Início da tentativa de renovação automática | **60 dias** antes do vencimento | Vale para certificados emitidos pelo próprio ACM (DNS-validated ou HTTP-validated) |
| Certificados de validade curta (198 dias) | renovação a partir de 45 dias antes | Variação por tipo/formato de certificado — 60 dias continua sendo o número "padrão" mais citado |

### KMS

| Métrica | Valor | Observação |
|---|---|---|
| Rotação automática de CMK (customer managed key) | a cada **365 dias (1 ano)** | Customizável via `RotationPeriodInDays`; só suportado em chaves simétricas de criptografia (não em assimétricas, HMAC, material importado ou custom key store) |

### VPC

| Métrica | Valor | Observação |
|---|---|---|
| Internet Gateways por VPC | máximo **1** | Não é possível anexar mais de um IGW por vez |
| CIDR — menor bloco permitido | /28 (16 endereços) | |
| CIDR — maior bloco permitido | /16 (65.536 endereços) | |

### Site-to-Site VPN / Direct Connect

| Métrica | Valor | Observação |
|---|---|---|
| Túneis por conexão Site-to-Site VPN | exatamente **2** | Fixo — não é possível adicionar mais túneis a uma conexão existente |
| Throughput máximo por túnel VPN | ~**1,25 Gbps** | Para mais throughput, usar ECMP com múltiplos túneis via Transit Gateway |
| ECMP para Site-to-Site VPN | só via **Transit Gateway** | Não suportado em Virtual Private Gateway |

### Elastic Load Balancing (ALB/NLB)

| Métrica | Valor | Observação |
|---|---|---|
| Deregistration delay (connection draining) — padrão | 300 segundos (5 min) | |
| Deregistration delay — máximo configurável | 3.600 segundos (1h) | |

### RDS/Aurora — IAM Database Authentication

| Métrica | Valor | Observação |
|---|---|---|
| Validade do token de autenticação IAM | 15 minutos | Token gerado sob demanda para autenticar sem senha (MySQL/PostgreSQL); não suportado em todos os serviços (ex.: DocumentDB não suporta) |

### Snowball / Snowball Edge

| Métrica | Valor | Observação |
|---|---|---|
| Snowball Edge Storage Optimized | 210 TB utilizáveis | |
| Snowball Edge Compute Optimized | até 104 vCPUs, 416 GB RAM, 28 TB NVMe SSD dedicado | |
| Snowcone | 8 TB (HDD) ou 14 TB (versão SSD) | |

⚠️ **Atenção — relevante para quem estuda em 2026**: a AWS está descontinuando toda a linha Snow Family. Fechada para novos clientes desde 07/nov/2025, com fim de suporte em todas as regiões comerciais previsto para 31/dez/2026. Isso ainda não está refletido na maior parte do material de curso do SAA-C03, mas é uma mudança de calendário real e recente.

### WAF — Rate-based Rule

| Métrica | Valor | Observação |
|---|---|---|
| Mínimo de requisições configurável | **10** | ⚠️ Reduzido do valor clássico de 100 |
| Máximo de requisições configurável | 2.000.000.000 | |
| Janela de avaliação — padrão | 5 minutos (300s) | Configurável entre 1, 2, 5 ou 10 minutos |

---

*A AWS atualiza esses limites com frequência — vários dos números acima mudaram só em 2025 (SQS, S3, EBS gp3, RDS/Aurora storage, DynamoDB PITR, WAF). Para a prova, é mais seguro confiar no **padrão relativo** entre serviços (ex.: "io2 Block Express tem mais IOPS que io2, que por sua vez costuma superar gp3 no baseline") do que decorar o valor exato — exceto para os números clássicos que a própria AWS usa de forma consistente em material oficial e que raramente mudam, como os 15 minutos de timeout do Lambda, os 35 dias (padrão) de PITR do DynamoDB/RDS, e os 2 minutos de aviso de interrupção do EC2 Spot.*

---

## 15. Autoteste — Flashcards de Revisão Rápida

Cada card abaixo é um callout colapsável: clique para expandir e revelar a resposta só depois de tentar responder mentalmente — o objetivo é forçar recall ativo, não releitura passiva. Bom para uma rodada de revisão espaçada (ex.: 10-15 cards por dia) nos dias antes da prova, cobrindo os padrões da Seção 12 e a tabela da Seção 11.

### Computação

> [!question]- Uma carga de trabalho tem componente de custo base previsível (roda o tempo todo) e picos de processamento em lote tolerantes a interrupção. Qual combinação de modelos de compra EC2 minimiza o custo recorrente?
> Reserved Instances/Savings Plans para a carga base previsível + Spot Instances para os picos tolerantes a interrupção — é o mix de menor custo mais cobrado no exame. Nunca usar Spot para produção crítica/stateful.

> [!question]- Uma equipe precisa rodar software com licenciamento BYOL que exige visibilidade total de sockets e núcleos físicos do servidor. Hosts Dedicados ou Instâncias Dedicadas?
> Hosts Dedicados — dão controle granular sobre o hardware físico subjacente, necessário para esse tipo de licenciamento. Instâncias Dedicadas apenas isolam fisicamente a instância, sem esse nível de visibilidade.

> [!question]- Uma carga tem um padrão de demanda previsível ao longo do tempo, mas com variação mês a mês (não é fixa). Scheduled Scaling é a melhor resposta?
> Não necessariamente — Scheduled Scaling serve para padrões 100% fixos e conhecidos. Quando há um componente previsível **com variação**, Predictive Scaling (que usa ML para prever a demanda) é a resposta mais adequada.

> [!question]- Uma fila de jobs de processamento em lote tem execuções que passam de 15 minutos e volumes variáveis de vCPU/memória. Por que AWS Batch é melhor que Lambda ou EMR aqui?
> Lambda tem limite de 15 minutos de execução, o que descarta jobs mais longos. EMR é voltado a processamento distribuído de big data (Hadoop/Spark), não a filas de jobs em lote independentes. AWS Batch provisiona automaticamente a capacidade ideal (EC2 On-Demand/Spot ou Fargate) conforme os requisitos dos jobs, sem gerenciamento manual de cluster.

> [!question]- Um Auto Scaling Group precisa reduzir o número de instâncias (scale-in) e as AZs têm quantidades desiguais de instâncias. Qual é o primeiro critério que a política de encerramento padrão usa para escolher qual instância terminar?
> Balancear as AZs primeiro: o ASG identifica a AZ com **mais instâncias** e escolhe a instância a terminar dentro dela. Só em caso de empate entre AZs é que os critérios seguintes entram em jogo (launch template mais antigo, depois proximidade da próxima hora de faturamento, depois aleatório). "Terminar a mais antiga" ou "aleatório" nunca é o primeiro critério.

### Armazenamento

> [!question]- Um bucket S3 recebe dados cujo padrão de acesso é completamente imprevisível — às vezes acessados o tempo todo, às vezes ficam meses sem acesso. Qual classe de armazenamento resolve isso automaticamente?
> S3 Intelligent-Tiering — move os objetos automaticamente entre camadas (incluindo arquivamento) conforme o padrão de acesso observado, sem precisar de uma lifecycle policy manual. Se o padrão fosse previsível ao longo do tempo, uma lifecycle policy direta seria mais barata.

> [!question]- Um requisito regulatório exige que objetos no S3 sejam imutáveis mesmo contra tentativas de exclusão pela conta raiz durante o período de retenção. Governance Mode do Object Lock atende isso?
> Não. Governance Mode pode ser sobreposto por um usuário com permissão especial. Só o Compliance Mode do S3 Object Lock garante imutabilidade absoluta, nem a conta raiz consegue burlar durante a retenção. Ambos exigem versionamento habilitado.

> [!question]- Uma aplicação global precisa de um único endpoint S3 que roteie automaticamente cada requisição para o bucket replicado mais próximo, com failover automático entre regiões em caso de indisponibilidade. Qual recurso?
> S3 Multi-Region Access Points (MRAP) — endpoint global único, roteamento por latência via AWS Global Accelerator, geralmente combinado com Cross-Region Replication bidirecional para manter os buckets subjacentes sincronizados.

> [!question]- A equipe de compliance exige que os backups gerenciados pelo AWS Backup não possam ser excluídos ou alterados por ninguém, nem mesmo administradores, durante o período de retenção. Qual recurso resolve, e qual o equivalente dele no S3?
> AWS Backup Vault Lock em modo compliance — aplica proteção WORM ao cofre de backup. É o equivalente funcional do S3 Object Lock Compliance Mode, só que aplicado ao AWS Backup.

> [!question]- Um cluster de instâncias EC2 em múltiplas AZs precisa de um sistema de arquivos com taxa de transferência alta e **constante**, independente de quantos dados estão armazenados no momento. O modo padrão (Bursting Throughput) do EFS atende isso?
> Não necessariamente — no modo Bursting, o throughput escala junto com o tamanho do sistema de arquivos, então um sistema de arquivos pequeno tem throughput baixo mesmo com alta demanda momentânea. Para throughput fixo e imediato independente do volume de dados armazenados, a resposta é o modo **EFS Provisioned Throughput**.

> [!question]- Uma aplicação em uma instância EC2 otimizada para armazenamento precisa de dezenas de milhares de IOPS aleatórias de baixíssima latência para um espaço de trabalho temporário (scratch), sem exigir persistência além do ciclo de vida da instância. EBS io1/io2 é a opção mais econômica aqui?
> Não — mesmo io1/io2 provisionadas custam mais do que o **EC2 Instance Store** (armazenamento físico local da instância, sem custo adicional), que entrega IOPS altíssimas nativamente. A ressalva é que dados no Instance Store são perdidos se a instância parar/for encerrada — por isso só serve quando persistência não é um requisito.

> [!question]- Uma equipe quer reduzir custo de volumes io2 que parecem subutilizados, sem downtime, e depois precisa também "encolher" um outro volume que ficou grande demais. O ModifyVolume do EBS resolve os dois casos?
> Só o primeiro. Use `GetMetricData` do CloudWatch para confirmar IOPS/throughput reais do volume io2 antes de trocar, depois `ModifyVolume` para mudar o tipo para gp3 sem downtime — reduz custo. Mas `ModifyVolume` **nunca reduz o tamanho** de um volume, só aumenta; para "encolher" um volume é preciso criar um novo volume menor e migrar os dados manualmente.

> [!question]- Um cluster de contêineres precisa de um volume compartilhado entre instâncias em **múltiplas AZs** para logs de saída de até 10 MB por arquivo. EBS Multi-Attach resolve?
> Não — EBS Multi-Attach (io1/io2) só funciona entre instâncias **na mesma AZ**. Para compartilhamento entre múltiplas AZs a resposta é Amazon EFS. DynamoDB também não serve aqui (item máximo de 400 KB, menor que os arquivos de 10 MB).

> [!question]- Um Auto Scaling Group precisa lançar rapidamente dezenas de instâncias a partir de uma AMI baseada em um snapshot EBS grande, com performance total (IOPS/throughput) já na primeira operação de I/O. Volumes restaurados de snapshot normalmente entregam essa performance de cara?
> Não — por padrão, um volume criado a partir de um snapshot sofre uma penalidade de latência inicial ("first touch") até "aquecer" os blocos de dados. A resposta é habilitar **EBS Fast Snapshot Restore (FSR)** no snapshot, que elimina essa penalidade e entrega 100% da performance provisionada desde o primeiro I/O — essencial para Auto Scaling que precisa de capacidade pronta imediatamente.

### Banco de Dados

> [!question]- Uma aplicação Lambda perde conexões com o RDS mesmo com CPU e memória do banco em níveis baixos. Qual é a causa mais provável e a solução?
> Esgotamento do pool de conexões do banco (não falta de capacidade computacional). Solução: RDS Proxy, que reutiliza/agrupa conexões entre a aplicação e o banco.

> [!question]- Uma alteração indevida foi feita em uma tabela RDS há 10 minutos e é preciso restaurar o banco exatamente para o estado anterior a essa alteração. Qual mecanismo?
> Backups automáticos com Point-in-Time Recovery (PITR) — restaura o banco a qualquer ponto dentro do período de retenção configurado (não confundir com o PITR de 35 dias do DynamoDB, que é um recurso separado).

> [!question]- A equipe quer atualizar a versão de engine de um banco de produção com o menor downtime e risco possíveis, testando as mudanças antes de promovê-las. Qual recurso do RDS?
> RDS Blue/Green Deployments — cria um ambiente "green" totalmente gerenciado, espelhado via replicação lógica, permitindo validar upgrades de engine/schema antes do switchover (controlado pelo usuário, tipicamente menos de 1 minuto de downtime). Mais seguro que atualizar a instância in-place.

> [!question]- Uma arquitetura precisa reagir automaticamente sempre que uma linha específica é atualizada em uma tabela RDS. RDS Event Notifications resolve isso diretamente enviando para SNS/EventBridge?
> Não. RDS Event Notifications cobre apenas eventos de gerenciamento/infraestrutura (failover, criação/exclusão de instância, backup concluído, mudança de parâmetro). Para reagir a mudanças de **dados**, é preciso um intermediário: trigger no banco + polling, ou AWS DMS com CDC.

> [!question]- Um cluster Aurora tem carga de leitura imprevisível e precisa escalar réplicas automaticamente mantendo alta disponibilidade multi-AZ. Qual recurso?
> Aurora Auto Scaling com Aurora Replicas — escala automaticamente as réplicas de leitura conforme a demanda, mantendo HA multi-AZ.

> [!question]- Uma instância RDS foi criada **sem** criptografia e agora precisa ser criptografada. Existe alguma forma de habilitar a criptografia diretamente na instância existente?
> Não — criptografia só pode ser definida na criação da instância, nunca ativada depois via console ou política de bucket (o usuário nem tem acesso ao bucket de backups automáticos do RDS). O caminho correto é: criar um snapshot da instância → copiá-lo como snapshot **criptografado** (com uma chave do KMS) → restaurar uma nova instância a partir desse snapshot criptografado. O mesmo vale para réplicas de leitura: não é possível criar uma réplica criptografada de uma origem não criptografada.

> [!question]- Uma aplicação quer se conectar a um banco Amazon DocumentDB sem gerenciar usuário/senha, usando IAM diretamente na conexão — como no RDS/Aurora com IAM Database Authentication. Isso funciona no DocumentDB?
> Não. O DocumentDB usa IAM apenas para controlar **ações de gerenciamento no nível da AWS** (criar/modificar cluster), nunca para autenticação direta no banco — a conexão sempre exige usuário/senha tradicionais do banco. Isso é diferente do RDS/Aurora (MySQL/PostgreSQL), que suportam IAM Database Authentication com tokens temporários de 15 minutos para a própria conexão ao banco.

### Rede

> [!question]- Uma aplicação em uma sub-rede privada precisa acessar o Amazon Comprehend (não S3, não DynamoDB) sem passar pela internet. Que tipo de VPC Endpoint é necessário?
> VPC Interface Endpoint (via AWS PrivateLink). S3 e DynamoDB são os únicos que usam o tipo Gateway Endpoint — a maioria dos demais serviços gerenciados (Comprehend, Translate, Step Functions, KMS etc.) usa Interface Endpoint.

> [!question]- Uma empresa precisa conectar centenas de VPCs espalhadas em várias contas e redes on-premises, de forma centralizada e escalável, incluindo rotas inter-regionais. VPC Peering resolve?
> Não escala — VPC Peering não é transitivo e cresce em complexidade combinatória com muitas VPCs. A resposta é AWS Transit Gateway, um hub central de rotas.

> [!question]- Um requisito de segurança exige inspecionar todo o tráfego de rede com um appliance de firewall de terceiros antes que ele chegue aos servidores da aplicação. Qual tipo de load balancer usar?
> Gateway Load Balancer (GWLB) — combina balanceamento de carga com encapsulamento GENEVE, especializado em integrar appliances de segurança de terceiros no caminho do tráfego.

> [!question]- A empresa quer eliminar o compartilhamento de chaves SSH entre a equipe, mantendo acesso administrativo seguro, auditável e escalável a instâncias EC2 totalmente privadas (sem bastion host). Qual serviço?
> AWS Systems Manager Session Manager, combinado com VPC Endpoints — elimina a necessidade de chaves SSH compartilhadas e de bastion hosts.

> [!question]- Uma empresa precisa da resiliência máxima possível para sua conexão AWS Direct Connect (workload crítica). Contratar o parceiro de DX mais confiável do mercado, ou configurar múltiplas interfaces virtuais sobre a conexão existente, resolve isso?
> Não — nenhuma das duas remove o ponto único de falha, porque ambas dependem da mesma conexão física/dispositivo. A resposta correta é configurar conexões terminando em **dispositivos separados em mais de um DX location**. Separadamente, se o gargalo for **throughput** (não resiliência) de uma VPN Site-to-Site (limitada a ~1,25 Gbps por túnel, sempre 2 túneis fixos por conexão), a resposta é anexar as VPNs a um Transit Gateway e usar roteamento ECMP para agregar múltiplos túneis — ECMP para VPN só funciona com Transit Gateway, não com Virtual Private Gateway.

> [!question]- Instâncias atrás de um Application Load Balancer processam requisições de longa duração. Durante um scale-in do Auto Scaling, requisições em andamento estão sendo cortadas abruptamente quando a instância sai do target group. Sticky sessions resolvem isso?
> Não — sticky sessions só controlam para qual instância uma nova sessão é roteada, não protegem requisições já em andamento durante a remoção de um alvo. A resposta correta é aumentar o **deregistration delay** (padrão 300s, até 3.600s) do target group, dando tempo para as requisições em curso terminarem antes da instância ser removida de fato.

> [!question]- Um Transit Gateway tem tanto uma conexão Direct Connect quanto uma VPN Site-to-Site anexadas para o mesmo destino on-premises. A equipe quer que a VPN seja a conexão ativa e o Direct Connect fique como failover — basta configurar a VPN como preferencial?
> Não funciona como esperado. A avaliação de rotas do Transit Gateway prioriza automaticamente o **Direct Connect primeiro, depois a VPN**, e essa ordem não é invertida simplesmente "definindo a VPN como ativa". Se o requisito real é usar a VPN como principal, é preciso um desenho diferente (não depender só da priorização padrão do TGW).

### Segurança

> [!question]- Uma função Lambda precisa ler objetos de um bucket S3. Qual é a forma correta de conceder esse acesso?
> Uma IAM Role (execution role) anexada à função Lambda — nunca credenciais estáticas, usuário IAM, ou permissões amplas com `*`. É o mecanismo de menor privilégio recomendado sempre que um serviço AWS precisa acessar outro.

> [!question]- Existe um requisito de rotação **automática** de credenciais de um banco RDS. AWS Secrets Manager ou Systems Manager Parameter Store?
> AWS Secrets Manager — tem rotação automática nativa para credenciais de banco (RDS/Aurora). O Parameter Store armazena parâmetros criptografados via KMS, mas não tem rotação automática nativa; exigiria uma Lambda customizada.

> [!question]- Uma aplicação atrás de um Network Load Balancer está sofrendo ataques de SQL Injection. O AWS WAF pode ser anexado diretamente ao NLB para mitigar isso?
> Não. O AWS WAF opera na camada 7 e integra apenas com ALB, API Gateway e CloudFront — não com NLB (camada 4). Para proteger uma carga atrás de NLB seria necessário redesenhar a arquitetura (ex.: introduzir um ALB ou usar outra camada de proteção).

> [!question]- A empresa sofre um ataque DDoS volumétrico de grande escala e precisa de mitigação automática com suporte especializado 24x7. O AWS Shield Standard (ativado por padrão) é suficiente?
> Não. Shield Standard é básico/gratuito e não oferece mitigação automática avançada nem suporte do DRT. É preciso o AWS Shield Advanced, que adiciona mitigação automática de DDoS volumétrico, monitoramento contínuo e suporte 24x7.

> [!question]- Uma organização quer garantir, de forma preventiva e à prova de alteração por qualquer usuário, que nenhum bucket S3 em nenhuma conta jamais fique público. GuardDuty e Trusted Advisor resolvem isso?
> Não totalmente — GuardDuty e Trusted Advisor são mecanismos de detecção/remediação, portanto reativos. A resposta preventiva é combinar S3 Block Public Access (nível de conta) com uma SCP no AWS Organizations, aplicada centralizadamente a todas as contas-filhas.

> [!question]- Uma política do IAM concede `Allow` explícito para uma ação, mas outra política aplicável ao mesmo principal (ex.: uma SCP ou uma policy de outro grupo) tem `Deny` explícito para essa mesma ação. Qual prevalece?
> O `Deny` explícito sempre vence, não importa quão específico, recente ou "de alto nível" pareça o `Allow`. Essa é a regra de avaliação mais importante do IAM e uma pegadinha recorrente em cenários com múltiplas policies combinadas (identity-based + resource-based + SCP).

> [!question]- Um requisito de arquitetura pede que uma regra de Security Group permita tráfego na porta do banco de dados apenas a partir da camada de aplicação, mesmo que as instâncias da aplicação sejam recriadas/escaladas com IPs diferentes com frequência. Uma regra baseada em CIDR/IP resolve isso de forma robusta?
> Não da melhor forma — regras por IP exigiriam atualização manual toda vez que instâncias fossem criadas/destruídas. A resposta mais robusta é referenciar o **ID do Security Group da camada de aplicação** como origem da regra no Security Group do banco: a regra passa a valer automaticamente para qualquer instância associada a esse SG, sem depender de IPs fixos.

> [!question]- Uma bucket policy do S3 deveria conceder acesso entre contas, mas o acesso continua sendo negado mesmo com a conta e as permissões corretas listadas. A política parece ter `Effect`, `Action` e `Resource` corretos. O que provavelmente falta?
> O elemento `Principal`. Toda política **baseada em recurso** (bucket policy do S3, política de fila do SQS, política de chave do KMS, resource policy do Lambda) precisa declarar explicitamente quem tem acesso via `Principal` — sem ele, a permissão não é concedida. Isso é diferente de uma política **baseada em identidade** (anexada a usuário/grupo/role), que nunca leva `Principal`, pois ele já é implícito na identidade à qual a política está anexada.

### Integração e Mensageria

> [!question]- Um sistema de processamento de pedidos precisa garantir que as mensagens sejam processadas na ordem exata em que chegaram, sem duplicação. SQS Standard ou FIFO?
> SQS FIFO — garante ordem exata e oferece deduplicação nativa via Message Deduplication ID. SQS Standard não garante ordem e pode entregar mensagens duplicadas.

> [!question]- Uma API precisa confirmar recebimento imediato ao usuário, mas a tarefa em si (ex.: gerar miniaturas de imagem) é pesada e deve rodar de forma assíncrona em segundo plano. Qual padrão de arquitetura?
> SQS como buffer entre a camada de API e um worker consumidor assíncrono — a API responde rápido ao enfileirar a mensagem, e o processamento pesado acontece depois, desacoplado.

> [!question]- Um evento único (ex.: uma chamada de API capturada via CloudTrail) precisa ser roteado para vários destinos diferentes ao mesmo tempo, de forma mais flexível do que as notificações de evento nativas do S3 permitem. Qual serviço?
> Amazon EventBridge — barramento de eventos serverless que permite rotear um único evento para múltiplos destinos simultaneamente, com mais flexibilidade que S3 Event Notifications.

> [!question]- Um tópico único precisa rotear mensagens para múltiplas filas SQS diferentes, cada uma recebendo apenas um subconjunto dos tipos de mensagem, sem criar múltiplos pipelines separados. Qual recurso?
> Amazon SNS com filtragem de mensagens (message filtering), fazendo fan-out para várias filas SQS conforme atributos da mensagem.

> [!question]- Uma aplicação precisa processar solicitações de usuários pagantes com prioridade sobre usuários gratuitos. Uma fila FIFO com "prioridade" atribuída à mensagem, ou ajustar o visibility timeout das mensagens pagas para zero, resolve isso?
> Não — SQS não tem priorização nativa de mensagens (nem em filas FIFO nem via visibility timeout). A solução correta é usar **duas filas Standard separadas** (uma para pagos, outra para gratuitos) e fazer a aplicação consumidora **sondar a fila prioritária primeiro**, na própria lógica do consumidor — a priorização acontece fora do SQS.

### Migração e Analytics

> [!question]- É preciso migrar um banco relacional on-premises para a AWS capturando as alterações incrementais em quase tempo real (CDC), mantendo o banco de origem disponível durante toda a migração. Qual serviço?
> AWS DMS (Database Migration Service) com CDC (Change Data Capture).

> [!question]- Uma empresa precisa transferir um volume muito grande de dados para a AWS, e a largura de banda disponível faria essa transferência levar mais de uma semana pela rede. Qual serviço, e por que DataSync não é a escolha nesse caso?
> AWS Snowball / Snowball Edge — transferência física offline, indicada quando a rede é insuficiente para o prazo. AWS DataSync depende de largura de banda de rede e é voltado a transferências recorrentes e automatizadas, não a um volume pontual grande demais para a rede. (Nota: a linha Snow Family está em processo de descontinuação, com fim de suporte previsto para o fim de 2026.)

> [!question]- Uma equipe de analistas precisa rodar consultas SQL ad hoc, sob demanda, direto sobre arquivos armazenados no S3, sem provisionar nenhuma infraestrutura. Qual serviço, e como reduzir o custo por consulta?
> Amazon Athena — serverless, paga por consulta. Particionar os dados e usar formato colunar comprimido (Parquet/ORC) reduz o volume escaneado e, portanto, o custo por consulta.

> [!question]- Os arquivos no S3 usados por consultas do Athena são único-e-gigantes por partição. Isso ajuda ou atrapalha a performance? E se, no outro extremo, houvesse milhares de arquivos de poucos KB cada?
> Ambos os extremos atrapalham. Arquivos únicos grandes e não divisíveis limitam o paralelismo (um único leitor precisa ler o arquivo inteiro). Arquivos pequenos demais (regra prática: abaixo de ~128 MB) geram overhead de metadados por arquivo (abrir, listar, ler cabeçalho). O ideal é converter para Parquet/ORC particionado, com arquivos de tamanho moderado.

> [!question]- Uma equipe precisa mascarar/substituir dados sensíveis de uma tabela do Amazon RDS antes de exportar para um ambiente de desenvolvimento, sem escrever código. Amazon Macie ou Amazon Athena resolvem isso?
> Nenhum dos dois é ideal: Macie só descobre dados sensíveis dentro do S3 (não conecta diretamente ao RDS), e o Athena exigiria escrever consultas SQL/regex manuais para buscar e substituir. A resposta é o **AWS Glue DataBrew** — ferramenta visual de preparação de dados, sem código, que conecta diretamente ao RDS e usa fórmulas pré-construídas para mascarar/limpar os dados antes de exportar ao S3.

### Machine Learning

> [!question]- É preciso extrair texto e dados estruturados de PDFs escaneados e imagens de documentos. Amazon Textract ou Amazon Rekognition?
> Amazon Textract — especializado em OCR e extração de dados estruturados de documentos. Rekognition analisa imagem/vídeo (objetos, rostos, cenas), mas não faz OCR de documentos.

> [!question]- Uma aplicação de saúde precisa identificar entidades médicas e informações de saúde protegidas (PHI) em textos clínicos, sem treinar um modelo próprio. Por que usar SageMaker aqui seria esforço desnecessário?
> Porque o Amazon Comprehend Medical já é um serviço de NLP pré-treinado especificamente para esse caso. Usar SageMaker (que exige treinar/gerenciar um modelo customizado) para algo já resolvido por um serviço gerenciado pré-treinado é esforço desnecessário.

> [!question]- Um app recebe imagens de usuários com picos de tráfego irregulares e precisa analisá-las (ex.: moderação de conteúdo) da forma mais econômica possível. Qual padrão de arquitetura é preferível a EC2 dedicado ou EMR em batch?
> S3 (evento) → Lambda → serviço de IA gerenciado (ex.: Rekognition) — arquitetura serverless que só cobra pelo uso real, ideal para cargas de processamento de mídia/texto sob demanda com picos irregulares.

> [!question]- Uma central de atendimento precisa transcrever chamadas em texto, identificando cada falante separadamente e removendo automaticamente dados pessoais sensíveis da transcrição. Qual serviço faz tudo isso nativamente?
> Amazon Transcribe — converte áudio em texto, identifica múltiplos falantes e oferece redação automática de PII.

> [!question]- Um manual técnico cheio de siglas e nomes próprios precisa ser convertido em áudio, com pronúncia correta desses termos específicos, processando cada seção de forma assíncrona e salvando o resultado no S3. Editar tags SSML manualmente em cada ocorrência é a forma mais eficiente?
> Não. A resposta é o Amazon Polly com **léxicos personalizados** (definem a pronúncia de termos específicos uma única vez, sem editar SSML em cada ocorrência) combinado com a API `StartSpeechSynthesisTask` (processamento assíncrono, salva o áudio no S3). Cuidado com nomes de API parecidos de outros serviços: `StartDocumentTextDetection` é do Textract, `StartTranscriptionJob` é do Transcribe — nenhum dos dois sintetiza fala.

### Governança e Custos

> [!question]- A empresa suspeita que várias instâncias EC2 e volumes EBS estão superdimensionados (over-provisioned), mas não quer fazer essa análise manualmente. Qual serviço recomenda o rightsizing automaticamente, e ele é pago?
> AWS Compute Optimizer — usa machine learning sobre métricas históricas do CloudWatch para recomendar configurações ideais de EC2, EBS, Lambda e Auto Scaling Groups. É gratuito, e complementar ao Cost Explorer (que mostra gasto, não recomendação de rightsizing).

> [!question]- Um alarme do CloudWatch baseado só em CPU alta está gerando falsos positivos, porque dispara mesmo quando outras métricas (ex.: IOPS) estão normais. Qual recurso reduz esses falsos positivos?
> Composite Alarms — combinam múltiplas condições (ex.: CPU alta E IOPS alto simultaneamente) em um único alarme, reduzindo disparos indevidos baseados em uma métrica isolada.

> [!question]- O time de FinOps quer investigar rapidamente por que o gasto AWS subiu no mês passado, com filtragem granular por serviço/conta/tag. AWS Cost Explorer ou AWS Budgets?
> AWS Cost Explorer — análise histórica detalhada de custo e uso, com filtragem granular. AWS Budgets serve para alertar proativamente quando o gasto se aproxima de um limite definido, não para investigar aumentos que já ocorreram.

> [!question]- Dos 6 pilares do AWS Well-Architected Framework, qual foi adicionado mais recentemente e não tem peso isolado em nenhum dos 4 domínios oficiais do exame SAA-C03?
> Sustainability (Sustentabilidade), adicionado em 2021. Junto com Operational Excellence, permeia todos os domínios da prova mas não corresponde a um domínio oficial com peso próprio (os outros 4 pilares mapeiam diretamente para os 4 domínios: Security, Reliability, Performance Efficiency, Cost Optimization).

> [!question]- Uma tentativa de lançar novas instâncias EC2 falha com uma mensagem de "cota excedida". Ajustar o máximo do Auto Scaling Group ou uma métrica do CloudWatch resolve isso?
> Não — nenhum dos dois altera a cota da conta em si (o máximo do ASG só define um teto *dentro* da cota já disponível). A resposta é usar o **AWS Service Quotas** para solicitar um aumento do limite de instâncias EC2 sob demanda da conta.

> [!question]- Uma empresa quer padronizar avaliação de conformidade e remediação automática de recursos em todas as contas-membro de uma AWS Organization, com baixo esforço operacional. AWS Security Hub resolve isso diretamente?
> Não exatamente — o Security Hub agrega e prioriza postura/findings de segurança, mas não é a ferramenta de "pacote de regras + remediação" aplicável centralmente. A resposta são os **Conformance Packs do AWS Config**: coleções implantáveis de regras de conformidade + ações de remediação, aplicáveis como unidade única em toda a organização.

### Disaster Recovery

> [!question]- A empresa quer a estratégia de DR mais barata do framework da AWS, aceitando um RTO/RPO mais alto. Qual das quatro estratégias?
> Backup & Restore — backups regulares restaurados sob demanda na região de DR. É a estratégia de menor custo e maior RTO/RPO das quatro.

> [!question]- Um banco (ex.: Aurora Global Database) já está replicado continuamente na região de DR, mas o restante da infraestrutura só é provisionado no momento do failover, para manter o custo controlado. Qual estratégia de DR é essa?
> Pilot Light — bom equilíbrio entre RTO baixo e custo controlado, adequado quando a região de DR não precisa processar carga real durante a operação normal.

> [!question]- Uma equipe precisa medir objetivamente se a arquitetura atual atende a metas de RTO/RPO já definidas, identificar pontos de falha e receber recomendações específicas com custo estimado. Isso é apenas escolher entre Pilot Light, Warm Standby e Multi-Site?
> Não — isso é o papel do AWS Resilience Hub, que avalia a resiliência da aplicação contra as metas de RTO/RPO definidas pelo usuário e recomenda melhorias concretas (configurações, alarmes, testes, SOPs). Escolher entre as quatro estratégias de DR é uma decisão diferente (e anterior) a essa avaliação.

> [!question]- Uma aplicação precisa do menor RTO/RPO possível, com tráfego real de produção sendo atendido simultaneamente em múltiplas regiões. Quando essa estratégia (Multi-Site Active/Active) é overkill?
> Quando o requisito real é apenas failover em caso de desastre, não balanceamento de carga multi-região — nesse caso, Multi-Site Active/Active tem custo e complexidade desnecessários frente a Warm Standby ou Pilot Light.

### Pegadinhas Duplas (confusões mais recorrentes)

> [!question]- Um cenário de prova pede simultaneamente: (a) failover automático de um RDS em caso de falha de AZ, (b) descarregar tráfego de leitura do banco, (c) resolver timeouts de conexão de uma Lambda com CPU/memória do banco baixas, e (d) restaurar os dados a um ponto específico no passado. Qual mecanismo resolve cada um?
> (a) Multi-AZ — réplica síncrona em standby, só para disponibilidade/failover, nunca para leitura. (b) Read Replica — réplica assíncrona para tráfego de leitura. (c) RDS Proxy — pool de conexões reutilizadas. (d) Backups automáticos com PITR. Confundir esses quatro mecanismos é a pegadinha mais recorrente do exame.

> [!question]- Uma aplicação precisa acessar o S3 e o DynamoDB sem passar pela internet, e também precisa acessar o AWS KMS de forma privada. Os dois casos usam o mesmo tipo de VPC Endpoint?
> Não. S3 e DynamoDB usam especificamente o VPC **Gateway** Endpoint (rota 100% privada dentro da rede AWS). KMS, como a maioria dos demais serviços gerenciados, usa VPC **Interface** Endpoint via AWS PrivateLink. Trocar os dois tipos é uma pegadinha clássica.

> [!question]- Uma aplicação sofre, ao mesmo tempo, ataques de SQL Injection na camada de aplicação e um ataque DDoS volumétrico de rede. Um único serviço da AWS resolve os dois problemas?
> Não. AWS WAF trata ataques de camada de aplicação (SQLi, XSS, rate-based rules); AWS Shield (Advanced) trata DDoS de rede/transporte. Um nunca substitui o outro — a defesa correta combina os dois em camadas, tipicamente junto com CloudFront/Route 53.

> [!question]- Uma aplicação global não-HTTP (ex.: um jogo multiplayer via UDP) precisa de IP estático e baixa latência via a rede backbone da AWS; outra aplicação precisa cachear conteúdo estático HTTP na borda para reduzir carga na origem. O mesmo serviço resolve os dois casos?
> Não. AWS Global Accelerator resolve o primeiro (TCP/UDP, IP anycast, roteamento pelo backbone AWS, sem cache de conteúdo). Amazon CloudFront resolve o segundo (CDN com cache de conteúdo HTTP(S)). Confundir os dois propósitos ao otimizar performance multi-região é um erro recorrente.
