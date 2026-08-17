# Simulado 05 - AWS Solutions Architect Associate (SAA-C03) - Respostas e Explicações

## 📋 Gabarito

| Pergunta | Resposta | Pergunta | Resposta | Pergunta | Resposta |
|---|---|---|---|---|---|
| 1 | D | 23 | D | 45 | B |
| 2 | A | 24 | D | 46 | A |
| 3 | C | 25 | C | 47 | C |
| 4 | A | 26 | A, D | 48 | C |
| 5 | B | 27 | D | 49 | C |
| 6 | D | 28 | C | 50 | C |
| 7 | C | 29 | D | 51 | D |
| 8 | A | 30 | C | 52 | D |
| 9 | B | 31 | A, B | 53 | B |
| 10 | E | 32 | B, D, F | 54 | A, C |
| 11 | C | 33 | B | 55 | D |
| 12 | A | 34 | A | 56 | A, E |
| 13 | B | 35 | C | 57 | A, E |
| 14 | D | 36 | B | 58 | A |
| 15 | D | 37 | C, D | 59 | C |
| 16 | B | 38 | C | 60 | B |
| 17 | A | 39 | C | 61 | C |
| 18 | C, D | 40 | A | 62 | C |
| 19 | C | 41 | D | 63 | B |
| 20 | B | 42 | C, D | 64 | A, C |
| 21 | A | 43 | D | 65 | B |
| 22 | A | 44 | A | | |

---

## Pergunta 1 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** D) AWS Global Accelerator + NLB + EC2 em ASG

Tráfego UDP com baixíssima latência e IPs estáticos é o cenário clássico do Global Accelerator (usa a rede global da AWS, não a internet pública) combinado com um NLB (camada 4, suporta UDP). CloudFront e API Gateway operam em HTTP/HTTPS (camada 7), não suportam UDP. Route 53 com ALB também não suporta UDP nem oferece IPs estáticos.

**Glossário:** AWS Global Accelerator — serviço de rede que usa a backbone global da AWS para rotear tráfego com IPs estáticos anycast. NLB — Network Load Balancer, opera na camada 4 (TCP/UDP).

**Explicação geral:** Para UDP + IP estático + menor latência, a combinação é sempre Global Accelerator + NLB.

**Aplicação na vida real:** Jogos multiplayer em tempo real, VoIP e streaming usam essa combinação para minimizar latência global.

---

## Pergunta 2 — Domínio: Design de arquiteturas com otimização de custos
**Resposta correta:** A) Aurora MySQL + AMI + launch template + ASG com Spot Fleet + ALB

Aurora resolve a degradação do banco de dados, e Auto Scaling com Spot Fleet resolve a escalabilidade de forma econômica para uma carga de tráfego web variável e tolerante a interrupções.

**Glossário:** Spot Fleet — grupo de instâncias Spot gerenciado para otimizar custo. Launch template — modelo reutilizável de configuração de instância EC2.

**Explicação geral:** RDS MySQL sem escalabilidade automática (opções B e C) não resolve o problema de picos de tráfego.

**Aplicação na vida real:** Sites de baixo orçamento com tráfego variável usam Spot Fleet atrás de ALB para reduzir custo de computação.

---

## Pergunta 3 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** C) S3 Object Lock no modo Compliance com retenção de 365 dias

Compliance Mode impede que qualquer usuário, incluindo a conta raiz, exclua ou sobrescreva objetos durante o período de retenção — essencial para dados regulatórios de ensaios médicos. Governance Mode (opção A) pode ser contornado por usuários com permissões especiais.

**Glossário:** S3 Object Lock — recurso WORM (write-once-read-many) do S3. Compliance Mode vs Governance Mode — Compliance é imutável mesmo para a raiz; Governance permite exceções com permissão especial.

**Explicação geral:** Sempre que o enunciado exigir imutabilidade absoluta (nem administradores podem alterar), a resposta é Compliance Mode.

**Aplicação na vida real:** Setores regulados (saúde, finanças) usam Compliance Mode para atender exigências legais de retenção de dados.

---

## Pergunta 4 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** A) AWS Fargate + Amazon ECS + Service Auto Scaling + ALB

Aplicação já conteinerizada migra com mínimo esforço para ECS/Fargate (sem gerenciar servidores), com escalabilidade automática via Service Auto Scaling e distribuição via ALB.

**Glossário:** AWS Fargate — mecanismo de execução de contêineres serverless. Service Auto Scaling do ECS — ajusta o número de tasks conforme a demanda.

**Explicação geral:** Reescrever para Lambda (B) ou usar HPC (C) contraria o requisito de "mínimo esforço de desenvolvimento".

**Aplicação na vida real:** Migração de aplicações conteinerizadas locais para ECS/Fargate é um padrão comum de modernização.

---

## Pergunta 5 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** B) AWS WAF em ambas as regiões com ACLs web associadas ao estágio da API

WAF é o serviço específico para proteção contra injeção de SQL e XSS via regras de filtragem de camada 7. Shield e Shield Advanced protegem contra DDoS, não contra injeção de código.

**Glossário:** AWS WAF — firewall de aplicação web com regras gerenciadas contra OWASP Top 10. Firewall Manager — gerenciamento centralizado de WAF/Shield entre contas, não usado aqui pois é single-account.

**Explicação geral:** SQLi/XSS = WAF. DDoS = Shield/Shield Advanced. Gestão centralizada multi-conta = Firewall Manager.

**Aplicação na vida real:** APIs REST expostas publicamente usam WAF Web ACLs para bloquear payloads maliciosos antes de chegarem à aplicação.

---

## Pergunta 6 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** D) EC2 ASG multi-AZ + RDS Multi-AZ

RDS Multi-AZ fornece failover automático e replicação síncrona, eliminando o ponto único de falha causado por uma queda de energia. As demais opções mantêm single points of failure (AZ única, EBS Multi-Attach sem failover automático).

**Glossário:** RDS Multi-AZ — réplica síncrona em standby em outra AZ com failover automático.

**Explicação geral:** Perda de dados por falha física = sempre apontar para Multi-AZ com failover automático, não réplicas de leitura (que são assíncronas).

**Aplicação na vida real:** Bancos de dados de produção críticos sempre usam RDS Multi-AZ para eliminar downtime em falhas de infraestrutura.

---

## Pergunta 7 — Domínio: Design de arquiteturas com otimização de custos
**Resposta correta:** C) Lifecycle: Standard por 2 anos, depois Glacier Deep Archive

Mantém disponibilidade rápida nos primeiros 2 anos (Standard) e minimiza custo depois (Deep Archive) para os 23 anos restantes, atendendo exatamente ao requisito.

**Glossário:** S3 Glacier Deep Archive — classe de armazenamento mais barata, recuperação em até 12h.

**Explicação geral:** Regra de ciclo de vida com transição direta Standard → Deep Archive é o menor custo quando o padrão de acesso é bem definido por tempo.

**Aplicação na vida real:** Arquivos regulatórios de longuíssimo prazo (auditoria, jurídico) usam esse padrão de duas fases.

---

## Pergunta 8 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** A) Observabilidade intercontas do CloudWatch + CloudFormation template em cada conta

É a solução nativa da AWS para observabilidade centralizada (CloudWatch cross-account observability), com implantação padronizada via CloudFormation, sem necessidade de gerenciar usuários IAM por conta.

**Glossário:** CloudWatch cross-account observability — permite que uma conta de monitoramento visualize métricas/logs de contas-membro vinculadas.

**Explicação geral:** Usuários IAM por conta (B, C) geram overhead operacional alto; SCPs (D) não concedem acesso, apenas restringem.

**Aplicação na vida real:** Organizações multi-conta centralizam observabilidade em uma conta dedicada de monitoramento.

---

## Pergunta 9 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** B) Amazon ElastiCache na frente do banco de dados

Cache de leitura reduz a carga no RDS sem exigir alterações estruturais grandes na aplicação, atendendo ao requisito de "minimizar alterações na arquitetura".

**Glossário:** RDS Proxy — pool de conexões, ajuda em picos de conexões, não em volume de leitura.

**Explicação geral:** Gargalo de leitura + mínima alteração de arquitetura = ElastiCache. Migração de banco (C) ou plataforma (D) tem esforço muito maior.

**Aplicação na vida real:** Aplicações de leaderboard/gaming usam ElastiCache para acelerar consultas de leitura intensas.

---

## Pergunta 10 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** E) DynamoDB com auto scaling + PITR + Streams

PITR garante RPO baixo com granularidade de segundos (menor que 5h exigido), Streams captura mudanças para auditoria, e auto scaling lida com a variação de carga.

**Glossário:** PITR (Point-in-Time Recovery) — recuperação para qualquer segundo nos últimos 35 dias. DynamoDB Streams — captura ordenada de alterações de itens.

**Explicação geral:** Backups sob demanda (D) não garantem RPO < 5h automaticamente; PITR sim.

**Aplicação na vida real:** Aplicações NoSQL com exigências de auditoria e recuperação usam PITR + Streams como padrão.

---

## Pergunta 11 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** C) AWS KMS para proteger as chaves de criptografia

KMS é o serviço gerenciado para criação, armazenamento e uso de chaves de criptografia com baixa sobrecarga operacional. ACM é para certificados TLS, não chaves de criptografia de dados genéricas.

**Glossário:** AWS KMS — Key Management Service, gerencia chaves simétricas/assimétricas com integração nativa a outros serviços AWS.

**Explicação geral:** "Infraestrutura escalável de gerenciamento de chaves" = KMS, sempre.

**Aplicação na vida real:** Toda criptografia de dados em repouso na AWS (S3, EBS, RDS) integra-se ao KMS.

---

## Pergunta 12 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** A) Origin Access Identity (OAI) + política de bucket restrita à OAI

OAI é o mecanismo padrão para garantir que o S3 só seja acessado via CloudFront, bloqueando acesso direto por URL do bucket.

**Glossário:** OAI (Origin Access Identity) — identidade especial do CloudFront usada para autenticar-se no S3. (Nota: hoje a AWS recomenda OAC — Origin Access Control — como evolução do OAI.)

**Explicação geral:** Restringir S3 exclusivamente via CloudFront = sempre OAI/OAC + bucket policy.

**Aplicação na vida real:** Distribuição de conteúdo protegido (mídia paga, documentos privados) usa OAI para evitar bypass do CDN.

---

## Pergunta 13 — Domínio: Design de arquiteturas com otimização de custos
**Resposta correta:** B) Dispositivos AWS Snowball + lifecycle para Glacier Deep Archive

700 TB em 500 Mbps levaria muito mais de um mês pela internet (cálculo: 700TB/500Mbps ≈ 130+ dias), tornando o Snowball a opção viável e mais barata. DataSync e Direct Connect via link de 500Mbps não atendem ao prazo de 1 mês.

**Glossário:** AWS Snowball — dispositivo físico de transferência de dados em massa offline.

**Explicação geral:** Grandes volumes + prazo curto + link limitado = Snowball (regra do "AWS Snowball Calculator": se a transferência pela rede levar mais de ~1 semana, considere Snowball).

**Aplicação na vida real:** Migrações de data center de centenas de TB/PB usam Snowball para evitar meses de transferência de rede.

---

## Pergunta 14 — Domínio: Design de arquiteturas com excelência operacional
**Resposta correta:** D) S3 Storage Lens

Storage Lens fornece métricas detalhadas sobre uso do S3, incluindo uploads multipartes incompletos, agregadas por conta, região e organização — exatamente o requisito.

**Glossário:** S3 Storage Lens — ferramenta de análise e visibilidade de uso e atividade do S3 em escala de organização.

**Explicação geral:** Relatórios agregados multi-conta/região sobre uso do S3 = Storage Lens, não Config (que é para compliance de configuração) nem SCP (que só restringe).

**Aplicação na vida real:** Empresas com dezenas de contas AWS usam Storage Lens para governança de custo e otimização de armazenamento.

---

## Pergunta 15 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** D) Bucket S3 com hospedagem de site estático

Site sem conteúdo dinâmico, atualizado poucas vezes ao ano = candidato perfeito para hospedagem estática no S3: sem patches, altamente escalável, baixíssimo custo e esforço operacional.

**Glossário:** S3 Static Website Hosting — serve arquivos HTML/CSS/JS diretamente do bucket como um site.

**Explicação geral:** Conteúdo estático e infrequente = S3 estático. EC2/ALB (C) é overkill operacional para esse caso.

**Aplicação na vida real:** Sites institucionais, landing pages e documentação estática são comumente hospedados em S3 + CloudFront.

---

## Pergunta 16 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** B) AWS Global Accelerator com grupos de endpoints nas duas regiões, usando os NLBs como endpoints

Global Accelerator otimiza o roteamento de tráfego global através da rede AWS, direcionando ao ponto de entrada ótimo e reduzindo latência — ideal para dois NLBs em regiões diferentes.

**Glossário:** Endpoint group — conjunto de recursos (NLB/ALB/EC2) associados a uma região no Global Accelerator.

**Explicação geral:** Route 53 latency routing (A) funciona, mas Global Accelerator oferece melhor desempenho de rede por usar a backbone AWS em vez da internet pública.

**Aplicação na vida real:** Serviços de DNS/gaming globais usam Global Accelerator para reduzir latência entre regiões.

---

## Pergunta 17 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** A) Object Lock ativado + versionamento + Legal Hold + permissões IAM específicas para exclusão

Legal Hold bloqueia exclusão/alteração indefinidamente até removido explicitamente, e IAM controla quem pode gerenciar isso — atendendo à necessidade de decisão posterior sobre quando liberar os objetos.

**Glossário:** Legal Hold — trava de objeto S3 sem data de expiração definida, removível apenas por usuário com permissão s3:PutObjectLegalHold.

**Explicação geral:** "Inalterável até decisão futura" (sem prazo fixo) = Legal Hold, diferente de retention period (D) que tem prazo definido.

**Aplicação na vida real:** Processos judiciais e investigações usam Legal Hold para preservar evidências sem prazo predefinido.

---

## Pergunta 18 — Domínio: Design de arquiteturas com otimização de custos
**Resposta correta:** C, D) Compute Savings Plan de 1 ano para interface/API + Spot Instances para ingestão de dados

Carga previsível e consistente (interface/API) = Savings Plan. Carga esporádica e tolerante a interrupção (ingestão) = Spot, a opção mais barata para esse perfil.

**Glossário:** Compute Savings Plan — desconto flexível aplicável a EC2, Fargate e Lambda, mais flexível que EC2 Instance Savings Plan.

**Explicação geral:** Compute Savings Plan é preferível ao EC2 Instance Savings Plan (A) quando a carga abrange Fargate e Lambda além de EC2.

**Aplicação na vida real:** Arquiteturas híbridas (EC2 + Fargate + Lambda) usam Compute Savings Plans para cobrir múltiplos serviços com um único compromisso.

---

## Pergunta 19 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** C) Armazenar pedido no banco + fila FIFO do SQS + serviço de pagamento consome e exclui a mensagem

Fila FIFO garante processamento exatamente uma vez e em ordem, prevenindo duplicação de pedidos causada por timeouts e reenvios.

**Glossário:** SQS FIFO — First-In-First-Out, garante ordem e deduplicação (via message deduplication ID).

**Explicação geral:** Prevenção de duplicação de eventos críticos (pedidos, pagamentos) = sempre SQS FIFO.

**Aplicação na vida real:** Sistemas de checkout de e-commerce usam FIFO para evitar cobranças duplicadas.

---

## Pergunta 20 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** B) Aurora Multi-AZ + Aurora Auto Scaling com Aurora Replicas

Aurora escala automaticamente réplicas de leitura conforme a demanda, mantendo alta disponibilidade multi-AZ — ideal para cargas de leitura imprevisíveis com necessidade de HA.

**Glossário:** Aurora Auto Scaling — adiciona/remove Aurora Replicas automaticamente com base em métricas de utilização.

**Explicação geral:** RDS single-AZ com réplica manual (A) não escala automaticamente nem garante HA sem intervenção.

**Aplicação na vida real:** Aplicações de e-commerce com tráfego de leitura variável usam Aurora Auto Scaling para absorver picos sazonais.

---

## Pergunta 21 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** A) Configurar e-mails da conta raiz como listas de distribuição + contatos alternativos no Organizations

Listas de distribuição garantem que múltiplos administradores recebam notificações críticas, e contatos alternativos (billing, operations, security) ampliam a cobertura sem expor a conta raiz a todos os usuários.

**Glossário:** Contatos alternativos da conta AWS — contatos de billing, operações e segurança configuráveis por conta, recebem notificações específicas.

**Explicação geral:** Nunca compartilhar/encaminhar a caixa de e-mail raiz para todos (B) — prática de segurança recomendada é lista de distribuição restrita + contatos alternativos.

**Aplicação na vida real:** Empresas com múltiplas contas AWS usam listas de distribuição de e-mail dedicadas para a conta raiz de cada conta.

---

## Pergunta 22 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** A) SSE-KMS com CMK e rotação automática

SSE-KMS permite auditoria via CloudTrail do uso das chaves e suporta rotação automática anual das CMKs gerenciadas pelo cliente, atendendo aos dois requisitos com menor esforço.

**Glossário:** SSE-KMS — Server-Side Encryption com chaves do KMS. CMK — Customer Master Key.

**Explicação geral:** Rotação automática anual + auditoria de uso = SSE-KMS, nunca SSE-S3 (sem controle de chave) ou SSE-C (chave gerenciada pelo cliente fora da AWS).

**Aplicação na vida real:** Dados sensíveis regulados sempre usam SSE-KMS pela trilha de auditoria completa.

---

## Pergunta 23 — Domínio: Design de arquiteturas com otimização de custos
**Resposta correta:** D) Instâncias EC2 Spot

Trabalho tolerante a interrupções e sem restrição de tempo real = caso de uso ideal para Spot, com até 90% de economia comparado a On-Demand.

**Glossário:** EC2 Spot Instances — capacidade ociosa da AWS vendida com desconto, sujeita a interrupção com aviso de 2 minutos.

**Explicação geral:** "Pode ser interrompido a qualquer momento sem impacto negativo" é a frase-chave que sempre aponta para Spot.

**Aplicação na vida real:** Processamento em lote, renderização e treinamento de ML usam Spot para reduzir custos massivamente.

---

## Pergunta 24 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** D) Política de rastreamento de destino (target tracking) em 40% de CPU

Target tracking ajusta a capacidade dinamicamente para manter a métrica alvo (CPU 40%), sem necessidade de gerenciamento manual de alarmes/thresholds.

**Glossário:** Target Tracking Scaling — política que ajusta automaticamente a capacidade para manter uma métrica específica próxima do valor alvo.

**Explicação geral:** Manter uma métrica constante em um valor-alvo = sempre target tracking, mais simples que simple scaling (que exige configuração manual de alarmes).

**Aplicação na vida real:** Aplicações web com padrão de utilização de CPU previsível usam target tracking para otimizar custo/desempenho automaticamente.

---

## Pergunta 25 — Domínio: Design de arquiteturas com otimização de custos
**Resposta correta:** C) Instâncias Spot em grupo de Auto Scaling do EC2

Aplicativos sem estado tolerantes a interrupção = Spot. Entre EC2 ASG e EKS managed node group, ambos suportam Spot, mas como não há indicação de necessidade de Kubernetes, a resposta mais direta é EC2 ASG com Spot (menor complexidade operacional).

**Glossário:** EKS Managed Node Group — grupo de nós Kubernetes gerenciado pela AWS.

**Explicação geral:** Minimizar custo + tolerância a interrupção = Spot; minimizar complexidade sem exigência de Kubernetes = EC2 ASG puro.

**Aplicação na vida real:** Cargas stateless em contêineres usam Spot tanto em ECS/EC2 ASG quanto em EKS, dependendo da stack de orquestração já adotada.

---

## Pergunta 26 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** A, D) Servidor de replicação do AWS DMS + tarefa de replicação contínua

DMS com replicação contínua (CDC - Change Data Capture) mantém o banco de dados de origem online e sincronizado durante toda a migração, sem downtime significativo.

**Glossário:** AWS DMS — Database Migration Service. CDC (Change Data Capture) — captura mudanças em tempo real do banco de origem durante a migração.

**Explicação geral:** Migração sem downtime = DMS com tarefa de replicação contínua (CDC), não apenas backup único (B) que não mantém sincronização contínua.

**Aplicação na vida real:** Migrações de bancos de produção para Aurora usam DMS com CDC para minimizar janelas de manutenção.

---

## Pergunta 27 — Domínio: Design de arquiteturas com excelência operacional
**Resposta correta:** D) Replicação S3 entre buckets + EventBridge com regra ObjectCreated + Lambda e SageMaker Pipelines como destinos

Replicação S3 nativa elimina a necessidade de Lambda para copiar arquivos, e o EventBridge permite múltiplos destinos (Lambda e SageMaker Pipelines) a partir de uma única regra, reduzindo overhead operacional.

**Glossário:** S3 Replication — cópia automática de objetos entre buckets (mesma região ou cross-region). EventBridge — permite roteamento de eventos para múltiplos destinos/serviços simultaneamente.

**Explicação geral:** Notificações de evento S3 tradicionais (A) suportam menos tipos de destino que EventBridge, que integra nativamente com SageMaker Pipelines.

**Aplicação na vida real:** Pipelines de dados para ML usam replicação S3 + EventBridge para orquestrar múltiplos consumidores de forma desacoplada.

---

## Pergunta 28 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** C) Amazon S3

Repositório de 800TB de documentos com escalabilidade automática e custo eficiente = S3, que escala de forma praticamente ilimitada sem provisionamento prévio, ao contrário de EFS/EBS que têm custos mais altos para esse volume.

**Glossário:** Amazon S3 — armazenamento de objetos com escalabilidade virtualmente ilimitada.

**Explicação geral:** Grandes volumes de documentos, acesso via aplicação, custo-benefício = S3 é quase sempre a resposta padrão frente a EFS/EBS.

**Aplicação na vida real:** Repositórios documentais de grande escala (jurídico, mídia, arquivos) usam S3 como camada de armazenamento primária.

---

## Pergunta 29 — Domínio: Design de arquiteturas com otimização de custos
**Resposta correta:** D) AWS Lambda acionado por evento do S3

Processamento orientado a evento, de baixo custo e sem gerenciamento de servidores = Lambda com trigger de S3, ideal para picos irregulares de logs.

**Glossário:** S3 Event Notification — aciona Lambda automaticamente quando um objeto é criado/modificado no bucket.

**Explicação geral:** Processamento event-driven de baixo volume/esporádico = Lambda, quase sempre mais barato que EC2/Fargate para essa carga.

**Aplicação na vida real:** Pipelines de análise de logs usam Lambda com trigger S3 para processamento sob demanda sem infraestrutura ociosa.

---

## Pergunta 30 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** C) Grupo de colocação de cluster (cluster placement group)

Cluster placement groups posicionam instâncias fisicamente próximas na mesma AZ, otimizando latência de rede e throughput entre nós — essencial para HPC fortemente acoplado.

**Glossário:** Cluster Placement Group — agrupamento de instâncias em baixa latência e alto throughput dentro de uma única AZ.

**Explicação geral:** HPC com comunicação intensa entre nós = cluster placement group, sempre.

**Aplicação na vida real:** Simulações científicas, renderização distribuída e modelagem financeira usam cluster placement groups.

---

## Pergunta 31 — Domínio: Design de arquiteturas com excelência operacional
**Resposta correta:** A, B) Kinesis Data Firehose com CloudWatch Logs como origem e OpenSearch como destino + subscription filter direto do CloudWatch Logs para OpenSearch

Ambas as abordagens (Firehose ou subscription filter direto) entregam logs quase em tempo real ao OpenSearch com baixo esforço operacional, sem necessidade de código customizado como Lambda (C) ou agentes adicionais (D).

**Glossário:** CloudWatch Logs Subscription Filter — encaminha logs em tempo real para um destino (Kinesis, Lambda, Firehose, OpenSearch).

**Explicação geral:** Ingestão de logs quase em tempo real para OpenSearch = subscription filter direto ou via Firehose; Lambda customizado adiciona complexidade desnecessária.

**Aplicação na vida real:** SOCs e times de observabilidade usam subscription filters para centralizar logs no OpenSearch para análise em tempo real.

---

## Pergunta 32 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** B, D, F) VPCs sem gateways de internet + SGs/NACLs bloqueando saída + SCPs restringindo região (B); SCPs impedindo criação de IGW + negando outras regiões (D); AWS Config detectando IGWs/recursos fora da região (F)

Essa combinação implementa prevenção (arquitetura sem IGW, SCPs restritivas) e detecção (Config) de não conformidade, atendendo aos requisitos de residência de dados e restrição de acesso à internet.

**Glossário:** SCP (Service Control Policy) — política que define permissões máximas em contas de uma organização. AWS Config managed rules — regras que avaliam continuamente a conformidade de recursos.

**Explicação geral:** Restrição de região e bloqueio de internet exigem camadas: prevenção estrutural (sem IGW) + prevenção via política (SCP) + detecção contínua (Config). WAF e Route 53 (A, E) não controlam infraestrutura de rede nem regiões de conta.

**Aplicação na vida real:** Requisitos de soberania de dados (ex.: Japão, UE) usam essa combinação de camadas de controle preventivo e detectivo.

---

## Pergunta 33 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** B) CMK no KMS + função da instância EC2 usa a chave + dados armazenados no S3

KMS fornece criptografia/descriptografia gerenciada e altamente disponível, integrada nativamente à IAM role da instância, com o S3 como armazenamento altamente disponível — atendendo tudo com mínimo esforço operacional.

**Glossário:** CMK (Customer Master Key) — chave mestra gerenciada pelo cliente no KMS.

**Explicação geral:** Nunca reinventar criptografia com bibliotecas customizadas em Lambda (A) quando o KMS resolve nativamente com menos esforço.

**Aplicação na vida real:** Aplicações conteinerizadas que lidam com certificados/segredos usam KMS + IAM roles para acesso seguro e auditável.

---

## Pergunta 34 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** A) Amazon ECS com Spot em grupo de Auto Scaling do EC2

Para aplicativos sem estado tolerantes a interrupção, ECS com Spot é a opção mais direta e econômica quando a orquestração já é baseada em ECS.

**Glossário:** ECS EC2 Launch Type — ECS executando em instâncias EC2 gerenciadas pelo cliente (permite uso de Spot).

**Explicação geral:** Padrão repetido no simulado: aplicativo stateless + tolerante a interrupção = Spot, na plataforma de orquestração adequada ao contexto (ECS aqui, EKS em outras questões).

**Aplicação na vida real:** Times que já usam ECS priorizam manter a mesma stack e apenas trocar o tipo de capacidade para Spot.

---

## Pergunta 35 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** C) Migrar relatórios mensais para uma Réplica do Aurora

Direcionar a carga de leitura pesada (relatórios) para uma réplica separada evita impacto na instância primária, sem custo de redesenhar a arquitetura para Redshift.

**Glossário:** Aurora Replica — réplica de leitura do cluster Aurora, usada para offload de consultas.

**Explicação geral:** Picos de leitura em relatórios periódicos = sempre direcionar para réplicas de leitura antes de considerar upgrade de instância ou DW completo.

**Aplicação na vida real:** Relatórios mensais/BI são comumente isolados em réplicas dedicadas para não afetar a carga transacional.

---

## Pergunta 36 — Domínio: Design de arquiteturas com otimização de custos
**Resposta correta:** B) 2 instâncias Reserved para o mínimo + até 3 Spot para picos + RDS Reserved DB Instance

Cobre a carga base garantida com Reserved (desconto por compromisso) e usa Spot para a capacidade variável adicional, maximizando economia. RDS sempre ligado = Reserved DB Instance é o mais econômico.

**Glossário:** Reserved Instance — desconto por compromisso de uso (1 ou 3 anos) para carga previsível/constante.

**Explicação geral:** Combinação carga-base-Reserved + pico-Spot é o padrão de menor custo quando parte da carga é constante e parte é variável e tolerante a interrupção.

**Aplicação na vida real:** Aplicações com sazonalidade (comércio, eventos) usam esse mix de Reserved + Spot para equilibrar custo e disponibilidade.

---

## Pergunta 37 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** C, D) Três gateways NAT, um por sub-rede pública em cada AZ + tabela de roteamento privada por AZ apontando para o NAT da própria AZ

Um NAT Gateway (ou NAT Instance) por AZ evita ponto único de falha entre zonas e mantém tráfego de saída dentro da mesma AZ, reduzindo custos de transferência cross-AZ. As opções C e D representam duas soluções equivalentes (usando NAT Gateway ou NAT Instance) igualmente corretas para o exercício.

**Glossário:** NAT Gateway — serviço gerenciado da AWS para tradução de endereço de rede permitindo saída à internet a partir de sub-redes privadas. Egress-only internet gateway — usado apenas para IPv6, não IPv4.

**Explicação geral:** Alta disponibilidade multi-AZ para NAT = um NAT por AZ, nunca um único NAT compartilhado (ponto único de falha).

**Aplicação na vida real:** VPCs de produção em múltiplas AZs sempre implantam um NAT Gateway por AZ para resiliência.

---

## Pergunta 38 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** C) Amazon CloudFront conectando os buckets S3 aos servidores de borda

CloudFront é o serviço de CDN que fornece cache de conteúdo próximo aos usuários globais, reduzindo latência de acesso a partir do S3.

**Glossário:** CloudFront — rede de distribuição de conteúdo (CDN) da AWS com pontos de presença (edge locations) globais.

**Explicação geral:** Entrega rápida de conteúdo global armazenado em cache = CloudFront, sempre, quando a origem é S3.

**Aplicação na vida real:** Distribuição de mídia (imagens, vídeos, downloads) para audiência global usa CloudFront + S3 como padrão.

---

## Pergunta 39 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** C) Fila SQS como destino de fallback do SNS + Lambda consome da fila

Um destino de fallback do SNS garante que mensagens não entregues por falha de conectividade fiquem retidas na fila SQS até serem processadas, eliminando a necessidade de reprocessamento manual.

**Glossário:** SNS Dead-Letter/Fallback destination — destino configurado no SNS para reter mensagens após falhas repetidas de entrega.

**Explicação geral:** Garantir processamento eventual mesmo com falhas transitórias = adicionar fila SQS como buffer/fallback entre SNS e o consumidor.

**Aplicação na vida real:** Pipelines de ingestão de dados resilientes sempre usam SQS como buffer de segurança para eventos que podem falhar temporariamente.

---

## Pergunta 40 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** A) Fila FIFO do SQS + Lambda para processar mensagens

Ordem exata + baixa sobrecarga operacional = SQS FIFO, que garante ordenação estrita e é totalmente gerenciado, ao contrário de arranjos com SNS que não garantem ordem de forma nativa.

**Glossário:** SQS FIFO — garante ordem First-In-First-Out estrita por grupo de mensagens.

**Explicação geral:** Requisito de ordem exata = sempre SQS FIFO, nunca fila padrão (sem garantia de ordem) nem SNS puro.

**Aplicação na vida real:** Sistemas de eventos financeiros e de auditoria dependem de ordem estrita processada via SQS FIFO.

---

## Pergunta 41 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** D) Network Load Balancer (NLB) anexado ao grupo de Auto Scaling

NLB opera na camada 4 e suporta tráfego UDP nativamente, sendo a única opção entre as listadas capaz de balancear pacotes UDP.

**Glossário:** NLB — Network Load Balancer, suporta TCP, UDP e TLS.

**Explicação geral:** UDP em jogos/streaming = NLB, nunca ALB (somente HTTP/HTTPS).

**Aplicação na vida real:** Servidores de jogos multiplayer usam NLB para escalar tráfego UDP horizontalmente.

---

## Pergunta 42 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** C, D) Upload direto do navegador para o S3 via URL pré-assinada + Notificação de evento S3 aciona Lambda para redimensionar

Elimina o servidor web como intermediário no upload (reduzindo acoplamento e latência) e processa o redimensionamento de forma assíncrona e desacoplada via evento S3 + Lambda.

**Glossário:** Presigned URL — URL temporária que concede acesso direto e limitado a um objeto/ação no S3 sem expor credenciais.

**Explicação geral:** Reduzir acoplamento em uploads = sempre pre-signed URL (bypass do servidor de aplicação) + processamento assíncrono orientado a evento.

**Aplicação na vida real:** Aplicações de redes sociais e compartilhamento de mídia usam upload direto ao S3 com pre-signed URLs para escalar sem sobrecarregar servidores.

---

## Pergunta 43 — Domínio: Design de arquiteturas com excelência operacional
**Resposta correta:** D) Usar Job Bookmarks do AWS Glue

Job Bookmarks rastreiam quais dados já foram processados em execuções anteriores, evitando reprocessamento de dados antigos em execuções incrementais subsequentes.

**Glossário:** AWS Glue Job Bookmarks — mecanismo que mantém o estado de processamento entre execuções de um job ETL.

**Explicação geral:** Processamento incremental sem reprocessar dados antigos = sempre Job Bookmarks no Glue.

**Aplicação na vida real:** ETLs diários que ingerem apenas dados novos usam Job Bookmarks para evitar duplicação e reduzir custo de processamento.

---

## Pergunta 44 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** A) Notificação de evento RDS → tópico SNS → múltiplas filas SQS → Lambda atualiza os destinos

Padrão fan-out: SNS distribui a notificação para múltiplas filas SQS, cada uma consumida de forma independente e resiliente por funções Lambda, escalando para múltiplos sistemas de destino.

**Glossário:** Padrão Fan-out SNS/SQS — um único evento SNS distribuído para múltiplas filas SQS de forma paralela e desacoplada.

**Explicação geral:** Distribuir um evento para vários sistemas de destino de forma escalável e resiliente = sempre SNS fan-out para múltiplas filas SQS.

**Aplicação na vida real:** Atualização de múltiplos sistemas downstream (busca, cache, analytics) a partir de um único evento de banco de dados usa fan-out SNS→SQS.

---

## Pergunta 45 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** B) AWS Secrets Manager com rotação automática

Secrets Manager oferece rotação automática nativa de credenciais de banco de dados (incluindo Aurora), diferente do Parameter Store que não possui rotação automática nativa.

**Glossário:** AWS Secrets Manager — armazenamento de segredos com suporte a rotação automática integrada a RDS/Aurora/DocumentDB/Redshift.

**Explicação geral:** Rotação automática de credenciais de banco de dados = sempre Secrets Manager, nunca Parameter Store (requer solução customizada para rotação).

**Aplicação na vida real:** Credenciais de banco de dados em produção usam Secrets Manager para eliminar segredos hardcoded e reduzir risco de vazamento.

---

## Pergunta 46 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** A) Novo bucket S3 + CRR com SSE-KMS multi-região + Athena para consultas

CRR (Cross-Region Replication) com chave KMS multi-região replica e criptografa com a mesma chave mestra entre regiões, e Athena permite consultas serverless diretamente sobre os dados no S3, sem overhead de gerenciar um banco de dados.

**Glossário:** SSE-KMS com chave multi-região — permite usar a mesma chave lógica em múltiplas regiões da AWS. Amazon Athena — serviço serverless de consulta SQL sobre dados no S3.

**Explicação geral:** Arquitetura serverless + consulta eficiente sobre dados no S3 = Athena, nunca RDS (que exige provisionamento e gerenciamento).

**Aplicação na vida real:** Data lakes serverless usam S3 + CRR multi-região + Athena para consultas ad-hoc sem infraestrutura dedicada.

---

## Pergunta 47 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** C) Secrets Manager + replicação de segredos multi-região + rotação automática agendada

Secrets Manager oferece nativamente replicação multi-região de segredos e rotação automática agendada integrada ao RDS, sem necessidade de soluções customizadas via Lambda/DynamoDB/Parameter Store.

**Glossário:** Secrets Manager Multi-Region Replication — replica segredos automaticamente para outras regiões, mantendo sincronia.

**Explicação geral:** Rotação de credenciais RDS multi-região com mínimo esforço = sempre Secrets Manager nativo, nunca soluções customizadas com Lambda + DynamoDB (A) ou Parameter Store sem rotação nativa (B).

**Aplicação na vida real:** Empresas com bancos de dados distribuídos globalmente usam Secrets Manager multi-região para manter credenciais sincronizadas e seguras.

---

## Pergunta 48 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** C) Ativar storage autoscaling no RDS

Storage autoscaling expande o armazenamento automaticamente sem interrupção, sendo a solução de menor esforço operacional para espaço em disco próximo do limite.

**Glossário:** RDS Storage Autoscaling — aumenta automaticamente o armazenamento alocado quando o espaço livre cai abaixo de um limite, sem downtime.

**Explicação geral:** Espaço em disco baixo no RDS = sempre storage autoscaling, nunca backup/restore manual (B), que causa interrupção.

**Aplicação na vida real:** Bancos de dados de produção com crescimento imprevisível ativam storage autoscaling para evitar falhas por falta de espaço.

---

## Pergunta 49 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** C) Política baseada em recursos com lambda:InvokeFunction e principal Service:events.amazonaws.com

Segue o princípio do menor privilégio: permite apenas a ação específica (invocar) e apenas para o serviço específico (EventBridge), não para "*" nem para todas as ações do Lambda.

**Glossário:** Resource-based policy — política anexada diretamente ao recurso (função Lambda) definindo quem pode invocá-lo.

**Explicação geral:** Menor privilégio para Lambda invocado por EventBridge = ação específica (InvokeFunction) + principal específico (events.amazonaws.com), nunca "*" ou "lambda:*".

**Aplicação na vida real:** Arquiteturas orientadas a evento seguem sempre least privilege nas políticas de recurso entre serviços.

---

## Pergunta 50 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** C) RDS Custom for Oracle + réplica de leitura em outra região

RDS Custom permite acesso ao sistema operacional subjacente para personalizações específicas (diferente do RDS gerenciado padrão), enquanto mantém boa parte da automação do RDS, e a réplica cross-region atende ao requisito de DR.

**Glossário:** RDS Custom — variante do RDS que permite acesso ao SO e customizações avançadas, mantendo parte da automação gerenciada.

**Explicação geral:** Necessidade de acesso ao SO + gerenciamento automatizado = sempre RDS Custom, nunca RDS padrão (sem acesso ao SO) nem EC2 puro (sem automação).

**Aplicação na vida real:** Bancos legados com customizações específicas de SO/kernel usam RDS Custom para equilibrar controle e automação.

---

## Pergunta 51 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** D) Alarmes compostos no CloudWatch

Alarmes compostos combinam múltiplas condições (CPU E IOPS) em uma única regra lógica, reduzindo falsos alarmes causados por picos isolados de uma única métrica.

**Glossário:** CloudWatch Composite Alarms — combina o estado de vários alarmes usando operadores lógicos (AND, OR).

**Explicação geral:** Correlacionar múltiplas métricas para reduzir ruído/falsos positivos = sempre alarmes compostos.

**Aplicação na vida real:** Equipes de SRE usam alarmes compostos para evitar fadiga de alertas causada por métricas isoladas.

---

## Pergunta 52 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** D) EBS para alto desempenho + S3 para dados duráveis + S3 Glacier para arquivamento

EBS oferece o desempenho de I/O necessário para processamento de vídeo; S3 é ideal para armazenamento durável e acessado com frequência; Glacier é o mais econômico para dados raramente acessados.

**Glossário:** Amazon EBS — armazenamento em bloco de alto desempenho anexado a instâncias EC2.

**Explicação geral:** Padrão de camadas de armazenamento: alto desempenho = EBS; durável/frequente = S3; frio/raro = Glacier.

**Aplicação na vida real:** Empresas de mídia usam essa hierarquia de armazenamento (hot/warm/cold) para equilibrar desempenho e custo.

---

## Pergunta 53 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** B) Amazon MQ ativo/standby em duas AZs + instância EC2 consumidora adicional em outra AZ + RDS Multi-AZ

Combina alta disponibilidade em todas as camadas: broker de mensagens (MQ ativo/standby), processamento (consumidor redundante) e banco de dados (RDS Multi-AZ com failover gerenciado), com menor complexidade que soluções totalmente customizadas.

**Glossário:** Amazon MQ — serviço gerenciado de broker de mensagens (compatível com ActiveMQ/RabbitMQ) com suporte a ativo/standby.

**Explicação geral:** Substituir réplica MySQL manual por RDS Multi-AZ gerenciado é sempre a opção de menor complexidade operacional face a soluções self-managed em EC2.

**Aplicação na vida real:** Sistemas de mensageria críticos combinam MQ ativo/standby com RDS Multi-AZ para eliminar pontos únicos de falha com baixo overhead.

---

## Pergunta 54 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** A, C) Migrar PostgreSQL para Amazon Aurora + Migrar aplicação web para AWS Fargate com ECS

Aurora reduz drasticamente a sobrecarga de gerenciamento de banco de dados comparado a PostgreSQL self-managed, e Fargate elimina a necessidade de gerenciar hosts Linux, resolvendo diretamente o problema de "sobrecarga de gerenciamento de infraestrutura".

**Glossário:** AWS Fargate — execução de contêineres sem gerenciar servidores/hosts subjacentes.

**Explicação geral:** Redução de overhead de infraestrutura = migrar para serviços gerenciados (Aurora) e serverless de contêineres (Fargate), não apenas mover para EC2 (D), que mantém a mesma carga operacional.

**Aplicação na vida real:** Modernização de aplicações conteinerizadas legadas migra simultaneamente o banco (para Aurora) e a orquestração (para Fargate/ECS).

---

## Pergunta 55 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** D) Mover EC2 para sub-redes privadas + criar VPC Endpoint para S3 vinculado à tabela de roteamento privada

VPC Gateway Endpoint para S3 permite tráfego privado entre a VPC e o S3 sem passar pela internet pública, atendendo ao requisito de rota totalmente privada. Move as instâncias para sub-redes privadas eliminando exposição direta à internet.

**Glossário:** VPC Gateway Endpoint (S3) — permite acesso privado ao S3 dentro da AWS, sem tráfego pela internet, sem custo adicional de NAT.

**Explicação geral:** Tráfego privado S3 sem passar pela internet = sempre VPC Gateway Endpoint, nunca NAT Gateway (que ainda usa a internet como caminho, mesmo que via IP público da AWS).

**Aplicação na vida real:** Aplicações de registros médicos/dados sensíveis (HIPAA) usam VPC Endpoints para S3 para manter tráfego totalmente dentro da rede AWS.

---

## Pergunta 56 — Domínio: Design de aplicações e arquiteturas seguras
**Resposta correta:** A, E) AWS Shield Advanced para interromper o ataque DDoS + CloudFront para conteúdo estático e dinâmico

Shield Advanced fornece proteção avançada contra DDoS em grande escala com suporte de resposta especializada (DRT), e CloudFront absorve e distribui o tráfego de ataque nas edge locations, reduzindo o impacto na origem.

**Glossário:** AWS Shield Advanced — proteção DDoS premium com mitigação avançada e acesso ao AWS DDoS Response Team (DRT).

**Explicação geral:** DDoS em grande escala com "qualquer interrupção é inaceitável" = sempre Shield Advanced + CloudFront como camada de absorção, nunca soluções reativas como Lambda/GuardDuty que não bloqueiam DDoS em tempo real.

**Aplicação na vida real:** Sites de alto perfil (financeiro, governo, e-commerce) combinam Shield Advanced e CloudFront para resiliência contra ataques volumétricos.

---

## Pergunta 57 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** A, E) DataSync com configuração de local para o servidor SFTP + agente DataSync instalado no data center local

DataSync automatiza a transferência de dados de sistemas locais (SFTP/NFS) para serviços AWS (EFS), exigindo um agente instalado on-premises que se conecta à origem de dados configurada como "location".

**Glossário:** AWS DataSync Agent — software implantado no ambiente on-premises que executa a transferência de dados para a AWS.

**Explicação geral:** Migração automatizada de NFS/SFTP local para EFS = sempre DataSync com agente local, nunca cópia manual (D) que não é automatizada.

**Aplicação na vida real:** Migrações de servidores de arquivos locais para EFS usam DataSync para automação e verificação de integridade.

---

## Pergunta 58 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** A) Amazon CloudFront e Amazon S3

Combinação serverless clássica para distribuição de conteúdo estático (relatórios para download) com escalabilidade global automática e custo mínimo, sem necessidade de provisionar infraestrutura.

**Glossário:** CloudFront + S3 — padrão de distribuição de conteúdo estático com cache global e origem de armazenamento de objetos.

**Explicação geral:** Download de arquivos estáticos em escala global com custo mínimo = sempre CloudFront + S3.

**Aplicação na vida real:** Portais de relatórios, whitepapers e downloads de documentos usam essa combinação como padrão.

---

## Pergunta 59 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** C) AWS Lambda para processar as fotos + fotos no S3 + metadados no DynamoDB

Arquitetura serverless que separa armazenamento de objetos (S3, ideal para imagens) de metadados (DynamoDB, ideal para consultas), escalando automaticamente com o número de usuários simultâneos sem gerenciar servidores.

**Glossário:** Padrão S3 + DynamoDB — S3 para blobs binários (imagens/arquivos), DynamoDB para metadados estruturados e pesquisáveis.

**Explicação geral:** Nunca armazenar arquivos binários grandes diretamente no DynamoDB (D) — sempre separar mídia (S3) de metadados (DynamoDB).

**Aplicação na vida real:** Aplicações de compartilhamento de fotos/mídia social usam esse padrão S3+DynamoDB+Lambda como arquitetura serverless padrão.

---

## Pergunta 60 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** B) Configuração de failover ativo-passivo no Route 53 + página de erro estática no S3 quando health check falhar

Failover ativo-passivo é o padrão simples e nativo do Route 53 para direcionar tráfego a um destino de contingência (página estática no S3) quando o destino primário (ALB) falha no health check.

**Glossário:** Route 53 Failover Routing Policy — direciona tráfego para um recurso secundário quando o health check do primário falha.

**Explicação geral:** Contingência simples baseada em health check = sempre failover ativo-passivo, mais direto que multivalue (A) ou active-active (D) para esse caso de uso.

**Aplicação na vida real:** Páginas de erro/manutenção estáticas em S3 são o destino de failover padrão quando a aplicação principal está indisponível.

---

## Pergunta 61 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** C) Amazon ECS + Application Load Balancer com ECS como alvo

Permite reaproveitar a maior parte do código (conteinerizado), decompor em microserviços gerenciados independentemente por equipes diferentes, com alta escalabilidade e baixo esforço operacional via ECS.

**Glossário:** Amazon ECS — orquestrador de contêineres gerenciado, permite decompor um monolito em serviços independentes mantendo o código-base.

**Explicação geral:** Reaproveitar código existente + decompor em microserviços independentes = sempre ECS, nunca reescrever para Lambda (A, B), que exigiria refatoração completa.

**Aplicação na vida real:** Modernização de monolitos legados para arquiteturas de microserviços usa ECS como ponte entre o código existente e uma arquitetura escalável.

---

## Pergunta 62 — Domínio: Design de arquiteturas com otimização de custos
**Resposta correta:** C) Armazenar logs no S3 + lifecycle policy movendo logs com mais de 1 mês para Glacier Deep Archive

S3 é mais econômico que CloudWatch Logs para armazenamento de longo prazo de grandes volumes, e o ciclo de vida automatiza a transição para a classe mais barata (Deep Archive) após o período de acesso frequente.

**Glossário:** S3 Lifecycle Policy — regra que transiciona objetos entre classes de armazenamento automaticamente com base em idade.

**Explicação geral:** Grandes volumes de logs com retenção longa e acesso raro após um período = sempre S3 + lifecycle, nunca manter tudo no CloudWatch Logs (mais caro em escala).

**Aplicação na vida real:** Logs de aplicações críticas com retenção regulatória de anos são exportados do CloudWatch para S3 com lifecycle para Deep Archive.

---

## Pergunta 63 — Domínio: Design de arquiteturas de alto desempenho
**Resposta correta:** B) CloudFront com bucket S3 e ALB como origens + Route 53 direcionando para a distribuição CloudFront

Uma única distribuição CloudFront com múltiplas origens (S3 para estático, ALB para dinâmico) e comportamentos de cache diferentes por path é a solução mais simples e direta para acelerar ambos os tipos de conteúdo com um único domínio.

**Glossário:** CloudFront Multi-Origin — uma distribuição pode rotear diferentes paths para diferentes origens (S3, ALB, etc.) usando cache behaviors.

**Explicação geral:** Acelerar conteúdo estático E dinâmico simultaneamente sob um único domínio = sempre CloudFront multi-origem, nunca duas soluções separadas (Global Accelerator + CloudFront com dois domínios, opção A).

**Aplicação na vida real:** Sites híbridos (conteúdo estático + API dinâmica) usam uma única distribuição CloudFront com múltiplos comportamentos de cache.

---

## Pergunta 64 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** A, C) VPC com 2 sub-redes públicas + 2 privadas + 2 NAT Gateways em 2 AZs + ALB nas sub-redes públicas (A); EC2 em ASG nas sub-redes privadas + RDS Multi-AZ nas sub-redes privadas (C)

Essa combinação garante que EC2 e RDS fiquem em sub-redes privadas (sem exposição direta à internet), enquanto o ALB nas sub-redes públicas expõe a aplicação, e o NAT Gateway permite que as instâncias privadas acessem a internet para o serviço de pagamento de terceiros — tudo com alta disponibilidade multi-AZ.

**Glossário:** Arquitetura de duas camadas com sub-redes públicas/privadas — padrão VPC onde a camada de borda (ALB) fica pública e as camadas de aplicação/dados ficam privadas, acessando a internet apenas via NAT.

**Explicação geral:** Não expor EC2/RDS à internet mas permitir saída = sempre sub-redes privadas + NAT Gateway, com ALB na sub-rede pública recebendo tráfego de entrada.

**Aplicação na vida real:** Arquiteturas de e-commerce com processamento de pagamento sempre isolam a camada de aplicação e banco de dados em sub-redes privadas.

---

## Pergunta 65 — Domínio: Design de arquiteturas resilientes
**Resposta correta:** B) Amazon MQ ativo/standby + ASG Multi-AZ para a aplicação + migração do banco para RDS Multi-AZ PostgreSQL

Substitui todos os componentes self-managed em EC2 únicos (RabbitMQ, banco PostgreSQL) por serviços gerenciados com alta disponibilidade nativa (Amazon MQ ativo/standby e RDS Multi-AZ), minimizando o esforço operacional em comparação a manter tudo em EC2 com ASGs próprios (opções C e D).

**Glossário:** Amazon MQ — substitui RabbitMQ self-managed por um broker gerenciado com failover ativo/standby nativo.

**Explicação geral:** Redesenho para alta disponibilidade com menor esforço operacional = sempre substituir componentes self-managed (fila, banco) por seus equivalentes gerenciados (Amazon MQ, RDS Multi-AZ), evitando recriar HA manualmente com ASGs em EC2.

**Aplicação na vida real:** Migrações de filas e bancos self-managed em EC2 para serviços gerenciados equivalentes é o padrão de menor esforço para ganhar HA.
