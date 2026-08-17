# Simulado 06 - Resumo de Serviços AWS

## Computação

1. **AWS Wavelength** — traz computação e armazenamento para a borda de redes 5G, reduzindo latência para usuários móveis. Deve ser integrado a uma VPC na região AWS mais próxima via AWS Direct Connect para acessar serviços gerenciados com segurança — nunca isolado sem essa integração.
2. **AWS Outposts** — estende a infraestrutura AWS para datacenters on-premises com EC2 local de baixa latência. Backups devem ser enviados para o Amazon S3 na região AWS pública (não apenas localmente no Outposts) para garantir DR robusto.
3. **AWS Batch (reforço)** — executa jobs em lote em escala; para dados sensíveis, deve rodar em VPC privada com instâncias Spot (custo) e criptografia em trânsito e em repouso.
4. **AWS Fargate / ECS (reforço)** — elimina gerenciamento de servidores para contêineres; ECS Anywhere estende essa orquestração para ambientes híbridos (EC2 + on-premises) com gestão centralizada via IAM.
5. **Amazon EKS** — para alta disponibilidade sem custo excessivo, distribuir o cluster em múltiplas AZs na mesma região com Load Balancer é suficiente; multi-região via Route 53 é reservado para cenários que exigem DR entre regiões.

## Armazenamento

6. **Amazon S3 Lifecycle Policies (reforço)** — automatiza transição entre classes (Standard → Standard-IA → Glacier → Glacier Deep Archive) alinhando custo ao padrão real de acesso ao longo do tempo.
7. **S3 Intelligent-Tiering** — monitora automaticamente o padrão de acesso e move objetos entre camadas, incluindo arquivamento automático para Glacier, sem necessidade de definir regras manuais de idade.
8. **Amazon EFS Replication** — replicação nativa e automática de sistemas de arquivos entre regiões, com acesso simultâneo de baixa latência; solução recomendada para armazenamento compartilhado multi-regional resiliente (superior a VPC Peering com NFS ou EBS replicado manualmente).
9. **Amazon S3 Storage Lens (reforço)** — métricas agregadas de uso do S3 em escala de organização.
10. **AWS Snowball (reforço)** — transferência física de grandes volumes de dados quando a conectividade de rede é instável ou insuficiente; controlar acesso ao dispositivo via políticas IAM.

## Banco de Dados

11. **Amazon Aurora Multi-AZ (reforço)** — distribuir sub-redes em múltiplas AZs permite failover automático de instância standby, eliminando ponto único de falha; nunca usar AZ única ou multi-região para esse propósito (aumenta latência sem necessidade).
12. **Amazon DynamoDB Global Tables (reforço)** — réplicas ativas automáticas e bidirecionais entre regiões, garantindo baixa latência e resiliência a falhas regionais sem replicação manual via Streams.
13. **Amazon DocumentDB** — para alta disponibilidade e DR, distribuir em múltiplas AZs com backups automáticos e snapshots no S3.
14. **Amazon QLDB** — banco ledger imutável, já multi-AZ nativamente; para reforçar resiliência e permitir análise sem impactar performance, exportar dados para S3 e consultar via Amazon Athena.
15. **Amazon ElastiCache para Redis** — apenas a configuração Multi-AZ com failover automático garante recuperação sem perda de dados em falha de AZ; Memcached não possui replicação/failover nativo, e Redis sem Multi-AZ (mesmo com sharding) não garante alta disponibilidade entre zonas.
16. **AWS DMS (reforço)** — para migração segura, usar múltiplas instâncias de replicação em sub-redes privadas, Multi-AZ, e criptografia em trânsito e em repouso simultaneamente.

## Rede

17. **AWS Transit Gateway** — ponto central para interconectar múltiplas VPCs e redes on-premises em diferentes regiões via rotas inter-regionais; mais escalável e econômico que VPC Peering manual, Virtual Private Gateway por VPC, ou instâncias EC2 como roteadores NAT.
18. **VPC Endpoints (Gateway e Interface) (reforço)** — mantêm tráfego privado dentro da AWS sem passar pela internet pública, reduzindo custo e aumentando segurança. Gateway Endpoint é usado para S3/DynamoDB; Interface Endpoint (via PrivateLink) para a maioria dos outros serviços (Comprehend, Translate, Step Functions, etc.).
19. **AWS PrivateLink (reforço)** — acesso privado a serviços críticos entre VPCs sem exposição à internet; recomendado tanto para comunicação entre microserviços quanto para acesso a serviços AWS gerenciados (Translate, AMP, Step Functions).
20. **AWS Systems Manager Session Manager** — gerencia instâncias EC2 em sub-redes privadas sem bastion hosts nem exposição à internet, combinado com VPC Endpoints para acesso a outros serviços.

## Segurança

21. **AWS Certificate Manager (ACM) (reforço)** — automatiza emissão, renovação e implantação de certificados SSL/TLS; nunca confundir com KMS (chaves de criptografia de dados, não certificados).
22. **AWS Shield Advanced + WAF + CloudFront (reforço)** — defesa em camadas contra DDoS (Shield Advanced) e ataques de aplicação/camada 7 (WAF), com CloudFront absorvendo tráfego na borda; Shield Advanced sozinho não substitui o WAF.
23. **SSE-KMS com rotação de chaves (reforço)** — criptografia em repouso gerenciada e auditável via CloudTrail, com rotação programável (ex.: 90 dias); superior a SSE-S3 (sem controle de chave) ou criptografia client-side com bibliotecas de terceiros.
24. **AWS CloudHSM** — HSM dedicado; para alta disponibilidade, implantar em múltiplas AZs com sincronização entre elas — nunca instância única nem armazenar chaves em EC2 Instance Store (efêmero).
25. **Amazon Detective** — correlaciona VPC Flow Logs, AWS CloudTrail e Amazon GuardDuty para investigação de atividades suspeitas; não realiza backups, scaling ou integração direta com EC2/IAM para esse fim.
26. **AWS Artifact** — portal de documentos de conformidade e auditoria (SOC, ISO, PCI DSS); não monitora em tempo real nem configura serviços automaticamente — apenas fornece evidências para validação manual.
27. **AWS Firewall Manager (reforço)** — gestão centralizada e automatizada de políticas de segurança (WAF, Security Groups, Shield) entre múltiplos serviços e contas de uma organização.
28. **AWS IAM Identity Center + SAML 2.0** — federação de identidades para SSO centralizado em múltiplas contas AWS e sistemas de terceiros; superior a MFA isolado ou sincronização via VPN para esse fim.
29. **AWS Client VPN** — para segurança e auditoria, habilitar logs de conexão armazenados no S3 com ciclo de vida para Glacier; nunca usar autenticação via IAM role (não suportada) ou regras de Security Group amplas.
30. **S3 Block Public Access + Bucket Policy restritiva (reforço)** — combinação padrão para proteger dados em aplicações serverless, seguindo o princípio do menor privilégio.

## Integração / Orquestração / Dados

31. **AWS Data Exchange + S3 + IAM** — ingestão de dados de terceiros com controle de acesso granular, sem necessidade de EC2 para armazenamento.
32. **AWS AppSync com resolvers + Lambda** — integração de múltiplas fontes de dados (RDS, DynamoDB) via resolvers personalizados que invocam Lambda; AppSync não roda dentro de uma VPC.
33. **Amazon Kinesis Video Streams + Rekognition Video + CloudWatch + S3** — pipeline completo para monitoramento de vídeo em tempo real: ingestão, análise de IA, alertas e armazenamento durável, cada serviço em sua função especializada.
34. **AWS Lake Formation + S3 (reforço)** — permissões granulares a nível de coluna sobre dados no S3, essencial para data lakes multi-equipe com requisitos de compliance.
35. **AWS Glue (reforço)** — para ETL seguro e econômico, combinar VPC Endpoint Gateway (tráfego privado ao S3) com formatos colunares comprimidos (Parquet/ORC), reduzindo volume processado e custo.
36. **Amazon Fraud Detector + Lambda + S3** — arquitetura serverless para detecção de fraude em tempo real; o serviço já possui capacidades nativas de treinamento, dispensando EC2.
37. **AWS Data Pipeline** — para ETL escalável e seguro, combinar escalabilidade horizontal (múltiplas instâncias EC2 pequenas) com IAM roles de menor privilégio vinculadas como função de serviço.
38. **Amazon Managed Service for Prometheus (AMP)** — segurança de ingestão de métricas exige três camadas combinadas: PrivateLink (endpoint privado), IAM (autorização) e SigV4 (autenticação).
39. **Amazon MSK (reforço)** — streaming resiliente e elástico via clusters multi-AZ + Auto Scaling baseado em métricas do CloudWatch.
40. **Amazon Kendra** — busca segura em múltiplos buckets S3 via IAM Role com menor privilégio + políticas de bucket restritivas; não requer VPC Endpoints ou ACLs adicionais.

## Governança / Custos / Operações

41. **AWS Config + Lambda (triggers)** — resposta automatizada em tempo real a mudanças de configuração indesejadas; padrão também aplicado para disparar avaliações automatizadas do AWS Well-Architected Tool.
42. **AWS Organizations: OUs + SCPs (reforço)** — estrutura de governança multi-conta centralizada, superior a estrutura flat ou dependência exclusiva de IAM.
43. **AWS Cost Explorer + AWS Budgets** — combinação padrão de FinOps: Cost Explorer para análise histórica de custos, Budgets para alertas proativos de orçamento.
44. **AWS License Manager** — monitoramento de uso de licenças em todas as regiões com alertas automáticos, garantindo conformidade e controle centralizado global.
45. **AWS X-Ray** — o daemon instalado localmente em cada instância EC2 é o componente nativo para rastreamento distribuído com mínimo impacto de performance; não deve ser substituído por CloudWatch nem enviar dados diretamente ao S3.
46. **Amazon ECR (reforço)** — repositórios separados por ambiente (dev/test/prod) com IAM roles específicas por repositório é o padrão para isolamento e controle de custo/segurança.

### Padrões recorrentes do simulado

- **VPC Endpoint / PrivateLink como resposta padrão de segurança de rede**: sempre que o requisito for "acesso privado sem passar pela internet pública" a um serviço AWS gerenciado (Comprehend, Translate, S3, AMP, Step Functions, microserviços entre si), a resposta é VPC Endpoint (Gateway para S3/DynamoDB, Interface/PrivateLink para os demais) — nunca NAT Gateway, Internet Gateway ou VPC Peering para esse fim.
- **Multi-AZ dentro da região vs. multi-região**: para failover automático e alta disponibilidade padrão, a resposta é sempre múltiplas AZs na mesma região (Aurora, EKS, ElastiCache, DocumentDB, MSK); multi-região é reservado para cenários que exigem DR geográfico explícito, sendo mais caro e complexo que o necessário na maioria dos casos.
- **IAM roles com menor privilégio como controle de acesso universal**: em praticamente toda questão de segurança (Lambda, Kendra, ECR, Data Pipeline, Fraud Detector, AMP), a resposta correta combina IAM roles específicas e restritas em vez de permissões administrativas amplas, usuários compartilhados ou acesso "full access".
- **Serviços nativos de backup/snapshot em vez de soluções customizadas**: para DR e backup (VMware Cloud on AWS, DocumentDB, DynamoDB, EFS), sempre preferir o mecanismo nativo do serviço (snapshot, replication, Global Tables) integrado ao S3, em vez de soluções manuais em EC2/EBS.
- **Automação de resposta (triggers/Lambda) em vez de processos manuais**: AWS Config, Well-Architected Tool e detecção de fraude seguem o mesmo padrão — a resposta certa é sempre a automação orientada a evento (triggers → Lambda) e nunca revisões manuais periódicas.
- **Signed URLs do CloudFront para conteúdo sensível**: controle de acesso granular por usuário a conteúdo estático distribuído via CDN é sempre resolvido com Signed URLs, nunca com bucket público, IAM anexado ao CloudFront ou apenas WAF/ACLs.
- **Ciclo de vida S3 em fases vs. Intelligent-Tiering**: ambas as abordagens (regras de lifecycle por idade ou Intelligent-Tiering automático) são aceitas como respostas corretas para otimizar custo de armazenamento de longo prazo mantendo acesso rápido quando necessário — nunca uma única classe extrema (só Standard ou só Deep Archive).
