# Simulado 06 - AWS Solutions Architect Associate (SAA-C03) - Respostas e Explicações

## 📋 Gabarito

| Pergunta | Resposta | Pergunta | Resposta | Pergunta | Resposta |
|---|---|---|---|---|---|
| 1 | A | 23 | C | 45 | A, C, D |
| 2 | A | 24 | A | 46 | B |
| 3 | A | 25 | D | 47 | C |
| 4 | A | 26 | C | 48 | D |
| 5 | E | 27 | B | 49 | D |
| 6 | C | 28 | A | 50 | A |
| 7 | B | 29 | B | 51 | D |
| 8 | A | 30 | D | 52 | D |
| 9 | D | 31 | C | 53 | C |
| 10 | C | 32 | C | 54 | B |
| 11 | B | 33 | D | 55 | A |
| 12 | B | 34 | D | 56 | B |
| 13 | C | 35 | C, E | 57 | B |
| 14 | A | 36 | D | 58 | A, D |
| 15 | B | 37 | A | 59 | C |
| 16 | D | 38 | A | 60 | A, B |
| 17 | A, D | 39 | A, D | 61 | C |
| 18 | B | 40 | D | 62 | D |
| 19 | D | 41 | C | 63 | C, E |
| 20 | B | 42 | D | 64 | B |
| 21 | B | 43 | C | 65 | B |
| 22 | D | 44 | A | | |

---

## Pergunta 1 — Domínio: Design resilient architectures
**Resposta correta:** A) Distribuir as sub-redes de banco de dados em múltiplas zonas de disponibilidade dentro de uma única região.

Distribuir sub-redes em múltiplas AZs permite que o Aurora promova automaticamente uma instância standby em outra AZ em caso de falha, garantindo failover rápido. Concentrar tudo em uma AZ ou sub-rede única cria ponto único de falha; multi-região aumenta latência e complexidade desnecessariamente para failover automático.

**Padrão:** Alta disponibilidade de banco de dados = sempre múltiplas AZs dentro da mesma região, nunca AZ única nem multi-região (que é para DR, não failover automático).

---

## Pergunta 2 — Domínio: Design secure applications and architectures
**Resposta correta:** A) AWS Data Exchange com dados no S3 + controle de acesso granular via IAM e políticas de bucket.

Essa combinação aproveita o Data Exchange para dados atualizados, S3 para armazenamento seguro e escalável, e IAM/políticas de bucket para controle granular — sem overhead de gerenciar EC2 para armazenamento.

**Padrão:** Ingestão de dados de terceiros com controle de acesso granular = Data Exchange + S3 + IAM, nunca acesso direto via EC2 ao fornecedor.

---

## Pergunta 3 — Domínio: Design resilient architectures
**Resposta correta:** A) AWS Backup com tiering automático para S3 Glacier Deep Archive.

Tiering automático reduz custos para retenção de longo prazo mantendo integração nativa com EC2, RDS e EFS via gestão centralizada do AWS Backup.

**Padrão:** Backup de longo prazo com otimização de custo = AWS Backup + tiering para Glacier Deep Archive.

---

## Pergunta 4 — Domínio: Design resilient architectures
**Resposta correta:** A) EC2 em Auto Scaling + Multi-AZ RDS + Elastic Load Balancing.

Combinação clássica de alta disponibilidade: Auto Scaling ajusta capacidade, ELB distribui tráfego, RDS Multi-AZ garante persistência com failover automático.

**Padrão:** Aplicação web resiliente e escalável = ASG + ELB + RDS Multi-AZ, sempre.

---

## Pergunta 5 — Domínio: Design resilient architectures
**Resposta correta:** E) Exportar dados do QLDB para o Amazon S3 e usar Amazon Athena para consultas ad-hoc.

QLDB já é multi-AZ e imutável nativamente; a melhor forma de reforçar resiliência e permitir análise sem impactar o ledger é exportar para S3 e consultar via Athena, sem necessidade de backups manuais em EC2.

**Padrão:** Análise de dados de serviços gerenciados imutáveis (QLDB) sem impactar performance = exportar para S3 + Athena.

---

## Pergunta 6 — Domínio: Design resilient architectures
**Resposta correta:** C) AWS Fargate integrado com Application Load Balancer e Amazon S3, com políticas de IAM restritivas.

Fargate elimina gerenciamento de servidores, ALB garante alta disponibilidade e escalabilidade, S3 oferece armazenamento durável, e IAM restritivo protege os dados — sem custo/complexidade de EC2 dedicado.

**Padrão:** Processamento de contêineres escalável e seguro com baixo esforço operacional = Fargate + ALB + S3 + IAM.

---

## Pergunta 7 — Domínio: Design resilient architectures
**Resposta correta:** B) AWS DMS com múltiplas instâncias de replicação em sub-redes privadas, Multi-AZ e criptografia em trânsito e em repouso.

Sub-redes privadas reduzem exposição, Multi-AZ garante resiliência da migração, e criptografia dupla (trânsito + repouso) protege contra interceptação e acesso não autorizado.

**Padrão:** Migração de banco de dados segura e resiliente = DMS Multi-AZ + sub-redes privadas + criptografia completa, nunca sub-rede pública ou criptografia parcial.

---

## Pergunta 8 — Domínio: Design resilient architectures
**Resposta correta:** A) AWS Config com triggers que acionam Lambda para correções automáticas e alertas em tempo real.

Triggers + Lambda permitem resposta automatizada e imediata a mudanças de configuração indesejadas, superando abordagens reativas/manuais como CloudWatch+SNS ou relatórios periódicos.

**Padrão:** Conformidade contínua com resposta em tempo real = AWS Config + Lambda via triggers, nunca revisões manuais ou periódicas.

---

## Pergunta 9 — Domínio: Design resilient architectures
**Resposta correta:** D) VPC Endpoints para S3 e RDS + AWS Systems Manager Session Manager para gerenciar EC2 em sub-rede privada.

VPC Endpoints mantêm tráfego privado sem passar pela internet (mais seguro e barato que NAT/IGW), e Session Manager permite gerenciar EC2 privado sem bastion hosts nem exposição.

**Padrão:** Step Functions acessando recursos em VPC privada sem internet = VPC Endpoints + Session Manager, nunca Internet Gateway ou NAT Gateway para esse fim.

---

## Pergunta 10 — Domínio: Design secure applications and architectures
**Resposta correta:** C) AWS Certificate Manager (ACM) para provisionar, gerenciar e implantar certificados SSL/TLS.

ACM automatiza emissão, renovação e implantação de certificados, eliminando risco de downtime por expiração manual. KMS gerencia chaves de criptografia de dados, não certificados TLS.

**Padrão:** Gestão centralizada de certificados SSL/TLS = sempre ACM.

---

## Pergunta 11 — Domínio: Design secure applications and architectures
**Resposta correta:** B) Amazon AppFlow com criptografia em trânsito (TLS) e em repouso no S3, com logging detalhado.

Criptografia em ambas as camadas protege dados sensíveis, e logging no AppFlow com armazenamento no S3 garante auditoria e conformidade sem overhead de EC2/RDS intermediários.

**Padrão:** Integração SaaS→AWS segura e auditável = AppFlow + criptografia total + logging, nunca sem criptografia.

---

## Pergunta 12 — Domínio: Design secure applications and architectures
**Resposta correta:** B) AWS Transfer Family com usuários individuais por parceiro, usando IAM roles e políticas para acesso restrito ao diretório.

Usuários individuais com IAM roles específicas garantem isolamento completo entre parceiros, seguindo o princípio do menor privilégio — superior a usuário compartilhado ou VPN/peering.

**Padrão:** SFTP multi-parceiro com isolamento por diretório = Transfer Family + usuários individuais + IAM roles.

---

## Pergunta 13 — Domínio: Design high-performing architectures
**Resposta correta:** C) EC2 nas zonas AWS Wavelength integradas a uma VPC na região mais próxima via AWS Direct Connect.

Wavelength processa próximo ao usuário (baixa latência), enquanto a integração com a região via Direct Connect garante acesso seguro e de alta performance aos serviços gerenciados da AWS.

**Padrão:** Latência ultrabaixa com acesso a serviços gerenciados = Wavelength + VPC regional + Direct Connect, nunca isolamento total do Wavelength.

---

## Pergunta 14 — Domínio: Design resilient architectures
**Resposta correta:** A) CloudWatch monitorando CPU + Auto Scaling ajustando instâncias EC2 automaticamente.

Monitoramento contínuo com resposta automática via Auto Scaling é a única opção que garante escalabilidade real-time sem intervenção manual.

**Padrão:** Escalabilidade dinâmica baseada em métricas = CloudWatch + Auto Scaling, nunca cronogramas fixos ou ajustes manuais.

---

## Pergunta 15 — Domínio: Design operationally excellent architectures
**Resposta correta:** B) AWS Config + AWS Lambda disparando avaliações automatizadas do Well-Architected Tool após mudanças significativas.

Essa integração permite governança contínua e automatizada, evitando dependência de revisões manuais periódicas ou agentes customizados não suportados nativamente.

**Padrão:** Conformidade contínua e automatizada com Well-Architected = AWS Config + Lambda, nunca revisões manuais esporádicas.

---

## Pergunta 16 — Domínio: Design resilient architectures
**Resposta correta:** D) Recursos nativos de snapshot e backup do VMware Cloud on AWS integrados ao Amazon S3.

Snapshots nativos garantem pontos de recuperação confiáveis, e o S3 oferece armazenamento durável e seguro — combinação superior a backups em EC2 (sem durabilidade) ou Glacier isolado (recuperação lenta).

**Padrão:** DR para VMware Cloud on AWS = snapshots nativos + S3, nunca backups manuais em EC2.

---

## Pergunta 17 — Domínio: Design resilient architectures
**Resposta correta:** A, D) AWS Application Discovery Service antes da migração para planejamento + réplica em múltiplas AZs com RDS e ELB gerenciados.

Discovery Service mapeia dependências antes de migrar, evitando surpresas; RDS e ELB gerenciados em múltiplas AZs garantem alta disponibilidade pós-migração.

**Padrão:** Migração de aplicações legadas com alta disponibilidade = Discovery Service (planejamento) + Application Migration Service multi-AZ + serviços gerenciados, nunca instância única ou segurança pós-migração.

---

## Pergunta 18 — Domínio: Design resilient architectures
**Resposta correta:** B) Múltiplos stacks CloudFormation em regiões diferentes + Route 53 com roteamento geográfico/latência.

Múltiplas regiões reduzem latência global e aumentam disponibilidade; Route 53 direciona usuários ao endpoint mais próximo/rápido — superior a single-region ou Global Accelerator sem múltiplos stacks.

**Padrão:** Aplicação web global de alta disponibilidade = múltiplos stacks regionais + Route 53 (latência/geo), nunca região única.

---

## Pergunta 19 — Domínio: Design secure applications and architectures
**Resposta correta:** D) VPC Endpoint tipo interface para Amazon Comprehend + Security Groups restringindo acesso.

VPC Endpoint mantém tráfego privado dentro da AWS, e Security Groups específicos garantem que só as instâncias autorizadas acessem o Comprehend — mais seguro que IAM isolado ou Lambda intermediário.

**Padrão:** Restringir acesso de instâncias específicas a um serviço AWS = VPC Endpoint (interface) + Security Groups.

---

## Pergunta 20 — Domínio: Design resilient architectures
**Resposta correta:** B) CloudHSMs em múltiplas AZs com sincronização entre eles.

Múltiplas AZs eliminam ponto único de falha; sincronização mantém consistência das chaves — essencial para gerenciamento de chaves criptográficas de alta disponibilidade em serviços financeiros.

**Padrão:** HSM dedicado e resiliente = CloudHSM multi-AZ com sincronização, nunca instância única ou EC2 Instance Store (efêmero).

---

## Pergunta 21 — Domínio: Design operationally excellent architectures
**Resposta correta:** B) Unidades Organizacionais (OUs) + Service Control Policies (SCPs) por OU.

OUs organizam contas logicamente e SCPs aplicam governança consistente e centralizada — superior a estrutura flat ou dependência exclusiva de IAM (que não atua em nível organizacional).

**Padrão:** Governança multi-conta = AWS Organizations com OUs + SCPs, sempre.

---

## Pergunta 22 — Domínio: Design resilient architectures
**Resposta correta:** D) Elastic Beanstalk multi-AZ com balanceamento de carga + RDS MySQL multi-AZ, tudo dentro da VPC.

Multi-AZ em ambas as camadas (aplicação e banco) garante alta disponibilidade real; manter tudo dentro da VPC assegura isolamento e segurança de rede.

**Padrão:** Aplicação Elastic Beanstalk resiliente e segura = multi-AZ completo (EC2 + RDS) dentro da VPC, nunca single-AZ ou fora da VPC.

---

## Pergunta 23 — Domínio: Design secure applications and architectures
**Resposta correta:** C) ECS Anywhere gerenciando contêineres em EC2 e on-premise, integrado com IAM para acesso rigoroso ao S3.

ECS Anywhere oferece orquestração unificada híbrida, e IAM garante controle de acesso granular ao S3 — Security Groups sozinhos não gerenciam permissões de recursos AWS nem orquestração de contêineres.

**Padrão:** Contêineres híbridos (nuvem + on-premise) com gestão centralizada = ECS Anywhere + IAM.

---

## Pergunta 24 — Domínio: Design operationally excellent architectures
**Resposta correta:** A) Daemon do AWS X-Ray instalado em cada instância EC2 + regras de segurança da VPC para comunicação segura.

O daemon é o componente nativo projetado para coletar e enviar dados de trace com mínimo impacto de performance — CloudWatch não oferece rastreamento distribuído, e X-Ray não envia dados diretamente ao S3.

**Padrão:** Rastreamento distribuído em EC2 = daemon X-Ray local + regras de segurança de rede, nunca substituir por CloudWatch.

---

## Pergunta 25 — Domínio: Design cost-optimized architectures
**Resposta correta:** D) Regras de gerenciamento de licença monitorando uso em todas as regiões + alertas automáticos.

Monitoramento multi-região com alertas garante conformidade e controle de custos globalmente, evitando limitações de uma abordagem restrita a uma única região ou apenas controle de acesso via IAM.

**Padrão:** Gestão de licenças de software global = License Manager com regras multi-região + alertas automáticos.

---

## Pergunta 26 — Domínio: Design secure applications and architectures
**Resposta correta:** C) Lambda executando dentro de uma VPC com acesso restrito a buckets S3 específicos via políticas IAM detalhadas.

Isolamento de rede (VPC) combinado com least privilege (IAM) protege dados confidenciais processados por Lambda sem sacrificar a escalabilidade automática do serverless.

**Padrão:** Processamento serverless de dados confidenciais = Lambda em VPC + IAM restritivo, nunca Lambda sem controles adicionais.

---

## Pergunta 27 — Domínio: Design resilient architectures
**Resposta correta:** B) AWS Transit Gateway com rotas inter-regionais.

Transit Gateway centraliza a conectividade entre múltiplas VPCs e regiões, sendo mais escalável e econômico que peering manual, VGW por VPC, ou instâncias EC2 como roteadores NAT.

**Padrão:** Interconexão de múltiplas VPCs/regiões em escala = sempre Transit Gateway.

---

## Pergunta 28 — Domínio: Design secure applications and architectures
**Resposta correta:** A) Amazon Translate dentro de uma VPC com VPC Endpoint + políticas de IAM estritas.

VPC Endpoint mantém o tráfego privado (sem internet pública), reduzindo custos de transferência e aumentando segurança; IAM restritivo controla precisamente quem pode usar o serviço.

**Padrão:** Acesso seguro e econômico a serviços de IA/ML gerenciados = VPC Endpoint + IAM, nunca acesso via internet pública.

---

## Pergunta 29 — Domínio: Design secure applications and architectures
**Resposta correta:** B) Amazon Detective analisando logs de VPC Flow Logs, AWS CloudTrail e Amazon GuardDuty.

Detective correlaciona esses três fluxos de dados nativamente para identificar e investigar comportamentos anormais — não realiza backups, scaling ou integração direta com IAM/EC2 para esse fim.

**Padrão:** Investigação e correlação de eventos de segurança = Amazon Detective + VPC Flow Logs + CloudTrail + GuardDuty.

---

## Pergunta 30 — Domínio: Design resilient architectures
**Resposta correta:** D) Global Accelerator direcionando tráfego para múltiplos ALBs em várias regiões, com Security Groups restringindo acesso.

Múltiplos ALBs em diferentes regiões com Global Accelerator garantem baixa latência, alta disponibilidade e failover automático; Security Groups mantêm o controle de acesso necessário.

**Padrão:** Aplicação web dinâmica global de alto desempenho = Global Accelerator + múltiplos ALBs regionais + Security Groups.

---

## Pergunta 31 — Domínio: Design secure applications and architectures
**Resposta correta:** C) AWS Artifact oferece relatórios de auditoria que validam a conformidade dos serviços usados.

Artifact disponibiliza documentos oficiais de conformidade (SOC, ISO, PCI DSS) para validação manual — não monitora em tempo real, não gerencia custos, e não configura serviços automaticamente.

**Padrão:** Validação de conformidade regulatória de serviços AWS = AWS Artifact (documentação/relatórios), não uma ferramenta de monitoramento ativo.

---

## Pergunta 32 — Domínio: Design secure applications and architectures
**Resposta correta:** C) AWS Shield Advanced + CloudFront + Route 53 para EC2, com AWS WAF no CloudFront.

Shield Advanced protege contra DDoS avançado, CloudFront distribui e absorve tráfego na borda, Route 53 oferece failover, e WAF bloqueia ataques de camada 7 — defesa em múltiplas camadas.

**Padrão:** Proteção DDoS + camada de aplicação para app crítica = Shield Advanced + CloudFront + Route 53 + WAF, nunca Shield isolado sem WAF.

---

## Pergunta 33 — Domínio: Design secure applications and architectures
**Resposta correta:** D) SSE-KMS com chaves geradas pelo cliente, rotacionadas a cada 90 dias.

SSE-KMS oferece controle granular, auditoria via CloudTrail e rotação programável de chaves — superior a SSE-S3 (sem controle de chave) ou criptografia client-side com bibliotecas externas.

**Padrão:** Criptografia em repouso gerenciada e auditável no S3 = SSE-KMS com rotação periódica.

---

## Pergunta 34 — Domínio: Design resilient architectures
**Resposta correta:** D) DocumentDB em múltiplas AZs com backups automáticos e snapshots no S3.

Múltiplas AZs garantem que a falha de uma zona não afete a disponibilidade; backups automáticos e snapshots no S3 permitem recuperação rápida em diferentes pontos no tempo, essencial para DR.

**Padrão:** DR e alta disponibilidade para bancos NoSQL gerenciados = múltiplas AZs + backups automáticos + snapshots no S3.

---

## Pergunta 35 — Domínio: Design cost-optimized architectures
**Resposta correta:** C, E) AWS Cost Explorer para monitorar/analisar custos + AWS Budgets com alertas de orçamento.

Cost Explorer oferece análise detalhada de tendências de gasto, e Budgets notifica proativamente quando o consumo se aproxima dos limites — combinação essencial de FinOps, superior a scripts customizados ou Auto Scaling isolado.

**Padrão:** Monitoramento proativo de custos AWS = Cost Explorer (análise) + Budgets (alertas), sempre combinados.

---

## Pergunta 36 — Domínio: Design resilient architectures
**Resposta correta:** D) DynamoDB Global Tables para réplicas ativas automáticas em múltiplas regiões.

Global Tables oferece replicação bidirecional automática, baixa latência global e resiliência a falhas regionais sem necessidade de scripts ou replicação manual via Streams.

**Padrão:** DynamoDB resiliente a falhas regionais = Global Tables, sempre, nunca replicação manual via Streams.

---

## Pergunta 37 — Domínio: Design secure applications and architectures
**Resposta correta:** A) Lambda processando logs do S3 e invocando Amazon Fraud Detector em tempo real, com IAM restritivo.

Arquitetura serverless (Lambda + S3 + Fraud Detector) é escalável e econômica; Fraud Detector já possui capacidades nativas de treinamento, dispensando EC2 para esse fim.

**Padrão:** Detecção de fraude em tempo real orientada a evento = Lambda + S3 + Fraud Detector + IAM, nunca EC2/EBS para treinamento ou armazenamento.

---

## Pergunta 38 — Domínio: Design resilient architectures
**Resposta correta:** A) AWS Snowball com políticas IAM para controlar o acesso.

Locais remotos com conectividade instável e baixa largura de banda tornam a transferência via rede inviável (Direct Connect, S3 Transfer Acceleration, EC2 customizado); Snowball resolve fisicamente, com IAM controlando o acesso ao dispositivo.

**Padrão:** Transferência de grandes volumes com conectividade limitada = Snowball + IAM, nunca soluções dependentes de rede estável.

---

## Pergunta 39 — Domínio: Design secure applications and architectures
**Resposta correta:** A, D) Políticas IAM nos buckets S3 + IAM Role com permissões mínimas para o Kendra (A); IAM Role específica + políticas de bucket restritivas, sem necessidade de endpoints privados ou ACLs (D).

Kendra acessa S3 via permissões IAM e políticas de bucket — suficiente e recomendado, sem necessidade de complexidade adicional como múltiplas instâncias com VPC Peering ou ACLs legadas.

**Padrão:** Busca segura em múltiplos buckets S3 = IAM Role com menor privilégio + políticas de bucket restritivas, nunca bucket público ou permissões administrativas totais.

---

## Pergunta 40 — Domínio: Design secure applications and architectures
**Resposta correta:** D) Endpoints de serviço AWS PrivateLink para os serviços críticos na VPC da empresa.

PrivateLink mantém todo o tráfego privado dentro da rede AWS, eliminando exposição pública e reduzindo custos — superior a NAT Gateway, Direct Connect (indicado para grandes volumes/alta performance) ou VPC Peering (sem controle granular por serviço).

**Padrão:** Acesso privado e econômico a serviços críticos entre VPCs = sempre AWS PrivateLink.

---

## Pergunta 41 — Domínio: Design resilient architectures
**Resposta correta:** C) Resolvers personalizados no AWS AppSync utilizando funções Lambda para integrar com RDS e DynamoDB.

AppSync não roda dentro de uma VPC; a integração recomendada é via resolvers + Lambda, que adicionam lógica de negócio e acessam fontes de dados de forma segura e escalável.

**Padrão:** Integração de múltiplas fontes de dados com AppSync = resolvers personalizados + Lambda, nunca EC2 direto ou VPC Peering para o AppSync em si.

---

## Pergunta 42 — Domínio: Design resilient architectures
**Resposta correta:** D) Kinesis Video Streams para captura + Rekognition Video para análise + CloudWatch para alertas + S3 para armazenamento pós-análise.

Pipeline completo especializado: ingestão em tempo real (Kinesis Video Streams), análise inteligente (Rekognition Video), monitoramento/alertas (CloudWatch) e armazenamento durável (S3) — cada serviço na função para a qual foi projetado.

**Padrão:** Monitoramento de vídeo em tempo real com detecção automática = Kinesis Video Streams + Rekognition Video + CloudWatch + S3.

---

## Pergunta 43 — Domínio: Design secure applications and architectures
**Resposta correta:** C) Políticas IAM para acesso ao ECR + AWS CloudTrail para auditoria de acesso.

IAM controla granularmente quem pode operar no ECR, e CloudTrail registra todas as chamadas de API para auditoria completa — Cognito é para autenticação de usuários finais em apps, não para controle de acesso a registries.

**Padrão:** Controle de acesso e auditoria de registries de contêiner = IAM + CloudTrail, sempre.

---

## Pergunta 44 — Domínio: Design resilient architectures
**Resposta correta:** A) OpenSearch Service dentro de uma VPC, múltiplas AZs, políticas de IAM e backups regulares para o S3.

Combinação completa: isolamento de rede (VPC), alta disponibilidade (multi-AZ), controle de acesso (IAM) e durabilidade (backups no S3) — superior a acesso público, uso exclusivo de On-Demand, ou instâncias reservadas sem flexibilidade.

**Padrão:** OpenSearch seguro, escalável e resiliente = VPC + multi-AZ + IAM + backups no S3.

---

## Pergunta 45 — Domínio: Design secure applications and architectures
**Resposta correta:** A, C, D) AWS PrivateLink (endpoint privado) + políticas IAM + autenticação AWS SigV4.

Essas três camadas combinadas garantem que apenas cargas de trabalho autenticadas (SigV4) e autorizadas (IAM) enviem métricas por um caminho privado (PrivateLink) — S3 como intermediário e CloudFront não fazem sentido para esse fluxo de métricas.

**Padrão:** Segurança de ingestão de métricas para serviços gerenciados como Prometheus = IAM + SigV4 + PrivateLink combinados.

---

## Pergunta 46 — Domínio: Design secure applications and architectures
**Resposta correta:** B) Amazon S3 como armazenamento principal + IAM roles + AWS Lake Formation com permissões granulares a nível de coluna.

Lake Formation permite segregação fina de acesso por equipe/atributo sobre dados no S3, com escalabilidade e custo-benefício superiores a instâncias EC2 isoladas, Redshift-only, ou buckets com acesso aberto.

**Padrão:** Data lake seguro e compliant multi-equipe = S3 + Lake Formation (permissões por coluna) + IAM roles.

---

## Pergunta 47 — Domínio: Design resilient architectures
**Resposta correta:** C) Amazon MSK com clusters em múltiplas AZs + Auto Scaling baseado em métricas do CloudWatch.

Múltiplas AZs garantem resiliência, e Auto Scaling por métricas absorve picos de carga sem sobreprovisionar — superior a instâncias reservadas exclusivas (sem flexibilidade) ou AZ única (sem resiliência).

**Padrão:** Streaming de dados resiliente e elástico = MSK multi-AZ + Auto Scaling via CloudWatch.

---

## Pergunta 48 — Domínio: Design cost-optimized architectures
**Resposta correta:** D) AWS Batch em VPC privada, usando instâncias Spot, com criptografia em trânsito e em repouso.

Spot reduz custos para jobs em lote tolerantes a interrupção, VPC privada isola dados sensíveis, e criptografia dupla protege dados genômicos sob compliance rigoroso — superior a Lambda (limitações de tempo/recursos) ou On-Demand exclusivo (mais caro).

**Padrão:** Processamento em lote de dados sensíveis com otimização de custo = Batch + Spot + VPC privada + criptografia completa.

---

## Pergunta 49 — Domínio: Design secure applications and architectures
**Resposta correta:** D) Signed URLs do CloudFront para restringir acesso ao conteúdo.

Signed URLs garantem que apenas usuários com URL assinada e dentro da validade acessem o conteúdo — controle granular por usuário, impossível de replicar com bucket público, políticas IAM anexadas ao CloudFront (não suportado) ou WAF/ACLs isoladamente.

**Padrão:** Conteúdo estático sensível via CDN com controle de acesso rigoroso = sempre Signed URLs do CloudFront.

---

## Pergunta 50 — Domínio: Design secure applications and architectures
**Resposta correta:** A) Federação de identidades via SAML 2.0 para SSO em múltiplas contas AWS e serviços de terceiros.

SAML 2.0 é o padrão para login único centralizado, integrando múltiplas contas AWS e sistemas externos — superior a sincronização via VPN, Direct Connect (não resolve integração de identidade) ou MFA isolado (não trata integração multi-conta).

**Padrão:** SSO centralizado e seguro multi-conta/multi-sistema = federação SAML 2.0 no IAM Identity Center.

---

## Pergunta 51 — Domínio: Design secure applications and architectures
**Resposta correta:** D) Repositórios ECR separados por ambiente + políticas de IAM baseadas em roles por repositório.

Segregação física por repositório permite controle de acesso granular por ambiente (dev/test/prod), evitando promoção acidental de imagens e mantendo governança clara — superior a política única abrangente ou repositório compartilhado com VPC endpoints.

**Padrão:** Isolamento de ambientes em registries de contêiner = repositórios separados + IAM roles específicas por repositório.

---

## Pergunta 52 — Domínio: Design secure applications and architectures
**Resposta correta:** D) Bucket S3 privado + políticas IAM restringindo acesso a usuários autenticados via Athena.

Bucket privado elimina exposição pública, e IAM garante que só usuários autorizados consultem dados via Athena — bucket público (mesmo com IAM) e acesso irrestrito comprometem a segurança fundamental.

**Padrão:** Consultas SQL seguras sobre dados no S3 = bucket privado + IAM restritivo, sempre.

---

## Pergunta 53 — Domínio: Design secure applications and architectures
**Resposta correta:** C) AWS Firewall Manager para criar, gerenciar e aplicar políticas de segurança centralizadamente entre serviços e contas.

Firewall Manager automatiza e padroniza políticas de segurança (WAF, Security Groups, DDoS) em escala organizacional, eliminando o overhead manual de configurar cada serviço/conta individualmente.

**Padrão:** Governança de segurança centralizada multi-conta/multi-serviço = sempre AWS Firewall Manager.

---

## Pergunta 54 — Domínio: Design secure applications and architectures
**Resposta correta:** B) Políticas específicas de bucket S3, execução da função Lambda e grupo de segurança/acesso do RDS, controlando cada serviço granularmente.

EventBridge não gerencia permissões diretamente entre serviços; cada recurso do fluxo (S3, Lambda, RDS) precisa de suas próprias políticas seguindo o menor privilégio, já que o EventBridge não assume roles nem propaga permissões automaticamente.

**Padrão:** Fluxo de trabalho orquestrado por EventBridge com múltiplos serviços = política específica por serviço (S3 + Lambda + RDS), nunca uma única política anexada ao EventBridge.

---

## Pergunta 55 — Domínio: Design cost-optimized architectures
**Resposta correta:** A) AWS PrivateLink para comunicação entre microserviços.

PrivateLink mantém o tráfego dentro da rede privada da AWS, reduzindo custos de transferência de dados e latência — NAT Gateway, ELB e Internet Gateway não são adequados/econômicos para comunicação interna frequente entre microserviços.

**Padrão:** Comunicação interna eficiente e econômica entre microserviços = sempre AWS PrivateLink.

---

## Pergunta 56 — Domínio: Design secure applications and architectures
**Resposta correta:** B) Logs de conexão do Client VPN armazenados no S3 com políticas de ciclo de vida para transição ao Glacier.

Logs habilitam auditoria e monitoramento essenciais para segurança; ciclo de vida com transição para Glacier otimiza custos de retenção de longo prazo — superior a autenticação via IAM role (não suportada nativamente) ou regras de segurança amplas (inseguras).

**Padrão:** Acesso remoto seguro e auditável com custo otimizado = Client VPN + logs no S3 com ciclo de vida para Glacier.

---

## Pergunta 57 — Domínio: Design cost-optimized architectures
**Resposta correta:** B) Ciclo de vida S3 Standard → Standard-IA (30 dias) → Glacier/Glacier Deep Archive.

Alinha o custo de armazenamento ao padrão real de acesso: alta disponibilidade nos primeiros 30 dias (Standard), depois transição automática para camadas mais baratas conforme o acesso diminui.

**Padrão:** Armazenamento com padrão de acesso decrescente ao longo do tempo = ciclo de vida em múltiplas fases (Standard → IA → Glacier), nunca uma única classe para todo o ciclo de vida.

---

## Pergunta 58 — Domínio: Design secure applications and architectures
**Resposta correta:** A, D) Múltiplas instâncias EC2 pequenas escaláveis horizontalmente gerenciadas pelo Data Pipeline (A) + IAM roles com permissões mínimas vinculadas ao Data Pipeline como função de serviço (D).

Escalabilidade horizontal otimiza custo/desempenho para processamento distribuído, e IAM roles com menor privilégio garantem segurança e controle de acesso — instância única grande não é elástica, e ignorar transformação de dados contraria o requisito funcional.

**Padrão:** ETL escalável e seguro com AWS Data Pipeline = escalabilidade horizontal + IAM least privilege combinados.

---

## Pergunta 59 — Domínio: Design resilient architectures
**Resposta correta:** C) Backups automatizados para S3 na região AWS + EC2 no Outposts para computação local de baixa latência.

EC2 no Outposts atende à baixa latência local; backups no S3 da região (fora do datacenter local) garantem resiliência real de DR — diferente de manter backups apenas localmente no Outposts (S3 no Outposts depende de integração com a região para durabilidade completa) ou usar EFS (indisponível no Outposts).

**Padrão:** Baixa latência local + DR robusto = Outposts para computação + backup na região AWS pública, nunca backups isolados no Outposts.

---

## Pergunta 60 — Domínio: Design cost-optimized architectures
**Resposta correta:** A, B) Ciclo de vida Standard → Glacier → Glacier Deep Archive (A) + S3 Intelligent-Tiering com arquivamento automático para Glacier (B).

Ambas as abordagens automatizam a transição de dados entre camadas de custo com base em idade/uso, equilibrando economia com disponibilidade rápida quando necessário — diferente de manter tudo em Standard (caro) ou tudo em Deep Archive (recuperação lenta demais para DR).

**Padrão:** Backup de longo prazo com acesso rápido em DR = ciclo de vida por fases OU Intelligent-Tiering, nunca uma única classe extrema (Standard ou Deep Archive exclusivo).

---

## Pergunta 61 — Domínio: Design resilient architectures
**Resposta correta:** C) Amazon EFS com EFS Replication entre duas regiões.

EFS Replication oferece replicação automática, gerenciada e nativa entre regiões, com acesso simultâneo de baixa latência — superior a VPC Peering inter-regional com NFS (não suportado nativamente/alta latência), S3+Lambda (não é sistema de arquivos em tempo real) ou EBS com replicação manual (não compartilhável nativamente).

**Padrão:** Sistema de arquivos compartilhado multi-regional e resiliente = sempre EFS com EFS Replication.

---

## Pergunta 62 — Domínio: Design secure applications and architectures
**Resposta correta:** D) Bloqueio de acesso público no S3 + política de bucket restringindo acesso exclusivamente à aplicação autorizada.

Essa combinação impede exposição pública e garante que somente a aplicação (via IAM/política de bucket) tenha acesso, seguindo o princípio do menor privilégio — permissões administrativas amplas ou acesso completo violam esse princípio.

**Padrão:** Aplicação serverless com acesso privado e controlado ao S3 = bloqueio de acesso público + política de bucket restritiva, nunca permissões amplas/root.

---

## Pergunta 63 — Domínio: Design secure applications and architectures
**Resposta correta:** C, E) VPC Endpoint tipo Gateway para S3 sem passar pela internet pública (C) + compressão e formato colunar (Parquet/ORC) antes do processamento (E).

VPC Endpoint mantém tráfego privado e reduz custos de transferência; formatos colunares comprimidos reduzem volume de dados lidos, diminuindo tempo de execução e custo do Glue — superior a scripts manuais em EC2 ou réplicas multi-região desnecessárias.

**Padrão:** ETL seguro, rápido e econômico com AWS Glue = VPC Endpoint (Gateway) + formato colunar comprimido (Parquet/ORC), sempre combinados.

---

## Pergunta 64 — Domínio: Design resilient architectures
**Resposta correta:** B) ElastiCache para Redis com Multi-AZ habilitado e failover automático.

Apenas essa configuração garante que uma réplica em outra AZ assuma automaticamente em caso de falha, sem perda de dados — Memcached não suporta replicação/failover nativo, e Redis sem Multi-AZ ou apenas com sharding não garante alta disponibilidade entre zonas.

**Padrão:** Cache resiliente a falhas de AZ sem perda de dados = sempre Redis com Multi-AZ + failover automático, nunca Memcached ou Redis single-node.

---

## Pergunta 65 — Domínio: Design resilient architectures
**Resposta correta:** B) Amazon EKS em múltiplas zonas de disponibilidade dentro da mesma região, com Load Balancer distribuindo o tráfego.

Multi-AZ dentro da mesma região oferece resiliência suficiente contra falha de zona com custo controlado — solução multi-região (Route 53) é mais cara e complexa que o necessário; single-AZ com réplicas de pods ou backups não protege contra falha total da zona.

**Padrão:** Alta disponibilidade de EKS sem custo excessivo = múltiplas AZs na mesma região + Load Balancer, reservando multi-região apenas para cenários que realmente exigem DR entre regiões.
