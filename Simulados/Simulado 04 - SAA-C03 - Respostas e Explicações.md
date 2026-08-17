# Simulado 04 - AWS Solutions Architect Associate (SAA-C03) - Respostas e Explicações

## 📋 Gabarito

| Pergunta | Resposta | Pergunta | Resposta | Pergunta | Resposta |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 1 | B | 23 | D | 45 | B |
| 2 | D | 24 | C | 46 | A, C |
| 3 | C | 25 | A | 47 | C |
| 4 | D | 26 | B | 48 | C |
| 5 | C | 27 | A | 49 | B |
| 6 | A | 28 | B | 50 | B |
| 7 | C | 29 | A | 51 | A |
| 8 | C | 30 | D | 52 | B, D |
| 9 | A | 31 | A, E | 53 | A, C |
| 10 | B | 32 | D | 54 | C, E |
| 11 | C | 33 | A | 55 | A |
| 12 | D | 34 | B | 56 | D |
| 13 | D | 35 | D, E | 57 | B |
| 14 | D | 36 | B | 58 | A |
| 15 | A | 37 | A | 59 | A |
| 16 | B | 38 | D | 60 | D |
| 17 | C, E | 39 | B | 61 | C, D |
| 18 | D | 40 | C | 62 | D |
| 19 | C | 41 | D | 63 | D |
| 20 | B | 42 | C | 64 | D |
| 21 | B | 43 | D | 65 | A, C |
| 22 | C, D | 44 | D | | |

---

## Pergunta 1 — Domínio: Design resilient architectures
**Resposta correta: B)** Política de dimensionamento agendado, definindo capacidade mínima, máxima e desejada, agendada semanalmente 30 min antes dos trabalhos.

**Por que as outras estão erradas:**
- **A)** Dimensionamento dinâmico ajusta em tempo real, mas não antecipa a demanda 30 min antes.
- **C)** EventBridge + Lambda reagindo a CPU=60% ainda é reativo, não proativo.
- **D)** Dimensionamento preditivo é desnecessariamente complexo para uma carga fixa e já conhecida (toda semana, mesmo horário).

**Glossário:** Auto Scaling; Dimensionamento agendado; Dimensionamento dinâmico; Dimensionamento preditivo.

**Explicação geral:** Para cargas recorrentes e previsíveis (mesmo dia/horário toda semana), o dimensionamento agendado é a solução mais simples e direta: provisiona capacidade antes da demanda chegar, sem necessidade de métricas em tempo real ou modelos preditivos.

**Aplicação na vida real:** Fechamentos financeiros mensais, processamento de folha de pagamento e jobs em lote recorrentes usam scheduled scaling para garantir capacidade pronta no horário exato, sem intervenção manual.

---

## Pergunta 2 — Domínio: Design operationally excellent architectures
**Resposta correta: D)** API REST no API Gateway invocando a Lambda, com autenticação IAM ativada na API.

**Por que as outras estão erradas:**
- **A) e C)** Lambda@Edge/CloudFront Functions são para personalizar comportamento de CDN, não para expor microsserviços com autenticação IAM robusta.
- **B)** URL de função Lambda oferece menos recursos de gerenciamento/escalabilidade que o API Gateway.

**Glossário:** Amazon API Gateway; AWS Lambda; Autenticação IAM (AWS_IAM); Lambda@Edge; CloudFront Functions.

**Explicação geral:** API Gateway com autenticação IAM nativa é a forma mais eficiente operacionalmente de expor uma função Lambda como endpoint HTTPS seguro, com controle de acesso granular e escalabilidade automática.

**Aplicação na vida real:** Microsserviços internos ou B2B que precisam de autenticação baseada em credenciais AWS (não em usuários finais) usam API Gateway + IAM auth como padrão.

---

## Pergunta 3 — Domínio: Design high-performing architectures
**Resposta correta: C)** Kinesis Data Streams para ingestão + Lambda para processamento em tempo real + S3 para armazenamento dos resultados.

**Por que as outras estão erradas:**
- **A)** S3 + EMR é processamento em lote (batch), não tempo real.
- **B)** Kinesis Data Firehose não entrega diretamente para RDS; RDS não é ideal para ingestão contínua de alta escala.
- **D)** SQS + EC2 não é otimizado para ingestão de streaming em tempo real de milhares de fontes.

**Glossário:** Amazon Kinesis Data Streams; AWS Lambda; Amazon S3; Amazon Kinesis Data Firehose; Amazon EMR.

**Explicação geral:** Kinesis Data Streams + Lambda é o padrão serverless para ingestão e processamento contínuo de dados de sensores IoT em tempo real, com S3 como destino durável e econômico para análises posteriores.

**Aplicação na vida real:** Monitoramento industrial, qualidade do ar e manutenção preditiva usam esse pipeline para reagir a eventos de sensores em tempo real.

---

## Pergunta 4 — Domínio: Design resilient architectures
**Resposta correta: D)** Dimensionamento agendado com base no cronograma mensal.

**Por que as outras estão erradas:**
- **A)** Dimensionamento simples por CPU é reativo, não evita o pico de 100% no início do processamento.
- **B)** ElastiCache não alivia carga de CPU de cálculos intensivos.
- **C)** CloudFront acelera entrega de conteúdo, não resolve gargalo de processamento computacional.

**Glossário:** Dimensionamento agendado; Application Load Balancer; Auto Scaling; Amazon CloudFront; Amazon ElastiCache.

**Explicação geral:** Como o pico ocorre em data/hora fixa e conhecida (1º dia do mês, meia-noite), o dimensionamento agendado provisiona capacidade extra antecipadamente, evitando a saturação de CPU.

**Aplicação na vida real:** Processamento financeiro de fechamento mensal é o exemplo clássico de carga previsível que se beneficia de scheduled scaling.

---

## Pergunta 5 — Domínio: Design cost-optimized architectures
**Resposta correta: C)** Hosts Reservados Dedicados.

**Por que as outras estão erradas:**
- **A)** Instâncias Reservadas Dedicadas não dão controle granular sobre sockets/núcleos exigido pelo licenciamento COTS.
- **B) e D)** Modelos sob demanda (dedicados ou não) não oferecem desconto de reserva para carga previsível de longo prazo.

**Glossário:** Host Dedicado; Instância Dedicada; Licenciamento por socket/núcleo; Reserva de capacidade.

**Explicação geral:** Hosts Dedicados Reservados dão visibilidade total de sockets e núcleos físicos (necessário para licenciamento BYOL de software COTS) e desconto por compromisso de longo prazo — a combinação mais econômica para capacidade previsível.

**Aplicação na vida real:** ERPs e bancos de dados COTS licenciados por core/socket migrados para AWS usam Hosts Dedicados Reservados para reaproveitar licenças existentes.

---

## Pergunta 6 — Domínio: Design resilient architectures
**Resposta correta: A)** Amazon RDS com Multi-AZ habilitado.

**Por que as outras estão erradas:**
- **B)** Réplicas de leitura não oferecem failover automático.
- **C)** Single-AZ com backups automáticos não protege contra falha de AZ.
- **D)** Aurora single-AZ com réplicas de leitura não garante failover automático — as réplicas não assumem escrita automaticamente.

**Glossário:** RDS Multi-AZ; Réplica de leitura; Failover automático; Zona de Disponibilidade.

**Explicação geral:** Multi-AZ replica sincronamente para uma standby em outra AZ com failover automático — a única opção entre as listadas que garante recuperação rápida sem intervenção manual.

**Aplicação na vida real:** Bancos de dados de produção crítica (processamento de pedidos, pagamentos) habilitam Multi-AZ como camada básica de resiliência.

---

## Pergunta 7 — Domínio: Design cost-optimized architectures
**Resposta correta: C)** Função Lambda para iniciar/parar EC2 e RDS, acionada por EventBridge em cronograma.

**Por que as outras estão erradas:**
- **A)** Instância EC2 dedicada + crontab adiciona custo e complexidade desnecessários.
- **B)** Soluções de terceiros no Marketplace aumentam custo/complexidade.
- **D)** Auto Scaling não reduz a zero, e RDS não suporta escalonamento para zero.

**Glossário:** AWS Lambda; Amazon EventBridge; Redimensionamento elástico; Serverless.

**Explicação geral:** Lambda + EventBridge é a solução serverless, simples e de baixo custo para automatizar o start/stop programado de recursos, sem infraestrutura adicional para gerenciar.

**Aplicação na vida real:** Ambientes de dev/teste que só são usados em horário comercial usam esse padrão para reduzir custos automaticamente fora do expediente.

---

## Pergunta 8 — Domínio: Design resilient architectures
**Resposta correta: C)** Camada web/app em segunda região + Aurora Global Database + Route 53 com failover.

**Por que as outras estão erradas:**
- **A)** DMS não é ideal para replicação contínua em tempo real entre regiões para HA.
- **B)** Réplica Aurora convencional entre regiões (não Global Database) tem replicação mais lenta e promoção manual, aumentando downtime.
- **D)** Auto Scaling Groups não se estendem entre regiões — cada ASG é regional.

**Glossário:** Aurora Global Database; AWS DMS; Amazon Route 53 (failover); Auto Scaling Group (escopo regional).

**Explicação geral:** Aurora Global Database oferece replicação rápida entre regiões nativa; combinado a Route 53 com health checks e failover, minimiza downtime e garante baixa latência global sem misturar conceitos incompatíveis (como estender ASGs entre regiões).

**Aplicação na vida real:** Serviços de streaming/SaaS com expansão internacional usam Aurora Global Database + Route 53 failover como arquitetura padrão de alta disponibilidade multi-região.

---

## Pergunta 9 — Domínio: Design secure applications and architectures
**Resposta correta: A)** Política de senha global para toda a conta AWS.

**Por que as outras estão erradas:**
- **B)** Configurar senha por usuário individualmente não escala e é propenso a erro.
- **C)** Software de terceiros é desnecessário, já que o IAM oferece política de senha nativa.
- **D)** CloudWatch não define/aplica políticas de senha.

**Glossário:** Política de senha global do IAM; Complexidade de senha; Rotação de senha (não nativa no IAM).

**Explicação geral:** A política de senha global do IAM centraliza requisitos de comprimento e complexidade para todos os usuários da conta; rotação obrigatória, por não ser suportada nativamente, precisa de processo externo.

**Aplicação na vida real:** Toda conta AWS corporativa nova aplica uma política de senha global como primeira medida básica de segurança de identidade.

---

## Pergunta 10 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** Mover para S3 Standard-IA após 30 dias.

**Por que as outras estão erradas:**
- **A) e C)** One Zone-IA reduz durabilidade/resiliência (uma única AZ), incompatível com "mesma alta disponibilidade e resiliência".
- **D)** Glacier Deep Archive não oferece acesso imediato.

**Glossário:** S3 Standard-IA; S3 One Zone-IA; S3 Glacier Deep Archive; Acessibilidade imediata.

**Explicação geral:** Standard-IA mantém a mesma durabilidade/disponibilidade multi-AZ do Standard, com acesso instantâneo, a custo menor — ideal para dados que ficam frios após 30 dias mas exigem alta resiliência.

**Aplicação na vida real:** Arquivos corporativos acessados intensamente só no primeiro mês (relatórios, logs, mídia) usam essa transição via lifecycle policy.

---

## Pergunta 11 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Pool de identidades do Cognito assumindo a função IAM apropriada com permissões ao bucket protegido.

**Por que as outras estão erradas:**
- **A)** Mapeamento de atributos personalizados não concede permissões de IAM ao S3.
- **B)** ACLs de bucket são mecanismo legado, não resolve a causa raiz (falta de permissão IAM via Cognito).
- **D)** O problema não é consistência eventual — S3 tem consistência forte para PUT/DELETE.

**Glossário:** Amazon Cognito (Identity Pool); JWT; IAM Role assumida; ACL (legado); Consistência forte do S3.

**Explicação geral:** O erro de acesso ocorre porque o Identity Pool do Cognito não está configurado para assumir uma IAM Role com permissão ao bucket protegido — corrigir isso resolve a causa raiz do problema de autorização.

**Aplicação na vida real:** Aplicações web estáticas hospedadas no S3 com autenticação via Cognito sempre dependem da configuração correta do Identity Pool → IAM Role para autorizar acesso a recursos protegidos.

---

## Pergunta 12 — Domínio: Design resilient architectures
**Resposta correta: D)** Amazon FSx for Windows File Server.

**Por que as outras estão erradas:**
- **A)** Storage Gateway não oferece a mesma performance/integração direta para múltiplas instâncias EC2 Windows.
- **B)** RDS é banco de dados relacional, não sistema de arquivos.
- **C)** EFS é NFS/Linux, sem suporte nativo a SMB.

**Glossário:** Amazon FSx for Windows File Server; SMB; NAS; Amazon EFS; AWS Storage Gateway.

**Explicação geral:** FSx for Windows File Server substitui diretamente um NAS local com suporte nativo a SMB, alta disponibilidade e durabilidade — ideal para servidores IIS Windows migrados para múltiplas AZs.

**Aplicação na vida real:** Migração de aplicações .NET/IIS legadas que dependem de compartilhamento de arquivos Windows usa FSx como substituto direto do NAS on-premises.

---

## Pergunta 13 — Domínio: Design high-performing architectures
**Resposta correta: D)** Amazon SES para envio de e-mails transacionais/marketing.

**Por que as outras estão erradas:**
- **A) e B)** Criar camada de EC2 dedicada para e-mails aumenta complexidade e sobrecarga operacional desnecessárias.
- **C)** SNS é para notificações pub/sub, não otimizado para envio de e-mail em massa com controle de entregabilidade.

**Glossário:** Amazon SES; Amazon SNS; Entregabilidade de e-mails; E-mails transacionais.

**Explicação geral:** SES é o serviço gerenciado específico para envio de e-mails em escala, eliminando infraestrutura própria e reduzindo drasticamente a complexidade operacional comparado a soluções customizadas.

**Aplicação na vida real:** E-commerces enviam confirmações de pedido e campanhas de marketing via SES para garantir alta entregabilidade sem gerenciar servidores SMTP.

---

## Pergunta 14 — Domínio: Design resilient architectures
**Resposta correta: D)** Uma sub-rede por AZ + ASG distribuído entre AZs + RDS Multi-AZ.

**Por que as outras estão erradas:**
- **A) e C)** Sub-redes não podem se estender por múltiplas AZs — cada sub-rede pertence a uma única AZ.
- **B)** Sem Multi-AZ no RDS, o banco continua sendo ponto único de falha.

**Glossário:** Sub-rede (vinculada a uma AZ); Auto Scaling Group; RDS Multi-AZ.

**Explicação geral:** Alta disponibilidade real exige sub-redes distintas por AZ (nunca uma sub-rede "esticada"), instâncias EC2 distribuídas via ASG entre AZs, e RDS configurado como Multi-AZ para eliminar pontos únicos de falha em toda a pilha.

**Aplicação na vida real:** Esse é o padrão arquitetural básico de qualquer aplicação de produção na AWS que precisa de resiliência a falha de uma AZ.

---

## Pergunta 15 — Domínio: Design high-performing architectures
**Resposta correta: A)** Amazon CloudFront com URLs assinadas.

**Por que as outras estão erradas:**
- **B)** Bucket público expõe conteúdo a qualquer um; KMS protege confidencialidade, não controla acesso público.
- **C) e D)** VPNs (Client VPN ou IPsec) não escalam para distribuição de mídia a milhões de usuários móveis e degradam a experiência.

**Glossário:** Amazon CloudFront; URL assinada; AWS Client VPN; VPN IPsec.

**Explicação geral:** CloudFront distribui conteúdo globalmente com baixa latência via edge locations; URLs assinadas garantem que apenas usuários autorizados acessem o conteúdo — solução segura e escalável para milhões de usuários.

**Aplicação na vida real:** Apps de streaming/mídia com assinatura usam CloudFront + URLs assinadas como arquitetura padrão de distribuição segura de conteúdo.

---

## Pergunta 16 — Domínio: Design high-performing architectures
**Resposta correta: B)** Ação agendada definindo a capacidade **desejada** como 20 antes do horário de abertura.

**Por que as outras estão erradas:**
- **A)** Fixar min/max em 20 mantém 20 instâncias rodando o tempo todo, mesmo fora do horário comercial, elevando custos desnecessariamente.
- **C) e D)** Target tracking/step scaling continuam reativos — só escalam depois que a CPU sobe, não eliminam a lentidão inicial.

**Glossário:** Capacidade desejada (Desired Capacity); Capacidade mínima/máxima; Ação agendada; Target tracking; Step scaling.

**Explicação geral:** Ajustar apenas a capacidade desejada (não min/max) garante 20 instâncias prontas no horário de pico, mas ainda permite que o ASG reduza a capacidade fora do horário comercial, equilibrando performance e custo.

**Aplicação na vida real:** Aplicações internas corporativas com horário de uso previsível usam scheduled actions ajustando desired capacity para eliminar lentidão no início do expediente sem manter capacidade máxima ociosa 24h.

---

## Pergunta 17 — Domínio: Design secure applications and architectures
**Resposta correta: C) e E)** AWS Config com regras de auditoria/conformidade + AWS CloudTrail para auditoria.

**Por que as outras estão erradas:**
- **A)** CloudFormation não rastreia mudanças feitas fora de seus templates.
- **B)** Trusted Advisor dá recomendações, não audita mudanças detalhadas em tempo real.
- **D)** Políticas de ciclo de vida de dados não auditam configurações nem mudanças de segurança.

**Glossário:** AWS Config; AWS CloudTrail; AWS Trusted Advisor; AWS CloudFormation.

**Explicação geral:** AWS Config monitora continuamente as configurações dos recursos e avalia conformidade; CloudTrail registra todas as chamadas de API (quem fez o quê, quando) — juntos, oferecem rastreabilidade e auditoria completas.

**Aplicação na vida real:** Ambientes regulados usam Config + CloudTrail para detectar provisionamento fora de política e identificar rapidamente o responsável por mudanças não autorizadas.

---

## Pergunta 18 — Domínio: Design resilient architectures
**Resposta correta: D)** Um único tópico SNS + filas SQS inscritas com filtragem de mensagens por tipo de cotação.

**Por que as outras estão erradas:**
- **A)** Kinesis Data Firehose + Elasticsearch é solução excessiva e cara para esse caso.
- **B)** Múltiplos Kinesis Data Streams aumentam complexidade e manutenção desnecessárias.
- **C)** Lambda + SNS por tipo não garante persistência das mensagens (SNS não retém mensagens não entregues).

**Glossário:** Amazon SNS (filtragem de mensagens); Amazon SQS; Desacoplamento; Persistência de mensagens.

**Explicação geral:** SNS com filtragem de mensagens roteia automaticamente cada cotação para a fila SQS correta por tipo, e o SQS garante persistência e processamento confiável — combinação de mínima complexidade e máxima confiabilidade.

**Aplicação na vida real:** Sistemas de seguros, e-commerce e fintechs usam SNS+SQS com filtros de mensagem para rotear pedidos/eventos por categoria sem múltiplos pipelines duplicados.

---

## Pergunta 19 — Domínio: Design cost-optimized architectures
**Resposta correta: C)** Amazon CloudFront distribuindo as solicitações ao bucket S3.

**Por que as outras estão erradas:**
- **A)** Mover tudo para S3 Standard aumenta custo de armazenamento desnecessariamente.
- **B)** S3 Transfer Acceleration acelera uploads/downloads distantes, mas não reduz custo geral nem oferece cache.
- **D)** Requester Pays transfere custo para o solicitante, não reduz nem melhora latência.

**Glossário:** Amazon CloudFront; S3 Standard-IA; S3 Transfer Acceleration; Requester Pays.

**Explicação geral:** CloudFront faz cache do conteúdo do S3 Standard-IA nas edge locations, entregando respostas em milissegundos e reduzindo tanto a latência quanto os custos de transferência/acesso direto ao S3.

**Aplicação na vida real:** Aplicações que servem documentos grandes armazenados em classes de baixo custo (IA) usam CloudFront como camada de aceleração sem precisar mover dados para uma classe mais cara.

---

## Pergunta 20 — Domínio: Design resilient architectures
**Resposta correta: B)** AWS DataSync para transferência periódica automatizada entre sistemas de arquivos NFS em regiões diferentes.

**Por que as outras estão erradas:**
- **A)** AWS DMS é para bancos de dados, não sistemas de arquivos.
- **C)** Snowball é para transferência física única/pontual, não periódica.
- **D)** Servidor SFTP em EC2 exige gestão manual de infraestrutura.

**Glossário:** AWS DataSync; AWS DMS; AWS Snowball; NFS.

**Explicação geral:** DataSync automatiza, otimiza e verifica a integridade de transferências recorrentes entre sistemas de arquivos NFS em regiões diferentes, sem exigir infraestrutura ou scripts adicionais.

**Aplicação na vida real:** Sites de recuperação de desastres (DR) sincronizam periodicamente dados de arquivos entre regiões via DataSync para manter o ambiente secundário atualizado.

---

## Pergunta 21 — Domínio: Design secure applications and architectures
**Resposta correta: B)** AWS WAF na frente do ALB com Web ACLs apropriadas.

**Por que as outras estão erradas:**
- **A)** Shield Advanced é para DDoS, não injeção de SQL.
- **C)** Amazon Inspector avalia vulnerabilidades periodicamente, não bloqueia tráfego em tempo real.
- **D)** ALB não tem mecanismo nativo de detecção/bloqueio de injeção de SQL.

**Glossário:** AWS WAF; Web ACL; AWS Shield Advanced; Amazon Inspector.

**Explicação geral:** WAF é o serviço especificamente desenhado para filtrar tráfego malicioso de camada de aplicação (SQL Injection, XSS) antes que chegue ao ALB/instâncias.

**Aplicação na vida real:** Qualquer aplicação web pública com banco de dados por trás de um ALB deve ter WAF configurado para bloquear tentativas de injeção de SQL.

---

## Pergunta 22 — Domínio: Design secure applications and architectures
**Resposta correta: C) e D)** Lógica na Lambda para verificar status da assinatura + grupos/atributos do Cognito usados por essa lógica.

**Por que as outras estão erradas:**
- **A)** WAF não gerencia autorização baseada em atributos de usuário.
- **B)** Cache/throttling controlam performance/abuso, não autorização por assinatura.
- **E)** IAM não gerencia autenticação/autorização de usuários finais da aplicação.

**Glossário:** Amazon Cognito (grupos/atributos personalizados); AWS Lambda (autorização); JWT.

**Explicação geral:** Cognito armazena o status de assinatura (via grupo ou atributo personalizado) no token do usuário; a Lambda lê esse atributo do JWT e decide se libera acesso ao recurso premium — solução dinâmica e granular.

**Aplicação na vida real:** Plataformas SaaS/streaming com planos pagos usam essa combinação para liberar conteúdo exclusivo apenas a assinantes ativos.

---

## Pergunta 23 — Domínio: Design secure applications and architectures
**Resposta correta: D)** FSx for Windows File Server integrado ao Active Directory local + AWS Client VPN para acesso remoto.

**Por que as outras estão erradas:**
- **A)** URLs assinadas do S3 não oferecem controle de acesso tão granular/integrado ao AD quanto FSx.
- **B)** Expor o servidor em sub-rede pública aumenta risco de segurança.
- **C)** Endpoint VPC público expõe dados sensíveis desnecessariamente.

**Glossário:** Amazon FSx for Windows File Server; Active Directory; AWS Client VPN; Amazon S3.

**Explicação geral:** FSx integrado ao AD local preserva as políticas de acesso corporativas existentes; o Client VPN garante que o tráfego remoto seja criptografado e autenticado — solução segura completa para arquivos confidenciais.

**Aplicação na vida real:** Empresas com trabalho remoto crescente migram servidores de arquivos Windows saturados para FSx, mantendo controle de acesso baseado no AD e conexão segura via VPN.

---

## Pergunta 24 — Domínio: Design high-performing architectures
**Resposta correta: C)** Migrar para Aurora MySQL, substituir réplicas de leitura por Réplicas Aurora com escalonamento automático.

**Por que as outras estão erradas:**
- **A)** ElastiCache exige lógica adicional na aplicação e não resolve o atraso de replicação em si.
- **B)** DynamoDB exige mudança de modelo de dados e reescrita de procedimentos armazenados.
- **D)** MySQL em EC2 aumenta esforço operacional sem garantir menor atraso de replicação.

**Glossário:** Amazon Aurora MySQL; Réplica Aurora; Amazon RDS for MySQL (réplica de leitura); Escalonamento automático do Aurora.

**Explicação geral:** Aurora replica para as réplicas com atraso tipicamente inferior a 1 segundo (versus réplicas assíncronas tradicionais do RDS), é compatível com MySQL (mínima mudança de código) e escala automaticamente as réplicas.

**Aplicação na vida real:** Aplicações com forte carga de leitura e sensibilidade a atraso de replicação migram de RDS para Aurora justamente por essa característica de replicação otimizada.

---

## Pergunta 25 — Domínio: Design cost-optimized architectures
**Resposta correta: A)** AWS Cost Explorer com filtragem granular por tipo de instância.

**Por que as outras estão erradas:**
- **B)** AWS Budgets é para monitorar/alertar limites, não para análise histórica detalhada por tipo.
- **C)** Painel de Billing é uma visão geral, sem granularidade suficiente.
- **D)** CUR + S3 + QuickSight funciona, mas adiciona configuração e complexidade desnecessárias frente ao Cost Explorer nativo.

**Glossário:** AWS Cost Explorer; AWS Budgets; AWS Billing and Cost Management; Relatórios de Custo e Uso (CUR); Amazon QuickSight.

**Explicação geral:** Cost Explorer permite filtrar e comparar custos por tipo de instância diretamente na interface, com gráficos prontos — a opção de menor esforço para identificar rapidamente a causa de um aumento de custo.

**Aplicação na vida real:** Equipes de FinOps usam Cost Explorer como primeira ferramenta de investigação sempre que há um pico inesperado na fatura AWS.

---

## Pergunta 26 — Domínio: Design resilient architectures
**Resposta correta: B)** Amazon EFS montado em todos os servidores web.

**Por que as outras estão erradas:**
- **A)** S3 é armazenamento de objetos, não sistema de arquivos POSIX montável sem mudanças na aplicação.
- **C)** CloudFront é CDN, não fornece sistema de arquivos compartilhado.
- **D)** EBS só pode ser montado em uma única instância EC2 por vez.

**Glossário:** Amazon EFS; Amazon EBS; Amazon S3; Sistema de arquivos compartilhado.

**Explicação geral:** EFS é o único serviço listado que fornece um sistema de arquivos de rede (NFS) montável simultaneamente por múltiplas instâncias Linux, sem exigir nenhuma mudança na aplicação existente.

**Aplicação na vida real:** Servidores web Linux que compartilham arquivos de upload/configuração usam EFS para acesso concorrente sem refatorar a aplicação.

---

## Pergunta 27 — Domínio: Design resilient architectures
**Resposta correta: A)** API Gateway endpoint HTTPS invocando Lambda, gravando em DynamoDB.

**Por que as outras estão erradas:**
- **B)** Route 53 é DNS, não roteia/invoca Lambda diretamente para processar HTTPS.
- **C)** EC2 dedicado a endpoint HTTPS é ponto único de falha e exige gestão manual, comprometendo alta disponibilidade.
- **D)** Endpoint VPC + VPN não processa mensagens em tempo real nem é a arquitetura correta para ingestão de eventos HTTPS.

**Glossário:** Amazon API Gateway; AWS Lambda; Amazon DynamoDB; Amazon Route 53.

**Explicação geral:** API Gateway + Lambda + DynamoDB é a arquitetura serverless clássica para ingestão altamente disponível e escalável de eventos via HTTPS, sem servidores para gerenciar.

**Aplicação na vida real:** Sistemas de controle de acesso físico (crachás, catracas) usam esse padrão para registrar eventos de forma confiável e consultável posteriormente.

---

## Pergunta 28 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** EC2 Reservadas para a aplicação + Aurora reservado para armazenamento de dados crescente.

**Por que as outras estão erradas:**
- **A)** Spot pode ser interrompido, incompatível com execução 24/7.
- **C) e D)** Misturar Reserved com sob demanda em qualquer uma das camadas é menos econômico que Reserved nas duas, para carga 24/7 contínua e previsível.

**Glossário:** Instâncias Reservadas; Instâncias Spot; Instâncias sob demanda; Amazon Aurora.

**Explicação geral:** Para uma aplicação que roda continuamente (24/7) com armazenamento crescente, Reserved Instances em ambas as camadas (EC2 + Aurora) oferece o melhor desconto de longo prazo sem risco de interrupção.

**Aplicação na vida real:** Aplicações legadas migradas "lift-and-shift" com operação contínua adotam Reserved Instances desde o primeiro dia para maximizar economia previsível.

---

## Pergunta 29 — Domínio: Design secure applications and architectures
**Resposta correta: A)** S3 Block Public Access no nível da conta + SCP via AWS Organizations impedindo alteração.

**Por que as outras estão erradas:**
- **B) e D)** GuardDuty/RAM + remediação via Lambda são reativos, agindo depois que a exposição já ocorreu.
- **C)** Trusted Advisor + correção manual não é preventivo nem escalável.

**Glossário:** S3 Block Public Access; AWS Organizations; Service Control Policy (SCP); Amazon GuardDuty; AWS Resource Access Manager.

**Explicação geral:** Block Public Access bloqueia preventivamente qualquer configuração pública em toda a conta; a SCP impede que usuários alterem essa proteção — combinação de prevenção e governança centralizada, superior a soluções reativas de detecção/remediação.

**Aplicação na vida real:** Empresas de hospedagem de mídia com muitos buckets usam essa combinação como guarda-corpo (guardrail) permanente contra exposição acidental de dados.

---

## Pergunta 30 — Domínio: Design high-performing architectures
**Resposta correta: D)** Kinesis Data Streams para ingestão em tempo real + DynamoDB para armazenar resultados.

**Por que as outras estão erradas:**
- **A)** EC2 + RDS exige gestão manual de escalabilidade, sem alta disponibilidade nativa para tempo real.
- **B)** Lambda direto + S3 não é ideal para ingestão contínua de streams em alta escala sem orquestração adicional.
- **C)** SQS + Redshift não são otimizados para ingestão/processamento em tempo real (Redshift é para análise histórica).

**Glossário:** Amazon Kinesis Data Streams; Amazon DynamoDB; Amazon SQS; Amazon Redshift.

**Explicação geral:** Kinesis Data Streams ingere dados de IoT globais com baixa latência e escala automaticamente; DynamoDB armazena os resultados processados com baixa latência e alta disponibilidade — combinação ideal para monitoramento em tempo real.

**Aplicação na vida real:** Smart cities e telemetria industrial usam Kinesis + DynamoDB para processar e disponibilizar dados de sensores quase instantaneamente.

---

## Pergunta 31 — Domínio: Design high-performing architectures
**Resposta correta: A) e E)** Verificar instâncias otimizadas para EBS + substituir gp3 por io2.

**Por que as outras estão erradas:**
- **B)** Volume magnético é ainda mais lento, piora o problema.
- **C)** gp3 tem limite máximo de 16.000 IOPS — insuficiente para os >20.000 IOPS exigidos.
- **D)** Dividir em dois volumes menores não necessariamente paraleliza IOPS de forma eficaz para o banco de dados.

**Glossário:** EBS gp3 (limite 16.000 IOPS); EBS io2 (até 64.000 IOPS); Instâncias otimizadas para EBS.

**Explicação geral:** io2 permite provisionar até 64.000 IOPS, atendendo à demanda acima de 20.000; mas o ganho só se concretiza se a instância EC2/RDS for otimizada para EBS, garantindo o throughput dedicado necessário.

**Aplicação na vida real:** Bancos de dados transacionais críticos com picos de IOPS acima do limite do gp3 migram para io2 como padrão de alta performance.

---

## Pergunta 32 — Domínio: Design resilient architectures
**Resposta correta: D)** Amazon FSx for Windows File Server.

**Por que as outras estão erradas:**
- **A)** EC2 com compartilhamento manual exige gestão contínua de patches e disponibilidade.
- **B)** EFS não suporta SMB nativamente.
- **C)** S3 não é compatível com protocolo SMB.

**Glossário:** Amazon FSx for Windows File Server; SMB; Amazon EFS; Amazon S3.

**Explicação geral:** FSx é o único serviço totalmente gerenciado com suporte nativo a SMB, atendendo diretamente ao requisito de colaboração entre equipes com mínima sobrecarga operacional.

**Aplicação na vida real:** Equipes de mídia/design que compartilham arquivos via SMB entre estações Windows usam FSx como solução gerenciada de armazenamento compartilhado.

---

## Pergunta 33 — Domínio: Design resilient architectures
**Resposta correta: A)** Backups automáticos (com Point-in-Time Recovery).

**Por que as outras estão erradas:**
- **B)** Multi-AZ é para failover/disponibilidade, não restauração a um ponto específico no tempo.
- **C)** Snapshots manuais não oferecem granularidade de minutos/segundos para restauração.
- **D)** Réplicas de leitura não oferecem restauração pontual.

**Glossário:** Backups automáticos (RDS); Point-in-Time Recovery (PITR); Snapshots manuais; RDS Multi-AZ.

**Explicação geral:** Os backups automáticos do RDS permitem restaurar o banco para qualquer momento específico dentro do período de retenção configurado (até 35 dias), atendendo à necessidade de recuperação granular de até 5 minutos antes de uma alteração indevida.

**Aplicação na vida real:** Sistemas ERP/financeiros habilitam backups automáticos com retenção adequada para reverter rapidamente erros de administradores de banco de dados.

---

## Pergunta 34 — Domínio: Design high-performing architectures
**Resposta correta: B)** Kinesis Data Streams + Kinesis Data Analytics para consultas em tempo quase real.

**Por que as outras estão erradas:**
- **A)** Armazenamento local em EC2 é volátil, e S3+Athena introduz latência maior que "tempo quase real".
- **C)** Kinesis Firehose → Redshift tem maior latência, voltado a análises mais complexas, não consultas quase imediatas.
- **D)** EBS depende da instância EC2 (volátil em falhas), e Redis sozinho não garante durabilidade/escalabilidade equivalente.

**Glossário:** Amazon Kinesis Data Streams; Kinesis Data Analytics; Amazon Kinesis Data Firehose; Amazon ElastiCache for Redis.

**Explicação geral:** Kinesis Data Streams garante ingestão durável e resiliente (não se perde ao reiniciar instâncias EC2 produtoras), e Kinesis Data Analytics permite consultas SQL quase em tempo real diretamente sobre o stream.

**Aplicação na vida real:** Pipelines de ciência de dados que analisam eventos de múltiplas fontes locais em tempo quase real usam essa combinação para eliminar o risco de perda de dados em falhas de instância.

---

## Pergunta 35 — Domínio: Design resilient architectures
**Resposta correta: D) e E)** API Gateway → Kinesis Data Streams → Kinesis Data Firehose → S3; e SQS + EC2 para processar dados de forma desacoplada.

**Por que as outras estão erradas:**
- **A)** AWS Glue é para ETL em lote, não ingestão em tempo real de milhões de dispositivos.
- **B)** Route 53 é DNS, não processa/transforma dados.
- **C)** Apenas adicionar mais EC2 sem desacoplamento aumenta custo e complexidade sem resolver escalabilidade de forma elegante.

**Glossário:** Amazon API Gateway; Amazon Kinesis Data Streams; Amazon Kinesis Data Firehose; Amazon SQS; AWS Glue.

**Explicação geral:** Duas arquiteturas válidas e escaláveis emergem: (1) API Gateway + Kinesis + Firehose para ingestão em tempo real com entrega automática ao S3; (2) SQS como buffer resiliente que desacopla ingestão de processamento, permitindo escalar consumidores EC2 de forma independente.

**Aplicação na vida real:** Empresas de telemetria IoT que crescem de milhares para milhões de dispositivos adotam essas arquiteturas desacopladas e orientadas a eventos para evitar reescrever a solução a cada novo patamar de escala.

---

## Pergunta 36 — Domínio: Design resilient architectures
**Resposta correta: B)** Habilitar implantação Multi-AZ para a instância RDS.

**Por que as outras estão erradas:**
- **A)** DMS com CDC é assíncrono, não garante RPO < 1 segundo com a mesma confiabilidade do Multi-AZ síncrono.
- **C)** Réplicas de leitura são assíncronas, não atendem RPO tão baixo nem são projetadas para recuperação rápida.
- **D)** Auto Scaling não afeta RPO nem replicação de dados.

**Glossário:** RPO; RDS Multi-AZ (replicação síncrona); AWS DMS com CDC; Réplica de leitura.

**Explicação geral:** Apenas a replicação síncrona do Multi-AZ garante que os dados estejam praticamente sempre atualizados na standby, atendendo a um RPO inferior a 1 segundo de forma confiável e nativa.

**Aplicação na vida real:** Auditorias de conformidade que exigem RPO extremamente baixo em bancos de produção levam à adoção obrigatória do Multi-AZ como controle técnico.

---

## Pergunta 37 — Domínio: Design resilient architectures
**Resposta correta: A)** Amazon Transcribe com redação automática de PII ativada, acionado por Lambda no upload do S3.

**Por que as outras estão erradas:**
- **B)** Amazon Textract extrai texto de documentos/imagens, não transcreve áudio.
- **C)** Kinesis Video Streams é para vídeo em tempo real, não arquivos de áudio estáticos; redação manual não escala.
- **D)** Amazon Connect é para interações ao vivo, inadequado para processamento em lote de gravações já armazenadas.

**Glossário:** Amazon Transcribe (redação de PII); AWS Lambda; Amazon Textract; Amazon Kinesis Video Streams; Amazon Connect.

**Explicação geral:** Transcribe já oferece nativamente a funcionalidade de redação automática de PII durante a transcrição, eliminando a necessidade de lógica customizada para identificar e remover dados sensíveis.

**Aplicação na vida real:** Empresas de processamento de pagamentos que gravam chamadas usam Transcribe com redação de PII para atender exigências de PCI-DSS/LGPD automaticamente.

---

## Pergunta 38 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Relatório no AWS Cost Explorer com download detalhado.

**Por que as outras estão erradas:**
- **A)** Painel de execução não permite segmentação por usuário.
- **B)** AWS Budgets foca em alertas de limite, não relatórios detalhados segmentados.
- **C)** Athena exige exportação manual dos dados de faturamento para o S3 e escrita de queries customizadas — mais complexo que o Cost Explorer nativo.

**Glossário:** AWS Cost Explorer; AWS Budgets; Amazon Athena; Segmentação por usuário/tags.

**Explicação geral:** Cost Explorer permite criar relatórios segmentados (por tag, usuário, conta) e exportá-los diretamente, sendo a via mais simples e eficiente para apoiar orçamento departamental.

**Aplicação na vida real:** Departamentos financeiros usam Cost Explorer com segmentação por tags para descentralizar a responsabilidade orçamentária entre times.

---

## Pergunta 39 — Domínio: Design high-performing architectures
**Resposta correta: B)** DynamoDB + DAX para dados frequentes + exportação nativa para S3 + Athena para consultas históricas.

**Por que as outras estão erradas:**
- **A)** Kinesis Streams/Firehose adicionam complexidade operacional desnecessária para esse requisito.
- **C)** S3 sozinho não atende latência sub-milissegundo para dados frequentes.
- **D)** RDS não garante latência sub-milissegundo nem escala tão bem quanto DynamoDB para esse padrão de acesso.

**Glossário:** DynamoDB Accelerator (DAX); Exportação nativa do DynamoDB para S3; Amazon Athena.

**Explicação geral:** DAX oferece cache em memória com latência de microssegundos para os dados "quentes" de jogos multiplayer; a exportação nativa do DynamoDB para o S3 permite consultas históricas via Athena sem impactar a performance do banco operacional.

**Aplicação na vida real:** Jogos multiplayer com exigência extrema de baixa latência usam DynamoDB+DAX para dados de sessão/estado do jogo em tempo real.

---

## Pergunta 40 — Domínio: Design cost-optimized architectures
**Resposta correta: C)** AWS Backup com plano de backup mensal e política de ciclo de vida (armazenamento frio após 6 meses, retenção de 7 anos).

**Por que as outras estão erradas:**
- **A), B) e D)** Todas envolvem processos manuais ou scripts customizados que aumentam esforço operacional e risco de erro, algo que o AWS Backup gerencia nativamente.

**Glossário:** AWS Backup (plano de backup e política de ciclo de vida); Amazon EventBridge; AWS CLI.

**Explicação geral:** AWS Backup automatiza completamente agendamento, transição para armazenamento frio e retenção de longo prazo para o DynamoDB, sem necessidade de scripts ou orquestração manual.

**Aplicação na vida real:** Aplicações críticas com exigência de retenção regulatória de vários anos (financeiro, saúde) usam AWS Backup como solução centralizada de conformidade.

---

## Pergunta 41 — Domínio: Design secure applications and architectures
**Resposta correta: D)** AWS WAF Regional com regra baseada em taxa, associado ao estágio do API Gateway.

**Por que as outras estão erradas:**
- **A)** Lambda@Edge customizado exige desenvolvimento e manutenção contínua de código.
- **B)** Monitorar métricas e alertar manualmente não previne o ataque automaticamente.
- **C)** TTL longo no CloudFront não mitiga volume excessivo de requisições maliciosas.

**Glossário:** AWS WAF Regional; Regra baseada em taxa (rate-based rule); Web ACL; Ataque de inundação HTTP.

**Explicação geral:** Regras baseadas em taxa do WAF bloqueiam automaticamente IPs que excedem um limite predefinido de requisições, mitigando ataques de inundação HTTP com o menor esforço operacional, sem código customizado.

**Aplicação na vida real:** APIs financeiras expostas publicamente usam WAF com rate-based rules como primeira linha de defesa contra picos anômalos de tráfego.

---

## Pergunta 42 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Chave de condição `aws:PrincipalOrgID` na política do bucket.

**Por que as outras estão erradas:**
- **A)** Rotular cada usuário manualmente não escala e exige manutenção constante.
- **B)** Monitorar eventos via CloudTrail e atualizar a política manualmente é reativo e trabalhoso.
- **D)** `aws:PrincipalOrgPaths` com OUs por departamento adiciona segmentação desnecessária quando o objetivo é restringir a toda a organização.

**Glossário:** aws:PrincipalOrgID; aws:PrincipalOrgPaths; AWS Organizations; Política de bucket.

**Explicação geral:** `aws:PrincipalOrgID` restringe automaticamente o acesso a qualquer identidade pertencente à organização especificada, sem necessidade de atualização manual quando contas são adicionadas/removidas.

**Aplicação na vida real:** Empresas com múltiplas contas usam essa condição para proteger buckets centralizados (relatórios, logs) restringindo o acesso a toda a organização de forma automática e de baixo esforço.

---

## Pergunta 43 — Domínio: Design secure applications and architectures
**Resposta correta: D)** AWS Secrets Manager com rotação nativa configurada para o usuário do RDS.

**Por que as outras estão erradas:**
- **A)** IAM Database Authentication exigiria mudanças significativas de código para suportar tokens.
- **B)** Criar uma Lambda customizada para rotação no Secrets Manager é redundante — o Secrets Manager já oferece rotação nativa.
- **C)** Parameter Store não tem rotação automática nativa.

**Glossário:** AWS Secrets Manager (rotação nativa); IAM Database Authentication; AWS Systems Manager Parameter Store.

**Explicação geral:** Secrets Manager rotaciona credenciais automaticamente sem necessidade de desenvolver funções Lambda customizadas, atendendo ao requisito de mínimo esforço de programação.

**Aplicação na vida real:** Qualquer aplicação com credenciais embutidas no código deve migrar para Secrets Manager com rotação nativa como melhoria de segurança de baixo esforço.

---

## Pergunta 44 — Domínio: Design secure applications and architectures
**Resposta correta: D)** AWS Systems Manager Session Manager.

**Por que as outras estão erradas:**
- **A) e B)** Ainda dependem de gerar/gerenciar chaves SSH temporárias, contrariando o requisito de eliminá-las.
- **C)** Bastion hosts com SSH compartilhado ainda usam chaves SSH e centralizam risco.

**Glossário:** AWS Systems Manager Session Manager; Bastion host; AWS STS; Amazon Cognito (autorizador personalizado).

**Explicação geral:** Session Manager elimina completamente a necessidade de chaves SSH, oferecendo acesso seguro, auditável (integrado ao CloudTrail) e escalável via permissões IAM, sem overhead administrativo de gerenciar chaves.

**Aplicação na vida real:** Ambientes com centenas de instâncias Linux adotam Session Manager como padrão de acesso remoto seguro, eliminando riscos associados a chaves SSH compartilhadas.

---

## Pergunta 45 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** Modo provisionado + DynamoDB Standard-IA.

**Por que as outras estão erradas:**
- **A)** Modo provisionado sem Standard-IA não otimiza custo de armazenamento para dados acessados com menor frequência.
- **C) e D)** Modo on-demand não usa RCUs/WCUs configuráveis nem "capacidade reservada" da forma descrita; tende a custar mais para cargas estáveis e previsíveis.

**Glossário:** DynamoDB modo provisionado; DynamoDB modo on-demand; DynamoDB Standard-IA; RCU/WCU.

**Explicação geral:** Para carga estável e previsível, o modo provisionado permite dimensionar exatamente a capacidade necessária; a classe Standard-IA reduz o custo de armazenamento de dados acessados com menor frequência, mantendo alta durabilidade.

**Aplicação na vida real:** Aplicações de coleta de dados de wearables/IoT com padrão de acesso previsível usam essa combinação para maximizar previsibilidade orçamentária.

---

## Pergunta 46 — Domínio: Design resilient architectures
**Resposta correta: A) e C)** RDS Multi-AZ + réplica de leitura em região secundária; e backup programado + S3 Cross-Region Replication com restauração sob demanda.

**Por que as outras estão erradas:**
- **B)** Aurora Global Database é tecnicamente válido para DR multi-região, mas tem custo/complexidade operacional maiores — não é a opção de menor custo entre as apresentadas.
- **D)** Replicação manual entre instâncias EC2 exige alto esforço operacional e risco de falhas.

**Glossário:** RDS Multi-AZ; Réplica de leitura cross-region; S3 Cross-Region Replication (CRR); Backup & Restore; Aurora Global Database.

**Explicação geral:** Como o enunciado não exige RTO/RPO extremamente baixos, as duas estratégias de menor custo operacional são: (1) Multi-AZ + réplica cross-region no RDS, cobrindo tanto falha local quanto regional; (2) reaproveitar os backups já programados replicando-os via S3 CRR e restaurando sob demanda na região de DR — a estratégia de "Backup & Restore" mais econômica do framework de DR da AWS.

**Aplicação na vida real:** Empresas com orçamento limitado para DR usam backup + CRR como estratégia inicial, evoluindo para soluções com RTO/RPO menores (como Aurora Global) apenas quando o negócio exige.

---

## Pergunta 47 — Domínio: Design high-performing architectures
**Resposta correta: C)** Todas as instâncias na mesma AZ com placement group de estratégia cluster.

**Por que as outras estão erradas:**
- **A) e D)** Distribuir instâncias em múltiplas AZs aumenta latência e gera custo de transferência entre AZs.
- **B)** Placement group de partição também distribui fisicamente as instâncias, priorizando tolerância a falhas em vez de latência mínima.

**Glossário:** Placement group (estratégia cluster); Placement group (estratégia partição); Transferência de dados entre AZs; Taxa de transferência de rede.

**Explicação geral:** Cluster placement group agrupa instâncias fisicamente próximas na mesma AZ, maximizando taxa de transferência de rede e eliminando custos de transferência entre AZs — ideal para banco em memória sensível à latência com altíssimo throughput.

**Aplicação na vida real:** Bancos de dados em memória (Redis, Memcached customizado) de alta performance para trading ou processamento financeiro usam cluster placement groups.

---

## Pergunta 48 — Domínio: Design high-performing architectures
**Resposta correta: C)** Savings Plan para computação (cobre EC2 e Lambda) + Lambda conectada à sub-rede privada das instâncias EC2.

**Por que as outras estão erradas:**
- **A) e D)** Savings Plan específico para EC2 não cobre a economia esperada no aumento de uso do Lambda.
- **B)** Manter Lambda fora da VPC das instâncias aumenta latência de comunicação com o EC2 privado.

**Glossário:** Savings Plan para computação; Savings Plan para EC2; Sub-rede privada; VPC.

**Explicação geral:** Savings Plan para computação cobre tanto EC2 quanto Lambda, maximizando a economia com o crescimento esperado do uso de Lambda; conectar a Lambda à mesma sub-rede privada das instâncias EC2 mantém baixa latência e evita tráfego público.

**Aplicação na vida real:** Arquiteturas híbridas serverless+EC2 que preveem crescimento do uso de Lambda adotam Savings Plans de computação (mais flexíveis que planos específicos por serviço) desde o início.

---

## Pergunta 49 — Domínio: Design high-performing architectures
**Resposta correta: B)** Migrar para Aurora MySQL, substituir réplicas por Réplicas Aurora com Dimensionamento Automático.

**Por que as outras estão erradas:**
- **A)** MySQL em EC2 aumenta esforço operacional sem garantir menor atraso de replicação.
- **C)** DynamoDB exige reescrever modelo de dados e substituir procedimentos armazenados — mudança significativa de código.
- **D)** ElastiCache + substituir procedimentos por Lambda também exige mudanças relevantes na aplicação.

**Glossário:** Amazon Aurora MySQL; Réplica Aurora; Dimensionamento Automático do Aurora; Procedimentos armazenados.

**Explicação geral:** Aurora oferece replicação otimizada com atraso mínimo e é compatível com MySQL (incluindo procedimentos armazenados), permitindo migração com pouquíssima alteração de código e reduzindo drasticamente o atraso de replicação sob picos de carga.

**Aplicação na vida real:** Aplicações web com múltiplas réplicas de leitura no RDS MySQL sofrendo atraso em picos migram para Aurora como solução direta e de baixo esforço.

---

## Pergunta 50 — Domínio: Design high-performing architectures
**Resposta correta: B)** Amazon Athena para consultar os logs no S3 + Amazon QuickSight para visualização.

**Por que as outras estão erradas:**
- **A) e D)** DynamoDB não é adequado para consultas SQL analíticas sobre arquivos de log não estruturados no S3.
- **C)** AWS Glue é ferramenta de ETL, não de visualização — não substitui o QuickSight.

**Glossário:** Amazon Athena; Amazon QuickSight; AWS Glue; Amazon DynamoDB.

**Explicação geral:** Athena consulta diretamente os logs do CloudFront no S3 via SQL sem necessidade de mover dados; QuickSight se conecta ao Athena para criar dashboards interativos — combinação serverless padrão para análise e visualização de logs.

**Aplicação na vida real:** Equipes de operações e produto usam Athena+QuickSight para analisar padrões de tráfego e desempenho de distribuições CloudFront sem infraestrutura de BI dedicada.

---

## Pergunta 51 — Domínio: Design cost-optimized architectures
**Resposta correta: A)** Parar a instância RDS quando os testes terminam e reiniciar quando necessário.

**Por que as outras estão erradas:**
- **B)** Redimensionar a instância para menor/maior gera downtime e complexidade operacional desnecessária.
- **C)** RDS não suporta Auto Scaling nativo de instância de banco.
- **D)** Snapshot + restauração é mais lento e complexo que simplesmente parar/iniciar a instância.

**Glossário:** Instância RDS parada (stopped); Modificação de instância; Snapshot; Auto Scaling (não aplicável a instâncias RDS).

**Explicação geral:** Parar a instância elimina custos de computação enquanto preserva dados e configuração, sendo reiniciada rapidamente sem perda de desempenho quando os testes recomeçam — a solução mais simples e econômica para uso intermitente e previsível.

**Aplicação na vida real:** Ambientes de teste/homologação usados apenas em janelas específicas (ex.: testes semanais) sempre adotam start/stop programado como primeira otimização de custo.

---

## Pergunta 52 — Domínio: Design resilient architectures
**Resposta correta: B) e D)** Réplica de leitura em outra AZ para relatórios + Multi-AZ para alta disponibilidade/recuperação automatizada.

**Por que as outras estão erradas:**
- **A)** Snapshot + restauração manual não oferece failover automático.
- **C)** RDS Custom não resolve diretamente disponibilidade nem desempenho de relatórios.
- **E)** RDS Proxy não isola/descarrega consultas de relatório da instância principal.

**Glossário:** RDS Multi-AZ; Réplica de leitura; RDS Custom; RDS Proxy.

**Explicação geral:** Multi-AZ resolve o requisito de alta disponibilidade/recuperação automatizada; a réplica de leitura dedicada para relatórios resolve a degradação de latência causada pelo processamento de relatórios na instância principal — dois problemas distintos, duas soluções complementares.

**Aplicação na vida real:** Bancos SQL Server de produção com relatórios ocasionais pesados adotam Multi-AZ + réplica de leitura para isolar cargas analíticas sem sacrificar disponibilidade.

---

## Pergunta 53 — Domínio: Design high-performing architectures
**Resposta correta: A) e C)** Refatorar para EC2 + Tomcat + JDBC nativo; ou duas Lambdas integradas via SQS.

**Por que as outras estão erradas:**
- **B)** Trocar Aurora por DynamoDB+DAX exige reescrever completamente o modelo de dados, fugindo do requisito de manter o Aurora PostgreSQL.
- **D)** SNS não oferece o mesmo controle de fluxo/desacoplamento que o SQS para mitigar limitações de concorrência do Lambda.

**Glossário:** AWS Lambda (cotas de execução); Amazon EC2 + Apache Tomcat; Amazon SQS; Amazon SNS; JDBC.

**Explicação geral:** Duas abordagens resolvem o excesso de volume: migrar o processamento para EC2 (controle total de recursos, sem limite de cota Lambda) ou desacoplar via SQS entre duas Lambdas (recepção e carga), controlando o fluxo de processamento sem sobrecarregar cotas de concorrência.

**Aplicação na vida real:** Cargas de trabalho que crescem além da capacidade prática do Lambda geralmente migram para SQS+Lambda desacoplado antes de considerar reescrever tudo para EC2.

---

## Pergunta 54 — Domínio: Design high-performing architectures
**Resposta correta: C) e E)** Réplica de leitura para o RDS + distribuição CloudFront.

**Por que as outras estão erradas:**
- **A)** Multi-AZ melhora disponibilidade, não performance de leitura.
- **B)** Redshift é data warehouse analítico, não serve para OLTP.
- **D)** S3 não hospeda conteúdo dinâmico/processamento em tempo real.

**Glossário:** RDS Multi-AZ; Réplica de leitura; Amazon CloudFront; Amazon Redshift; OLTP.

**Explicação geral:** CloudFront acelera a entrega de todo o conteúdo (estático e dinâmico cacheável) via edge locations; a réplica de leitura descarrega consultas do banco principal — juntas resolvem lentidão sem comprometer escalabilidade.

**Aplicação na vida real:** E-commerces em crescimento acelerado combinam CDN + read replicas como primeira resposta a lentidão de carregamento sob alto tráfego.

---

## Pergunta 55 — Domínio: Design secure applications and architectures
**Resposta correta: A)** Criar os volumes EBS já criptografados e anexá-los às instâncias.

**Por que as outras estão erradas:**
- **B)** Política de chave KMS controla permissões de uso da chave, não ativa criptografia automaticamente nos volumes.
- **C)** Etiquetas (tags) são apenas metadados, não aplicam criptografia.
- **D)** Funções IAM controlam permissões de acesso, não configuram criptografia do volume.

**Glossário:** Volume EBS criptografado; AWS KMS (política de chave); Etiquetas (tags); IAM Role.

**Explicação geral:** A criptografia deve ser definida diretamente na criação do volume EBS (ou via criptografia padrão da conta) — nenhum outro mecanismo (tag, IAM role, política de chave isolada) ativa a criptografia automaticamente.

**Aplicação na vida real:** Toda nova aplicação com dados sensíveis em EBS deve criar volumes já criptografados desde o início, ou habilitar a criptografia padrão da conta para garantir cobertura automática.

---

## Pergunta 56 — Domínio: Design secure applications and architectures
**Resposta correta: D)** AWS Config com as regras apropriadas para monitorar/auditar configurações do S3.

**Por que as outras estão erradas:**
- **A)** Trusted Advisor dá recomendações pontuais, não monitoramento contínuo.
- **B)** Log de acesso + EventBridge monitora atividade de acesso, não mudanças de configuração.
- **C)** Amazon Inspector é voltado a vulnerabilidades em EC2/contêineres, não configurações de bucket S3.

**Glossário:** AWS Config; AWS Trusted Advisor; Amazon Inspector; Log de acesso do S3.

**Explicação geral:** AWS Config monitora continuamente as configurações dos buckets S3 e avalia conformidade contra regras definidas, detectando alterações não autorizadas em tempo real — função central desse serviço.

**Aplicação na vida real:** Times de governança usam AWS Config com regras como "bucket deve ter criptografia habilitada" ou "acesso público deve estar bloqueado" para garantir conformidade contínua.

---

## Pergunta 57 — Domínio: Design secure applications and architectures
**Resposta correta: B)** Regra de entrada no security group do RDS permitindo tráfego do security group da camada web.

**Por que as outras estão erradas:**
- **A)** ACLs de rede padrão já permitem todo tráfego dentro da VPC — não é a causa do problema.
- **C)** Não há necessidade de VPCs separadas/peering, já que ambas as camadas estão na mesma VPC.
- **D)** Tabela de rotas padrão já permite comunicação entre sub-redes da mesma VPC.

**Glossário:** Security Group (stateful); ACL de rede (stateless); Tabela de rotas; VPC peering.

**Explicação geral:** Security groups exigem regra explícita de entrada para permitir tráfego — mesmo com ACLs/rotas em estado padrão (que já permitem tráfego), o SG do RDS bloqueia por padrão qualquer tráfego não explicitamente liberado, sendo essa a causa mais comum de falha de conectividade nesse cenário.

**Aplicação na vida real:** Esse é o erro mais comum em arquiteturas de duas camadas recém-implantadas: esquecer de liberar a porta do banco no SG do RDS para o SG da camada de aplicação.

---

## Pergunta 58 — Domínio: Design high-performing architectures
**Resposta correta: A)** CloudFront com o bucket S3 como origem + URLs assinadas do CloudFront.

**Por que as outras estão erradas:**
- **B)** Streaming customizado na aplicação aumenta complexidade sem necessariamente melhorar performance/custo.
- **C)** S3 Transfer Acceleration otimiza upload, não download recorrente para múltiplos clientes.
- **D)** Replicação cross-region (CRR) aumenta custo de armazenamento/complexidade sem o mesmo benefício de cache do CloudFront.

**Glossário:** Amazon CloudFront; URLs assinadas do CloudFront; S3 Transfer Acceleration; S3 Cross-Region Replication (CRR).

**Explicação geral:** CloudFront faz cache dos datasets em edge locations próximas aos clientes na América do Norte e Europa, reduzindo tanto a latência de download quanto os custos de transferência de dados diretamente do S3 — solução mais eficiente que replicar buckets ou acelerar uploads.

**Aplicação na vida real:** Empresas que vendem datasets grandes para clientes de IA/ML globalmente usam CloudFront + URLs assinadas para acelerar downloads e reduzir custo de transferência simultaneamente.

---

## Pergunta 59 — Domínio: Design secure applications and architectures
**Resposta correta: A)** AWS SSO (IAM Identity Center) + confiança bidirecional entre AD local e AWS Managed Microsoft AD via AWS Directory Service.

**Por que as outras estão erradas:**
- **B)** Sincronizar usuários manualmente no IAM não mantém o AD local como fonte principal e adiciona esforço manual.
- **C)** Confiança unidirecional não permite autenticação bidirecional necessária para o SSO funcionar corretamente.
- **D)** Confiança de floresta bidirecional é mais complexa que o necessário para a maioria dos casos.
- **E)** IdP local adicional é redundante e desnecessariamente custoso.

**Glossário:** AWS SSO (IAM Identity Center); AWS Directory Service; AWS Managed Microsoft AD; Confiança bidirecional (two-way trust); Confiança de floresta.

**Explicação geral:** A confiança bidirecional entre o AD local e o AWS Managed Microsoft AD permite que o AD local continue como fonte de identidade principal, enquanto o AWS SSO oferece logon único gerenciado em todas as contas da organização.

**Aplicação na vida real:** Empresas com AD corporativo já estabelecido, migrando para múltiplas contas AWS via Organizations, usam essa integração para preservar credenciais e políticas de identidade existentes.

---

## Pergunta 60 — Domínio: Design secure applications and architectures
**Resposta correta: D)** Nova chave KMS + Secrets Manager com segredo associado ao cluster Aurora + rotação personalizada de 14 dias.

**Por que as outras estão erradas:**
- **A), B) e C)** Todas envolvem armazenamento em S3/EFS/Parameter Store com funções Lambda customizadas para rotação — o Secrets Manager já oferece essa funcionalidade nativamente, tornando essas opções desnecessariamente complexas.

**Glossário:** AWS Secrets Manager (rotação nativa integrada ao Aurora); AWS KMS; Amazon Aurora MySQL.

**Explicação geral:** Secrets Manager, integrado nativamente ao Aurora, permite criptografia via KMS e configuração de período de rotação personalizado (14 dias) sem qualquer código ou função Lambda customizada — a solução de menor esforço operacional por definição.

**Aplicação na vida real:** Qualquer requisito de rotação de credenciais de banco de dados gerenciado (Aurora, RDS) deve usar Secrets Manager como primeira opção, evitando soluções customizadas com Lambda.

---

## Pergunta 61 — Domínio: Design secure applications and architectures
**Resposta correta: C) e D)** DynamoDB para armazenar dados hierárquicos com baixa latência + Macie integrado a EventBridge e SNS para notificações mensais.

**Por que as outras estão erradas:**
- **A)** Usar Lambda para processar eventos do Macie (em vez de SNS direto) adiciona complexidade desnecessária para o requisito de notificação por e-mail.
- **B)** Redshift não é otimizado para baixa latência em consultas de alto tráfego transacional.
- **E)** Athena + QuickSight são para análise/visualização, não para o requisito central de armazenamento de baixa latência.

**Glossário:** Amazon DynamoDB (dados hierárquicos); Amazon Macie; Amazon EventBridge; Amazon SNS.

**Explicação geral:** DynamoDB atende à necessidade de baixa latência em consultas de alto tráfego para dados hierárquicos; Macie identifica informações financeiras sensíveis automaticamente, e a integração direta com SNS via EventBridge entrega as notificações mensais sem processamento adicional.

**Aplicação na vida real:** Sistemas de RH que armazenam dados sensíveis de funcionários usam DynamoDB para performance e Macie+SNS para monitoramento contínuo de exposição de dados financeiros.

---

## Pergunta 62 — Domínio: Design secure applications and architectures
**Resposta correta: D)** Filtros de dados para segurança em nível de linha e célula no Lake Formation.

**Por que as outras estão erradas:**
- **A)** IAM role com permissões de tabela não oferece granularidade em nível de linha/célula.
- **B) e C)** Usar Lambda para remover dados sensíveis (antes ou depois da ingestão) é reativo/manual e não oferece controle de acesso em tempo real tão eficiente quanto os recursos nativos do Lake Formation.

**Glossário:** AWS Lake Formation; Segurança em nível de linha; Segurança em nível de célula; AWS Lambda.

**Explicação geral:** O Lake Formation oferece nativamente controle granular de acesso por linha e célula, permitindo que diferentes usuários vejam apenas os dados aos quais têm permissão, sem duplicar, mascarar ou remover dados fisicamente.

**Aplicação na vida real:** Data lakes corporativos que combinam dados de RH, financeiro e vendas usam segurança em nível de linha/célula no Lake Formation para que cada equipe veja apenas o que precisa, sem múltiplas cópias dos dados.

---

## Pergunta 63 — Domínio: Design resilient architectures
**Resposta correta: D)** Fila SQS: confirma recebimento imediatamente e processa a miniatura de forma assíncrona em segundo plano.

**Por que as outras estão erradas:**
- **A)** Step Functions notificaria o usuário só após a miniatura pronta, não confirma recebimento imediato.
- **B)** Lambda pode exceder o tempo de execução (até 60s de geração) e também só notificaria após concluir.
- **C)** SNS com assinaturas notificaria apenas após a miniatura ser gerada, não confirma recebimento imediato.

**Glossário:** Amazon SQS; Processamento assíncrono; AWS Step Functions; Amazon SNS.

**Explicação geral:** SQS desacopla a confirmação imediata do recebimento da imagem do processamento (que pode levar até 60s), atendendo exatamente ao requisito de resposta rápida com geração assíncrona da miniatura.

**Aplicação na vida real:** Apps de upload de mídia com processamento demorado (compressão, geração de miniatura, moderação) sempre confirmam o recebimento imediatamente via fila, notificando o resultado do processamento depois.

---

## Pergunta 64 — Domínio: Design secure applications and architectures
**Resposta correta: D)** Endpoint VPC do tipo Gateway para o S3.

**Por que as outras estão erradas:**
- **A)** Zona hospedada privada do Route 53 gerencia DNS, não impede que o tráfego passe pela internet.
- **B)** VPN Site-to-Site conecta redes on-premises à AWS, não é aplicável entre recursos internos da AWS (EC2 e S3).
- **C)** NAT Gateway ainda envolve rota para a internet pública.

**Glossário:** VPC Endpoint (Gateway); NAT Gateway; VPN Site-to-Site; Amazon Route 53 (zona hospedada privada).

**Explicação geral:** O Gateway Endpoint para S3 é a única opção que roteia o tráfego entre EC2 e S3 inteiramente pela rede privada da AWS, atendendo à exigência de que o tráfego não passe pela internet.

**Aplicação na vida real:** Qualquer aplicação com requisito de conformidade "nenhum tráfego pela internet" ao acessar S3 usa VPC Gateway Endpoint como solução padrão.

---

## Pergunta 65 — Domínio: Design high-performing architectures
**Resposta correta: A) e C)** CloudFront para conteúdo estático + SQS para solicitações de venda + Auto Scaling para as instâncias EC2 da API (ambas as opções descrevem essa combinação com pequenas variações).

**Por que as outras estão erradas:**
- **B)** Aumentar instâncias manualmente não escala automaticamente para picos de lançamento.
- **D)** Balanceador de carga adicional + RDS para armazenar solicitações não resolve o processamento assíncrono nem a escalabilidade elástica necessária.
- **E)** ElastiCache na frente do ALB não substitui a necessidade de desacoplamento via fila para garantir que todas as vendas sejam processadas.

**Glossário:** Amazon CloudFront; Amazon SQS; Auto Scaling; Application Load Balancer; Amazon ElastiCache.

**Explicação geral:** CloudFront reduz a carga de conteúdo estático na origem; SQS garante que nenhuma solicitação de venda seja perdida mesmo sob picos extremos, permitindo processamento assíncrono confiável; Auto Scaling ajusta a capacidade da API automaticamente conforme a demanda de lançamentos de produtos.

**Aplicação na vida real:** Lançamentos de produtos com pico monumental de tráfego (ex.: drops de sneakers, ingressos) sempre usam fila de desacoplamento (SQS) para garantir que nenhuma venda seja perdida, mesmo que o processamento leve mais tempo durante o pico.
