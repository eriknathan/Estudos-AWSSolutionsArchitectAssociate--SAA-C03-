# Simulado 03 - AWS Solutions Architect Associate (SAA-C03) - Respostas e Explicações

## 📋 Gabarito

| Pergunta | Resposta | Pergunta | Resposta | Pergunta | Resposta |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 1 | A, E | 23 | D | 45 | C |
| 2 | C | 24 | D | 46 | D |
| 3 | C | 25 | B | 47 | B |
| 4 | A | 26 | C | 48 | B, D |
| 5 | A | 27 | D | 49 | B |
| 6 | A | 28 | B, C | 50 | A, C, F |
| 7 | B | 29 | A, D | 51 | D |
| 8 | C | 30 | A | 52 | B |
| 9 | B | 31 | A | 53 | A, C |
| 10 | B | 32 | B | 54 | C |
| 11 | A | 33 | D | 55 | B |
| 12 | C | 34 | B | 56 | B, E |
| 13 | B | 35 | C | 57 | B |
| 14 | B | 36 | C | 58 | B |
| 15 | D | 37 | D | 59 | A, B |
| 16 | B | 38 | B | 60 | A |
| 17 | D | 39 | A, C | 61 | D |
| 18 | D | 40 | A, E | 62 | B |
| 19 | A | 41 | A, F | 63 | D |
| 20 | A | 42 | D | 64 | C |
| 21 | B | 43 | D | 65 | D |
| 22 | C, D | 44 | C | | |

---

## Pergunta 1 — Domínio: Design secure applications and architectures
**Resposta correta: A) e E)** Os usuários não podem encerrar instâncias EC2 na us-west-2 quando o IP for 192.168.1.100; podem encerrar em todas as demais regiões, exceto nessa condição específica.

**Por que as outras estão erradas:**
- **B)** A restrição vale só para us-west-2, não para todas as regiões.
- **C)** A política não concede explicitamente permissão a outro IP — apenas nega sob a condição específica.
- **D)** Ignora a condição de negação existente na política.

**Glossário:** IAM Policy; Condição de política (Condition); Endereço IP de origem; região us-west-2.

**Explicação geral:** A política nega o encerramento de instâncias apenas quando duas condições se combinam (região us-west-2 + IP 192.168.1.100). Fora dessa combinação exata, a ação permanece permitida.

**Aplicação na vida real:** Restringir ações destrutivas a partir de IPs/regiões específicas é comum para proteger ambientes de produção contra encerramentos acidentais feitos de fora do escritório ou de VPNs não autorizadas.

---

## Pergunta 2 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Amazon Textract para extrair texto + Amazon Comprehend Medical para identificar PHI.

**Por que as outras estão erradas:**
- **A)** Bibliotecas Python customizadas aumentam esforço de desenvolvimento e manutenção.
- **B)** Rekognition é para imagem/vídeo, não extração de texto de documentos.
- **D)** SageMaker exigiria treinar um modelo próprio, desnecessário quando já existe um serviço pronto (Comprehend Medical).

**Glossário:** Amazon Textract; Amazon Comprehend Medical; PHI; Amazon Rekognition; Amazon SageMaker.

**Explicação geral:** Textract extrai texto de PDFs/imagens; Comprehend Medical é especializado em identificar PHI automaticamente, sem necessidade de treinar ou manter modelos customizados.

**Aplicação na vida real:** Hospitais e clínicas usam essa combinação para automatizar a triagem de documentos digitalizados, reduzindo esforço manual em auditorias de compliance HIPAA/LGPD.

---

## Pergunta 3 — Domínio: Design high-performing architectures
**Resposta correta: C)** Réplicas de leitura com os mesmos recursos de computação e armazenamento da origem.

**Por que as outras estão erradas:**
- **A) e D)** Multi-AZ é para disponibilidade/failover, não para distribuir leitura; a instância secundária fica em standby e não atende consultas.
- **B)** Réplicas subdimensionadas geram gargalo.

**Glossário:** Réplica de leitura; RDS Multi-AZ; Zona de disponibilidade.

**Explicação geral:** Réplicas de leitura descarregam consultas do banco primário; devem ter capacidade equivalente à origem para suportar adequadamente o volume de leitura.

**Aplicação na vida real:** Scripts de relatório/BI que rodam consultas pesadas devem ser direcionados a réplicas de leitura, preservando a performance do banco principal para a aplicação operacional.

---

## Pergunta 4 — Domínio: Design resilient architectures
**Resposta correta: A)** Substituir o NLB por um ALB com health check HTTP + Auto Scaling substitui instâncias não saudáveis.

**Por que as outras estão erradas:**
- **B)** Cron job local é script customizado, contraria o requisito.
- **C)** NLB não suporta health check HTTP nativo (só TCP/camada 4).
- **D)** `UnhealthyHostCount` do NLB não reflete falhas de aplicação HTTP.

**Glossário:** Network Load Balancer; Application Load Balancer; Health check HTTP; Auto Scaling.

**Explicação geral:** Apenas o ALB inspeciona o conteúdo HTTP das respostas; combinado com Auto Scaling, substitui automaticamente instâncias com falha de aplicação, sem scripts customizados.

**Aplicação na vida real:** Aplicações web que retornam erros 5xx sem derrubar o processo do sistema operacional só são detectadas por health checks de camada 7 — daí a necessidade do ALB.

---

## Pergunta 5 — Domínio: Design resilient architectures
**Resposta correta: A)** Migrar a fila padrão para FIFO com ID de desduplicação de mensagens.

**Por que as outras estão erradas:**
- **B)** Visibility timeout evita reentrega prematura, mas não elimina duplicidade inerente à fila padrão.
- **C)** Excluir a mensagem antes de processar arrisca perda de dados em caso de falha.
- **D)** Long polling reduz custo/latência, não duplicidade.

**Glossário:** SQS padrão; SQS FIFO; Message Deduplication ID; Visibility Timeout.

**Explicação geral:** Filas padrão entregam "pelo menos uma vez" e podem duplicar mensagens; FIFO com deduplication ID garante entrega exatamente uma vez.

**Aplicação na vida real:** Notificações de e-mail/SMS disparadas por eventos S3 devem usar FIFO quando duplicidade é inaceitável para a experiência do usuário.

---

## Pergunta 6 — Domínio: Design high-performing architectures
**Resposta correta: A)** AWS Snowball Edge Storage Optimized.

**Por que as outras estão erradas:**
- **B)** DataSync depende de rede, indisponível neste cenário.
- **C)** Snowcone tem capacidade menor (~8 TB), insuficiente para 50 TB.
- **D)** Computação EC2 integrada é desnecessária, já que a transformação pode ser pausada e retomada na AWS depois da transferência.

**Glossário:** AWS Snowball Edge Storage Optimized; AWS Snowcone; AWS DataSync; AWS Glue.

**Explicação geral:** Sem largura de banda disponível, o transporte físico via Snowball é a única forma de iniciar a migração rapidamente; a transformação pode ser retomada na AWS via Glue após a ingestão.

**Aplicação na vida real:** Migrações de grandes volumes a partir de sites com rede limitada (fábricas, filiais remotas) usam Snowball para não impactar operações locais.

---

## Pergunta 7 — Domínio: Design resilient architectures
**Resposta correta: B)** Direct Connect como conexão principal + VPN como backup.

**Por que as outras estão erradas:**
- **A)** VPN não garante a baixa latência exigida para cargas críticas.
- **C)** Não existe recurso nativo de failover automático via CLI para provisionar uma segunda conexão Direct Connect.
- **D)** Duas conexões Direct Connect aumentam custo, contrariando o requisito de redução de despesas.

**Glossário:** AWS Direct Connect; VPN Site-to-Site; Failover; Latência.

**Explicação geral:** Combinar Direct Connect (principal, baixa latência) com VPN (backup, mais barata) equilibra confiabilidade e custo, aceitando maior latência apenas durante uma falha.

**Aplicação na vida real:** Arquiteturas híbridas corporativas usam esse par como padrão de resiliência de conectividade custo-eficiente.

---

## Pergunta 8 — Domínio: Design cost-optimized architectures
**Resposta correta: C)** Standard → Standard-IA após 30 dias, excluir após 4 anos.

**Por que as outras estão erradas:**
- **A)** Glacier não oferece acesso imediato, exigido pelos dados críticos.
- **B)** A política exige exclusão após 4 anos, não arquivamento adicional em Glacier.
- **D)** One Zone-IA tem menor durabilidade (uma única AZ), inadequado para dados críticos.

**Glossário:** S3 Standard-IA; S3 One Zone-IA; S3 Glacier; Ciclo de vida do S3.

**Explicação geral:** Standard-IA mantém acesso imediato e alta durabilidade multi-AZ a custo menor que Standard — ideal quando o acesso cai após 30 dias mas ainda precisa ser instantâneo.

**Aplicação na vida real:** Documentos regulatórios acessados intensamente só no primeiro mês e mantidos por anos usam esse padrão de lifecycle.

---

## Pergunta 9 — Domínio: Design high-performing architectures
**Resposta correta: B)** Amazon FSx for Windows File Server na AWS, migrando os dados diretamente para lá.

**Por que as outras estão erradas:**
- **A)** Usar FSx + FSx File Gateway on-premises adiciona complexidade operacional desnecessária para este cenário.
- **C) e D)** S3 File Gateway exige reconfiguração dos padrões de acesso existentes e não oferece a mesma latência/compatibilidade SMB nativa do FSx.

**Glossário:** Amazon FSx for Windows File Server; SMB; VPN Site-to-Site; Active Directory.

**Explicação geral:** Migrar diretamente para o FSx for Windows File Server preserva compatibilidade total com SMB/AD, com baixa latência e mínima mudança nos padrões de acesso.

**Aplicação na vida real:** Substituição de file servers Windows corporativos por um serviço gerenciado equivalente, mantendo permissões NTFS e integração com o domínio.

---

## Pergunta 10 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** AWS Secrets Manager com rotação automática + permissão IAM na role da EC2.

**Por que as outras estão erradas:**
- **A) e C)** S3/Parameter Store não têm rotação automática nativa, exigindo Lambda customizada — mais esforço operacional.
- **D)** Arquivo local + cron manual é processo manual, sujeito a erro e exposição de credenciais.

**Glossário:** AWS Secrets Manager; AWS Systems Manager Parameter Store; Amazon RDS; IAM Role.

**Explicação geral:** Secrets Manager é o único serviço com rotação automática nativa integrada ao RDS, eliminando codificação de credenciais e automação customizada.

**Aplicação na vida real:** Qualquer aplicação que acesse um banco de dados deve buscar credenciais do Secrets Manager em vez de tê-las hardcoded, atendendo exigências de segurança e auditoria.

---

## Pergunta 11 — Domínio: Design secure applications and architectures
**Resposta correta: A)** AWS Secrets Manager + permissões IAM para os servidores web acessarem o segredo.

**Por que as outras estão erradas:**
- **B)** OpsCenter é para gestão de itens operacionais, não armazenamento de segredos.
- **C)** S3 não oferece rotação automática nativa nem é a prática recomendada para segredos.
- **D)** Gerenciar chaves KMS localmente para descriptografia manual aumenta complexidade e não automatiza rotação.

**Glossário:** AWS Secrets Manager; AWS Systems Manager OpsCenter; Amazon S3; AWS KMS.

**Explicação geral:** Secrets Manager centraliza armazenamento, controle de acesso via IAM e rotação automática das credenciais do PostgreSQL Multi-AZ, atendendo segurança e regularidade de rotação exigidas.

**Aplicação na vida real:** Servidores web que consultam bancos com frequência devem obter credenciais dinamicamente do Secrets Manager, nunca embutidas em código ou arquivos de configuração.

---

## Pergunta 12 — Domínio: Design high-performing architectures
**Resposta correta: C)** Criar réplica de leitura e direcionar o script exclusivamente a ela.

**Por que as outras estão erradas:**
- **A)** Multi-AZ melhora disponibilidade, não desempenho de leitura.
- **B)** Exportação manual é ineficiente e não automatizada.
- **D)** ElastiCache não é eficiente para consultas de dados novos e dinâmicos gerados diariamente.

**Glossário:** Réplica de leitura; Amazon RDS Single-AZ; Amazon ElastiCache.

**Explicação geral:** Isolar o script analítico em uma réplica de leitura evita que consultas pesadas de relatório degradem o banco principal usado pelos usuários.

**Aplicação na vida real:** Relatórios agendados (contagens, agregações) devem sempre rodar contra réplicas, nunca contra a instância de produção primária.

---

## Pergunta 13 — Domínio: Design secure applications and architectures
**Resposta correta: B)** Mover as instâncias para sub-redes privadas + VPC Endpoint (gateway) para S3.

**Por que as outras estão erradas:**
- **A)** NAT Gateway ainda envolve rota pública, não é 100% privado.
- **C)** Restringir apenas o security group não muda a rota do tráfego, que continua saindo pela internet.
- **D)** Direct Connect é desnecessário e mais caro para tráfego interno VPC↔S3.

**Glossário:** VPC Gateway Endpoint; Sub-rede privada; NAT Gateway; AWS Direct Connect.

**Explicação geral:** Apenas o VPC Endpoint (tipo gateway) elimina completamente a saída para a internet no acesso ao S3, atendendo à exigência regulatória de rota 100% privada.

**Aplicação na vida real:** Empresas de saúde/finanças usam VPC Endpoints para atender exigências de tráfego interno sem exposição pública (HIPAA, LGPD, PCI-DSS).

---

## Pergunta 14 — Domínio: Design high-performing architectures
**Resposta correta: B)** Amazon FSx for Lustre.

**Por que as outras estão erradas:**
- **A)** EFS não suporta o protocolo Lustre nativamente.
- **C)** EC2 Windows com compartilhamento de arquivos não é totalmente gerenciado nem compatível com Lustre.
- **D)** Storage Gateway não suporta o protocolo Lustre.

**Glossário:** Amazon FSx for Lustre; Amazon EFS; AWS Storage Gateway.

**Explicação geral:** FSx for Lustre é o único serviço totalmente gerenciado com suporte nativo ao protocolo Lustre, exigido para clientes Lustre em cargas de análise de dados em grande escala.

**Aplicação na vida real:** Cargas de HPC e análise científica que dependem de clientes Lustre usam FSx for Lustre como sistema de arquivos compartilhado de alto desempenho.

---

## Pergunta 15 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Salvar PDFs no S3, evento PUT dispara Lambda que converte para JPG e grava de volta no S3.

**Por que as outras estão erradas:**
- **A)** DynamoDB não é adequado para armazenar arquivos binários grandes.
- **B) e C)** Elastic Beanstalk com EC2+EBS/EFS aumenta custo e complexidade de gestão comparado à solução serverless.

**Glossário:** Amazon S3; AWS Lambda; Evento S3 PUT; Amazon DynamoDB; AWS Elastic Beanstalk.

**Explicação geral:** S3 + Lambda oferece arquitetura serverless que escala automaticamente com o crescimento da base de usuários, sem custo fixo de infraestrutura ociosa.

**Aplicação na vida real:** Serviços de conversão de arquivos sob demanda (PDF→imagem, transcodificação) usam esse padrão evento-driven amplamente em plataformas SaaS.

---

## Pergunta 16 — Domínio: Design resilient architectures
**Resposta correta: B)** ASG multi-AZ + Aurora PostgreSQL Multi-AZ com failover automático + RDS Proxy.

**Por que as outras estão erradas:**
- **A)** Multi-região com S3+Lambda é complexidade desnecessária para alta disponibilidade regional.
- **C)** Snapshots horários não garantem RTO/RPO baixos, gera perda de dados entre snapshots.
- **D)** Multi-região via S3/Lambda não é adequado para dados transacionais.

**Glossário:** Auto Scaling Group; Amazon Aurora PostgreSQL Multi-AZ; Amazon RDS Proxy; Failover automático.

**Explicação geral:** Distribuir o ASG entre AZs, habilitar Multi-AZ no Aurora e usar RDS Proxy minimiza downtime e perda de dados com o menor esforço operacional, sem exigir arquitetura multi-região.

**Aplicação na vida real:** Aplicações críticas de e-commerce adotam essa combinação como padrão básico de resiliência regional antes de considerar DR multi-região.

---

## Pergunta 17 — Domínio: Design resilient architectures
**Resposta correta: D)** S3 → notificação para SQS → Lambda processa e grava JSON no DynamoDB.

**Por que as outras estão erradas:**
- **A)** Usar EC2 para ler a fila aumenta esforço operacional comparado a uma Lambda.
- **B)** EMR é voltado a processamento batch pesado, não a pequenos arquivos com baixa latência.
- **C)** Kinesis Data Streams + Aurora é mais complexo que o necessário para processamento simples e rápido.

**Glossário:** Amazon S3; Amazon SQS; AWS Lambda; Amazon DynamoDB; Amazon EMR; Amazon Kinesis Data Streams.

**Explicação geral:** SQS + Lambda oferece baixa latência e escalabilidade automática para cargas variáveis de pequenos arquivos, sem custo fixo de infraestrutura.

**Aplicação na vida real:** Pipelines de processamento leve e imediato (conversão de formato, validação) usam esse padrão S3→SQS→Lambda→DynamoDB.

---

## Pergunta 18 — Domínio: Design resilient architectures
**Resposta correta: D)** SQS FIFO como buffer + Lambda consumidora grava no banco quando disponível.

**Por que as outras estão erradas:**
- **A)** Armazenamento local (`/tmp`) da Lambda é efêmero e não confiável entre invocações.
- **B)** Aumentar timeout + retry não resolve indisponibilidade prolongada do banco durante updates.
- **C)** RDS Proxy otimiza conexões, mas não resolve indisponibilidade total do banco durante manutenção.

**Glossário:** Amazon SQS FIFO; AWS Lambda; Amazon Aurora MySQL; Amazon RDS Proxy.

**Explicação geral:** A fila SQS FIFO retém as mensagens com segurança e ordem durante a janela de indisponibilidade do banco; uma Lambda consumidora grava os dados assim que a conexão é restabelecida.

**Aplicação na vida real:** Sistemas que não podem perder dados durante manutenções programadas de banco usam filas como camada de buffer resiliente.

---

## Pergunta 19 — Domínio: Design secure applications and architectures
**Resposta correta: A)** AWS DataSync sobre AWS Direct Connect.

**Por que as outras estão erradas:**
- **B) e C)** Tráfego pela internet pública expõe dados confidenciais a riscos de interceptação.
- **D)** DMS é voltado a bancos de dados relacionais, não a grandes volumes de arquivos de um sistema de arquivos local.

**Glossário:** AWS DataSync; AWS Direct Connect; AWS DMS; Dados confidenciais.

**Explicação geral:** DataSync automatiza e acelera a transferência de arquivos; combinado ao Direct Connect, garante conexão privada, segura e de baixa latência para dados sensíveis de IoT.

**Aplicação na vida real:** Indústrias 4.0 que centralizam dados de sensores de múltiplas fábricas usam DataSync + Direct Connect para migração contínua e segura.

---

## Pergunta 20 — Domínio: Design secure applications and architectures
**Resposta correta: A)** S3 Object Lock modo Compliance + Legal Hold + permissões IAM específicas para remover o hold e excluir.

**Por que as outras estão erradas:**
- **B)** Modo Governance permite que usuários com permissão especial sobrescrevam a retenção — menos rígido que exigido.
- **C)** CloudTrail apenas audita, não impede modificação/exclusão.
- **D)** Restringir só `s3:DeleteObject` via IAM não impede alteração se o Object Lock não estiver configurado.
- **E)** S3 Glacier não suporta Object Lock diretamente da forma exigida.

**Glossário:** S3 Object Lock; Modo Compliance; Legal Hold; Versionamento S3; Políticas WORM.

**Explicação geral:** Compliance + Legal Hold torna os objetos imutáveis por tempo indefinido; apenas usuários com permissões IAM específicas (remover hold + deletar) podem excluir, atendendo exatamente ao requisito.

**Aplicação na vida real:** Retenção de documentos regulatórios com prazo indefinido e controle de quem pode eventualmente excluir é típica de setores financeiro e jurídico.

---

## Pergunta 21 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** Amazon Comprehend integrado ao S3, com Lambda acionada por upload processando sob demanda.

**Por que as outras estão erradas:**
- **A)** EMR é voltado a processamento batch, gerando custo e complexidade desnecessários.
- **C) e D)** Manter instâncias EC2 ativas (fixas ou com Auto Scaling) gera custo mesmo em baixa demanda, ao contrário do modelo serverless sob demanda.

**Glossário:** Amazon Comprehend; AWS Lambda; Amazon S3; Amazon EMR; Amazon EC2 Auto Scaling.

**Explicação geral:** Processar sob demanda via Lambda acionada por upload no S3 elimina custo de infraestrutura ociosa e escala automaticamente durante picos de campanhas/feriados.

**Aplicação na vida real:** Análise de sentimento de reviews de e-commerce com volume sazonal usa esse padrão serverless para pagar apenas pelo processamento efetivo.

---

## Pergunta 22 — Domínio: Design secure applications and architectures
**Resposta correta: C) e D)** VPC Gateway Endpoint para S3 + bucket policy restringindo o acesso à camada de aplicação na VPC.

**Por que as outras estão erradas:**
- **A)** Tornar objetos públicos expõe dados sensíveis.
- **B)** Instância NAT é desnecessária quando existe endpoint de gateway VPC para S3.
- **E)** Copiar credenciais IAM para a instância é prática insegura.

**Glossário:** VPC Gateway Endpoint; Bucket Policy; Instância NAT; Usuário IAM.

**Explicação geral:** O endpoint de gateway garante que o tráfego permaneça na rede da AWS; a bucket policy restringe o acesso apenas à camada de aplicação autorizada, cumprindo segurança em duas camadas.

**Aplicação na vida real:** Dados sensíveis de usuários acessados por uma camada de aplicação em VPC devem sempre usar VPC endpoint + política de bucket restritiva, nunca acesso público.

---

## Pergunta 23 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Habilitar Requester Pays no bucket S3.

**Por que as outras estão erradas:**
- **A)** CRR gera custo adicional de replicação e armazenamento duplicado, sem resolver o problema de custo de transferência do proprietário.
- **B)** Acesso entre contas não transfere o custo de transferência para o parceiro.
- **C)** Intelligent-Tiering otimiza armazenamento, não custo de transferência.

**Glossário:** Requester Pays; Replicação entre Regiões (CRR); S3 Intelligent-Tiering; Acesso entre contas.

**Explicação geral:** Requester Pays transfere o custo de solicitações/transferência para quem consome os dados (o parceiro de marketing), mantendo baixo o custo para a empresa de pesquisa proprietária do bucket.

**Aplicação na vida real:** Compartilhamento de datasets de pesquisa com parceiros externos usa Requester Pays para não onerar o orçamento do dono dos dados.

---

## Pergunta 24 — Domínio: Design resilient architectures
**Resposta correta: D)** Point-in-Time Recovery (PITR) do DynamoDB.

**Por que as outras estão erradas:**
- **A)** Exportação diária para Glacier tem alta latência de restauração, não atende RTO de 1h.
- **B)** Tabelas globais são para DR multi-região/alta disponibilidade, não para restauração a um ponto no tempo.
- **C)** Snapshots do EBS não se aplicam ao DynamoDB.

**Glossário:** RPO; RTO; DynamoDB PITR; DynamoDB Global Tables; Amazon S3 Glacier.

**Explicação geral:** PITR permite restaurar a tabela para qualquer ponto dos últimos 35 dias com granularidade de segundos, atendendo RPO de 15 min e RTO de 1h sem infraestrutura adicional.

**Aplicação na vida real:** Aplicações transacionais (pedidos, pagamentos) habilitam PITR como proteção padrão contra corrupção de dados por bugs ou erro humano.

---

## Pergunta 25 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** Amazon Rekognition integrado ao Lambda, processando sob demanda via upload no S3.

**Por que as outras estão erradas:**
- **A)** Auto Scaling de EC2 por imagem individual é ineficiente e mais lento que serverless.
- **C)** EMR em lote diário não atende à necessidade de processamento próximo do tempo real.
- **D)** Instâncias dedicadas contínuas geram custo fixo mesmo em baixa demanda.

**Glossário:** Amazon Rekognition; AWS Lambda; Amazon S3; Amazon EC2 Auto Scaling; Amazon EMR.

**Explicação geral:** Rekognition + Lambda + S3 formam uma arquitetura totalmente serverless que escala automaticamente com picos de upload sazonais, sem custo de infraestrutura ociosa.

**Aplicação na vida real:** Apps de categorização automática de imagens de usuário (moderação de conteúdo, catálogos) usam esse padrão evento-driven.

---

## Pergunta 26 — Domínio: Design secure applications and architectures
**Resposta correta: C)** S3 com versionamento + S3 Object Lock (WORM).

**Por que as outras estão erradas:**
- **A)** EFS somente leitura não impede que outro processo com acesso de escrita modifique/exclua os arquivos.
- **B)** Versionamento + ACL de leitura não garante imutabilidade real (permissões podem ser alteradas).
- **D)** Ciclo de vida move para Glacier, mas não impede modificação/exclusão antes do arquivamento.

**Glossário:** S3 Object Lock; Políticas WORM; Versionamento S3; Amazon EFS.

**Explicação geral:** Object Lock é o único mecanismo que garante imutabilidade real e obrigatória (WORM) dos documentos, atendendo à exigência regulatória de não modificação/exclusão pós-upload.

**Aplicação na vida real:** Documentos enviados por usuários em apps regulados (financeiro, saúde) usam Object Lock para cumprir retenção legal comprovável.

---

## Pergunta 27 — Domínio: Design high-performing architectures
**Resposta correta: D)** Amazon CloudFront com origem personalizada apontando para os servidores on-premises.

**Por que as outras estão erradas:**
- **A)** Route 53 geoproximidade não reduz latência de conteúdo não cacheado, apenas roteia DNS.
- **B)** Migrar para S3 não atende a um site dinâmico com backend próprio.
- **C)** Lançar EC2 na mesma região (us-east-1) não resolve latência para usuários na Europa.

**Glossário:** Amazon CloudFront (origem personalizada); Amazon Route 53 (geoproximidade); Amazon S3; Amazon EC2.

**Explicação geral:** CloudFront com origem customizada faz cache do conteúdo em edge locations próximas à Europa, reduzindo latência rapidamente sem migrar o backend — solução implementável em poucos dias.

**Aplicação na vida real:** Lançamentos internacionais com prazo apertado usam CloudFront como camada de aceleração imediata sobre a infraestrutura existente.

---

## Pergunta 28 — Domínio: Design resilient architectures
**Resposta correta: B) e C)** AWS Shield Advanced + Amazon CloudFront distribuindo conteúdo estático e dinâmico.

**Por que as outras estão erradas:**
- **A)** Lambda atualizando ACLs de rede não escala nem responde em tempo real a ataques volumétricos.
- **D)** GuardDuty detecta, mas não bloqueia ataques automaticamente.

**Glossário:** AWS Shield Advanced; Amazon CloudFront; Amazon GuardDuty; Mitigação DDoS; PoPs.

**Explicação geral:** CloudFront absorve e distribui tráfego pelos PoPs globais, reduzindo carga na origem; Shield Advanced adiciona mitigação automática de DDoS com suporte especializado 24x7 — combinação padrão contra ataques volumétricos de milhares de IPs.

**Aplicação na vida real:** Sites de e-commerce dependentes de disponibilidade contínua (ex.: durante Black Friday) adotam CloudFront + Shield Advanced como defesa em camadas contra DDoS.

---

## Pergunta 29 — Domínio: Design resilient architectures
**Resposta correta: A) e D)** Instalar agente DataSync on-premises + criar configuração de localização para o servidor SFTP.

**Por que as outras estão erradas:**
- **B)** Lançar a instância na mesma AZ do EFS não automatiza a migração dos dados.
- **C)** Volume EBS secundário é desnecessário quando o destino é o EFS (compartilhado, não bloco).

**Glossário:** AWS DataSync; Agente DataSync; Amazon EFS; SFTP; NFS.

**Explicação geral:** O agente DataSync no ambiente local comunica-se com a AWS, e a configuração de localização define origem (SFTP/NFS) e destino (EFS), automatizando toda a transferência dos 200 GB.

**Aplicação na vida real:** Migração de servidores de arquivos legados baseados em NFS/SFTP para armazenamento gerenciado na nuvem usa DataSync como ferramenta padrão.

---

## Pergunta 30 — Domínio: Design resilient architectures
**Resposta correta: A)** Bucket S3 privado + Origin Access Identity (OAI) + upload via AWS CLI.

**Por que as outras estão erradas:**
- **B)** Lightsail exige gerenciamento manual de servidor, desnecessário para conteúdo estático.
- **C)** ASG + ALB é complexidade e custo excessivos para site estático raramente atualizado.
- **D)** Bucket público expõe o conteúdo diretamente, menos seguro que usar OAI.

**Glossário:** Amazon S3 (bucket privado); Origin Access Identity (OAI); AWS CLI; Amazon Lightsail; Auto Scaling.

**Explicação geral:** S3 privado + OAI garante que só o CloudFront acesse o conteúdo, com upload simples via CLI para atualizações pouco frequentes — solução resiliente, segura e de baixo custo.

**Aplicação na vida real:** Sites institucionais e landing pages com poucas atualizações anuais adotam esse padrão S3+CloudFront+OAI como referência de custo-benefício.

---

## Pergunta 31 — Domínio: Design secure applications and architectures
**Resposta correta: A)** Importar o certificado externo no ACM, aplicar ao ALB, usar EventBridge para notificar expiração e renovar manualmente.

**Por que as outras estão erradas:**
- **B) e C)** Certificados emitidos por CA externa não podem usar a renovação automática gerenciada do ACM.
- **D)** Importar certificado no ACM também não habilita renovação automática, mesmo importando o material da chave.

**Glossário:** AWS Certificate Manager (ACM); Certificado importado vs. emitido pelo ACM; Renovação gerenciada; Amazon EventBridge.

**Explicação geral:** A renovação automática do ACM só funciona para certificados emitidos pelo próprio ACM; certificados de CA externa importados exigem monitoramento (EventBridge) e rotação manual.

**Aplicação na vida real:** Empresas com certificados corporativos de CAs externas (ex.: DigiCert) precisam manter processo de monitoramento e renovação manual mesmo usando o ACM como repositório.

---

## Pergunta 32 — Domínio: Design secure applications and architectures
**Resposta correta: B)** VPC Gateway Endpoint para S3 roteando o tráfego internamente.

**Por que as outras estão erradas:**
- **A)** Mesma região não impede que o tráfego passe pela internet.
- **C)** Não é possível "criar um bucket em uma sub-rede" — S3 é um serviço global, não vinculado a sub-redes.
- **D)** NAT Gateway ainda envolve rota via internet, contrariando o requisito.

**Glossário:** VPC Gateway Endpoint; Amazon S3; NAT Gateway; Sub-rede privada.

**Explicação geral:** Apenas o VPC Gateway Endpoint elimina completamente a saída para a internet no tráfego entre EC2 e S3, cumprindo a diretriz de segurança da empresa.

**Aplicação na vida real:** Padrão obrigatório em qualquer VPC que precise garantir tráfego 100% interno para S3, por exigência regulatória ou de segurança.

---

## Pergunta 33 — Domínio: Design high-performing architectures
**Resposta correta: D)** Criar um acelerador padrão no AWS Global Accelerator.

**Por que as outras estão erradas:**
- **A)** Route 53 com roteamento de latência não usa a rede backbone da AWS para otimizar o tráfego como o Global Accelerator.
- **B)** Elastic IPs + geolocalização aumenta complexidade operacional sem otimizar tanto a latência.
- **C)** Geolocalização não oferece failover automático baseado em saúde como o Global Accelerator.

**Glossário:** AWS Global Accelerator; Amazon Route 53 (latência/geolocalização); Network Load Balancer.

**Explicação geral:** Global Accelerator usa a rede global da AWS para rotear o tráfego ao endpoint mais próximo e saudável entre us-west-2 e eu-west-1, ideal para uma solução DNS não-HTTP que precisa de baixa latência e alta disponibilidade.

**Aplicação na vida real:** Aplicações não-HTTP multi-região (DNS, jogos, VoIP) usam Global Accelerator, já que CloudFront é otimizado para conteúdo HTTP(S) cacheável.

---

## Pergunta 34 — Domínio: Design secure applications and architectures
**Resposta correta: B)** ChangeMessageVisibility, aumentando o tempo de visibilidade das mensagens.

**Por que as outras estão erradas:**
- **A)** Criar nova fila não resolve a causa do reprocessamento.
- **C)** WaitTimeSeconds reduz chamadas vazias, não duplicidade de processamento.
- **D)** AddPermission trata de permissões de acesso, não do problema de duplicidade.

**Glossário:** ChangeMessageVisibility; Visibility Timeout; ReceiveMessage; AddPermission.

**Explicação geral:** Se o tempo de visibilidade é menor que o tempo real de processamento, a mensagem reaparece na fila e é processada por outra instância antes de ser excluída, causando duplicidade — aumentar o timeout resolve isso.

**Aplicação na vida real:** Consumidores lentos de fila (processamento pesado, chamadas a APIs externas) devem sempre calcular o visibility timeout com folga sobre o tempo médio de processamento.

---

## Pergunta 35 — Domínio: Design cost-optimized architectures
**Resposta correta: C)** VPC Gateway Endpoint para S3 com política de endpoint.

**Por que as outras estão erradas:**
- **A)** API Gateway não é destinado a rotear/otimizar tráfego S3.
- **B)** NAT Gateway ainda gera custo de processamento de dados e não elimina taxas de transferência como o endpoint.
- **D)** Tráfego via Internet Gateway gera custo de transferência de dados evitável.

**Glossário:** VPC Gateway Endpoint; NAT Gateway; Internet Gateway; Política de endpoint.

**Explicação geral:** O Gateway Endpoint elimina custos de transferência associados a NAT/Internet Gateway para tráfego S3 dentro da mesma região, sendo a opção mais econômica.

**Aplicação na vida real:** Aplicações que fazem upload/download intensivo de arquivos no S3 dentro da mesma região devem sempre usar VPC endpoints para reduzir custo.

---

## Pergunta 36 — Domínio: Design resilient architectures
**Resposta correta: C)** API Gateway direcionando para Lambda + SQS como camada de comunicação entre serviços.

**Por que as outras estão erradas:**
- **A)** Aumentar tamanho de instâncias é reativo e não resolve perda de transações por falta de desacoplamento.
- **B)** SNS não garante entrega/persistência confiável como o SQS.
- **D)** SQS entre servidores EC2 melhora resiliência, mas API Gateway+Lambda oferece modernização serverless mais eficiente operacionalmente.

**Glossário:** Amazon API Gateway; AWS Lambda; Amazon SQS; Amazon SNS.

**Explicação geral:** SQS desacopla as camadas, garantindo que transações não sejam perdidas mesmo sob sobrecarga; API Gateway + Lambda modernizam a aplicação para um modelo serverless mais eficiente operacionalmente.

**Aplicação na vida real:** Modernização de aplicações multinível legadas usa esse padrão para eliminar perda de transações durante picos de carga.

---

## Pergunta 37 — Domínio: Design resilient architectures
**Resposta correta: D)** AWS Fargate no ECS com Service Auto Scaling + ALB.

**Por que as outras estão erradas:**
- **A)** AWS ParallelCluster é voltado a HPC/batch, não a aplicações web conteinerizadas.
- **B)** Reescrever para Lambda exige refatoração significativa, contrariando o requisito de mínimas alterações.
- **C)** EC2 com apenas 2 instâncias fixas exige gestão manual de infraestrutura e escalabilidade.

**Glossário:** AWS Fargate; Amazon ECS; Service Auto Scaling; Application Load Balancer; AWS ParallelCluster.

**Explicação geral:** Fargate executa os containers já existentes sem reescrever código, eliminando gerenciamento de servidores; o Service Auto Scaling e o ALB garantem elasticidade automática frente ao crescimento de demanda.

**Aplicação na vida real:** Migração "lift-and-shift" de aplicações conteinerizadas on-premises para a nuvem usa ECS+Fargate para preservar o código e ganhar escalabilidade imediata.

---

## Pergunta 38 — Domínio: Design resilient architectures
**Resposta correta: B)** Amazon S3.

**Por que as outras estão erradas:**
- **A)** OpenSearch é voltado a indexação/busca, custo e complexidade desnecessários para armazenamento simples.
- **C)** EBS não escala para 900 TB compartilhados entre múltiplas AZs de forma econômica.
- **D)** EFS tem custo por GB mais alto que o S3 para esse volume massivo de documentos.

**Glossário:** Amazon S3; Amazon OpenSearch Service; Amazon EBS; Amazon EFS.

**Explicação geral:** S3 oferece escalabilidade praticamente ilimitada, durabilidade de 11 noves e menor custo por GB para armazenar centenas de TBs de documentos com picos de demanda.

**Aplicação na vida real:** Repositórios documentais massivos (jurídico, saúde, mídia) usam S3 como base de armazenamento primário, complementado por CloudFront/Athena quando necessário.

---

## Pergunta 39 — Domínio: Design resilient architectures
**Resposta correta: A) e C)** Amazon MQ ativo/standby em 2 AZs + (ASG de consumidores EC2 multi-AZ OU instância consumidora adicional em outra AZ) + RDS MySQL Multi-AZ.

**Por que as outras estão erradas:**
- **B)** Amazon MQ não possui integração nativa direta com Lambda para consumir mensagens.
- **D) e E)** Configurar o próprio ActiveMQ em EC2 ou fazer replicação manual do MySQL aumenta complexidade operacional comparado aos serviços gerenciados (Amazon MQ e RDS Multi-AZ).

**Glossário:** Amazon MQ (ativo/standby); Amazon RDS MySQL Multi-AZ; Auto Scaling Group; ActiveMQ autogerenciado.

**Explicação geral:** Usar serviços totalmente gerenciados (Amazon MQ + RDS Multi-AZ) com consumidores distribuídos em múltiplas AZs garante failover automático de mensageria e banco, com a menor complexidade operacional possível.

**Aplicação na vida real:** Sistemas de processamento de mensagens com requisitos de alta disponibilidade usam Amazon MQ gerenciado em vez de manter brokers ActiveMQ/RabbitMQ autogerenciados em EC2.

---

## Pergunta 40 — Domínio: Design resilient architectures
**Resposta correta: A) e E)** Hospedar o site estático em bucket S3 + CloudFront na frente para HTTPS e distribuição global.

**Por que as outras estão erradas:**
- **B)** WAF fornece proteção contra ataques, mas não fornece HTTPS por si só.
- **C)** Lambda para servir conteúdo é desnecessário para site estático sem conteúdo dinâmico.
- **D)** ASG + ALB é excessivamente complexo e caro para um site atualizado só 4x/ano.

**Glossário:** Amazon S3 (hospedagem estática); Amazon CloudFront; AWS WAF; AWS Lambda; Auto Scaling.

**Explicação geral:** S3 elimina a manutenção de servidores/patches; CloudFront acrescenta HTTPS nativo e baixa latência global — combinação de mínimo esforço operacional para um site estático de baixa frequência de atualização.

**Aplicação na vida real:** Sites corporativos institucionais com atualizações raras migram de CMS complexos para S3+CloudFront, eliminando custos de manutenção e patches.

---

## Pergunta 41 — Domínio: Design secure applications and architectures
**Resposta correta: A) e F)** Web tier: saída 443 para 0.0.0.0/0 (acesso a serviços externos HTTPS); DB tier: entrada 1433 apenas do security group da web tier.

**Por que as outras estão erradas:**
- **B)** Entrada pública na porta 443 da web tier não é o foco do requisito (comunicação entre camadas e acesso externo).
- **C)** Banco de dados normalmente não inicia conexões de saída para a camada web.
- **D)** Não atende diretamente ao requisito de comunicação entre camadas descrito.
- **E)** Inverte a direção correta — o banco não deve receber conexões da web na porta 1433 pela web, e sim o contrário.

**Glossário:** Security Group; Porta 1433 (SQL Server); Porta 443 (HTTPS); Sub-rede pública/privada.

**Explicação geral:** A camada web precisa de saída HTTPS para serviços externos; a camada de banco deve aceitar entrada apenas na porta do SQL Server vinda especificamente do security group da web, mantendo o tráfego entre camadas rigorosamente controlado.

**Aplicação na vida real:** Qualquer arquitetura de duas camadas com banco em sub-rede privada segue esse padrão: banco só aceita a porta do SGBD do SG da aplicação, nunca do "mundo".

---

## Pergunta 42 — Domínio: Design operationally excellent architectures
**Resposta correta: D)** Assinatura de logs do CloudWatch Logs transmitindo diretamente para o OpenSearch.

**Por que as outras estão erradas:**
- **A)** Kinesis Data Firehose adiciona um componente intermediário com mais complexidade de configuração que a assinatura direta.
- **B)** Instalar Kinesis Agent em cada servidor aumenta esforço operacional de manutenção.
- **C)** Função Lambda customizada adiciona complexidade e possíveis atrasos/erros de tratamento.

**Glossário:** Amazon CloudWatch Logs (subscription filter); Amazon OpenSearch Service; Amazon Kinesis Data Firehose; Amazon Kinesis Agent.

**Explicação geral:** A assinatura nativa do CloudWatch Logs para o OpenSearch é a integração gerenciada mais simples, entregando logs em tempo real sem agentes, funções ou streams intermediários.

**Aplicação na vida real:** Times de segurança financeira que precisam de análise em tempo real de logs de transação usam assinaturas diretas do CloudWatch para minimizar componentes gerenciáveis.

---

## Pergunta 43 — Domínio: Design high-performing architectures
**Resposta correta: D)** Amazon API Gateway com Amazon Kinesis Data Analytics.

**Por que as outras estão erradas:**
- **A)** QuickSight + Redshift é voltado a análise histórica/BI, não ingestão em tempo real via API REST.
- **B)** Athena + S3 é para consultas ad hoc sobre dados históricos, não streaming.
- **C)** Lambda sozinho pode ter limitações de simultaneidade/custo para volume contínuo elevado; Kinesis Data Analytics é mais adequado a streaming contínuo.

**Glossário:** Amazon API Gateway; Amazon Kinesis Data Analytics; Amazon Athena; Amazon Redshift; Amazon QuickSight.

**Explicação geral:** API Gateway ingere os dados de localização via REST; Kinesis Data Analytics processa o streaming contínuo em tempo real com baixa latência, integrando-se depois à plataforma analítica existente.

**Aplicação na vida real:** Rastreamento de frotas (bicicletas, veículos) em tempo real usa esse padrão de ingestão via API + processamento contínuo em streaming.

---

## Pergunta 44 — Domínio: Design resilient architectures
**Resposta correta: C)** Fila SQS + AMI + launch template + ASG escalando com base no número de itens na fila.

**Por que as outras estão erradas:**
- **A) e B)** SNS não armazena as mensagens de forma durável, arriscando perda de trabalhos se consumidores estiverem indisponíveis.
- **D)** Escalar por uso de rede não reflete com precisão o volume real de trabalho pendente.

**Glossário:** Amazon SQS; Amazon SNS; AMI; Launch template; Auto Scaling (escalonamento por tamanho de fila).

**Explicação geral:** SQS garante armazenamento durável dos itens de trabalho; escalar o ASG com base no tamanho da fila é a métrica mais precisa para processamento paralelo sem estado.

**Aplicação na vida real:** Processamento distribuído de tarefas em lote (renderização, ETL) usa fila SQS + Auto Scaling baseado em profundidade de fila como padrão de escalabilidade elástica.

---

## Pergunta 45 — Domínio: Design high-performing architectures
**Resposta correta: C)** API Gateway → Kinesis Data Streams → Firehose (com Lambda de transformação) → S3.

**Por que as outras estão erradas:**
- **A) e D)** Hospedar a API em EC2 aumenta esforço operacional de gestão de servidor, desnecessário frente a serviços gerenciados.
- **B)** AWS Glue é voltado a ETL em lote, não a ingestão contínua em tempo real via API.

**Glossário:** Amazon API Gateway; Amazon Kinesis Data Streams; Amazon Kinesis Data Firehose; AWS Lambda; Amazon S3; AWS Glue.

**Explicação geral:** A combinação totalmente gerenciada (API Gateway + Kinesis Data Streams + Firehose + Lambda) atende ingestão, transformação em trânsito e armazenamento em tempo real, sem gerenciar servidores.

**Aplicação na vida real:** Pipelines de ingestão de eventos de aplicações/IoT usam esse padrão serverless de streaming como referência arquitetural na AWS.

---

## Pergunta 46 — Domínio: Design secure applications and architectures
**Resposta correta: D)** SSE-KMS com rotação automática.

**Por que as outras estão erradas:**
- **A)** Rotação manual aumenta esforço operacional e risco de não conformidade.
- **B)** SSE-S3 não oferece registro detalhado de uso das chaves nem controle de rotação.
- **C)** SSE-C exige que o cliente gerencie totalmente as chaves, aumentando esforço operacional.

**Glossário:** SSE-KMS; SSE-S3; SSE-C; AWS KMS; Rotação automática de chaves.

**Explicação geral:** SSE-KMS com rotação automática atende simultaneamente à criptografia em repouso, ao registro de uso via CloudTrail (auditoria) e à rotação anual obrigatória, com o mínimo esforço operacional.

**Aplicação na vida real:** Armazenamento de dados sensíveis sob regulamentação (LGPD, HIPAA, PCI-DSS) usa SSE-KMS com CMK e rotação automática como padrão de conformidade.

---

## Pergunta 47 — Domínio: Design resilient architectures
**Resposta correta: B)** CMK no KMS + role EC2 usa a chave para criptografar/descriptografar + dados armazenados no S3.

**Por que as outras estão erradas:**
- **A)** Lambda com biblioteca de criptografia própria adiciona complexidade e não resolve armazenamento altamente disponível.
- **C)** Atualização manual de certificados no Secrets Manager não atende à exigência de criptografia em tempo real.
- **D)** EBS não oferece a mesma disponibilidade/durabilidade global do S3.

**Glossário:** AWS KMS (CMK); IAM Role (EC2); Amazon S3; Amazon EBS; AWS Secrets Manager.

**Explicação geral:** KMS gerencia as operações de criptografia/descriptografia em tempo real via role da instância; S3 garante armazenamento altamente disponível e durável para os certificados criptografados.

**Aplicação na vida real:** Aplicações conteinerizadas que trocam certificados de segurança com sistemas parceiros usam KMS+S3 para manter os certificados protegidos e acessíveis com alta disponibilidade.

---

## Pergunta 48 — Domínio: Design secure applications and architectures
**Resposta correta: B) e D)** EventBridge capturando eventos de expiração do ACM → SNS; AWS Config monitorando expiração via regra gerenciada + EventBridge → SNS.

**Por que as outras estão erradas:**
- **A)** ACM não possui regra nativa para publicar diariamente em SNS antes da expiração.
- **C)** Trusted Advisor não monitora expiração de certificados ACM nem expõe essa métrica ao CloudWatch.
- **E)** Tecnicamente válida, mas reproduz com código customizado uma verificação que o AWS Config já oferece de forma gerenciada — não é a opção de menor esforço operacional entre as apresentadas.

**Glossário:** Amazon EventBridge; AWS Config (regra `acm-certificate-expiration-check`); Amazon SNS; AWS Trusted Advisor; AWS Lambda.

**Explicação geral:** Tanto o EventBridge nativo quanto o AWS Config (com sua regra gerenciada de expiração de certificados) permitem notificações automáticas sem necessidade de código customizado, reduzindo esforço operacional.

**Aplicação na vida real:** Equipes de segurança que gerenciam múltiplos certificados em ELBs usam essas integrações gerenciadas para evitar expirações não percebidas que causariam indisponibilidade.

---

## Pergunta 49 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** DynamoDB em modo de capacidade sob demanda.

**Por que as outras estão erradas:**
- **A)** Capacidade provisionada + auto scaling pode não reagir rápido o suficiente a picos súbitos e imprevisíveis.
- **C)** GSI melhora consultas, não gerenciamento de custo/tráfego.
- **D)** Tabela global é para replicação multi-região, não para lidar com picos locais de tráfego.

**Glossário:** DynamoDB capacidade sob demanda; DynamoDB capacidade provisionada + auto scaling; GSI; DynamoDB Global Tables.

**Explicação geral:** O modo sob demanda escala instantaneamente e cobra apenas pelo uso real, eliminando o risco de throttling em picos rápidos e imprevisíveis à noite, sem custo de capacidade ociosa pela manhã.

**Aplicação na vida real:** Cargas de trabalho com padrões de acesso muito variáveis (startups, novos produtos) costumam começar no modo sob demanda antes de migrar para provisionado com dados históricos de uso.

---

## Pergunta 50 — Domínio: Design resilient architectures
**Resposta correta: A), C) e F)** Lambda consultando periodicamente o RDS; triggers gravando em tabela de eventos + Lambda periódica; AWS DMS com CDC — todas enviando para SQS padrão.

**Por que as outras estão erradas:**
- **B), D) e E)** O Amazon RDS não possui emissão nativa direta de eventos para EventBridge, SNS ou para acionar Lambda diretamente — exigem mecanismos intermediários (triggers, DMS/CDC ou polling).

**Glossário:** Trigger de banco de dados; AWS Lambda (polling); AWS DMS com CDC; Amazon SQS padrão.

**Explicação geral:** Como o RDS não gera eventos nativos para serviços AWS, é preciso um mecanismo intermediário — trigger + polling, DMS/CDC, ou Lambda com consulta periódica — para capturar mudanças e publicá-las na fila SQS que os sistemas de destino consomem.

**Aplicação na vida real:** Integração de sistemas legados baseados em RDS com pipelines de eventos modernos frequentemente usa DMS/CDC como abordagem de menor latência, com triggers+polling como alternativa mais simples.

---

## Pergunta 51 — Domínio: Design secure applications and architectures
**Resposta correta: D)** Versionamento do S3 + Exclusão MFA (MFA Delete).

**Por que as outras estão erradas:**
- **A)** MFA nas credenciais protege autenticação, não previne exclusão acidental de objetos.
- **B)** Lifecycle policy não pode ser aplicada a contas IAM nem nega ações específicas dessa forma.
- **C)** KMS protege confidencialidade, não previne exclusão.

**Glossário:** S3 Versioning; Exclusão MFA (MFA Delete); AWS KMS; Políticas de ciclo de vida do S3.

**Explicação geral:** Versionamento preserva todas as versões dos objetos e MFA Delete exige autenticação adicional para exclusão permanente, prevenindo especificamente exclusões acidentais — objetivo central da pergunta.

**Aplicação na vida real:** Buckets com documentos de auditoria confidenciais habilitam versionamento + MFA Delete como camada extra contra erro humano, complementando o controle de acesso por política de bucket.

---

## Pergunta 52 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** Reserved para produção (24/7) + On-Demand para dev/teste (8h/dia, desligadas fora do uso).

**Por que as outras estão erradas:**
- **A)** Spot para dev/teste é possível, mas Reserved para produção + On-Demand para dev/teste (que serão desligadas) é mais simples e evita risco de interrupção em ambientes de desenvolvimento ativos.
- **C) e D)** Spot para produção é arriscado (interrupções), inadequado para carga 24/7 crítica.

**Glossário:** Instância Reserved; Instância On-Demand; Instância Spot; Automação de desligamento.

**Explicação geral:** Produção contínua se beneficia do desconto de Reserved; dev/teste, que serão desligados automaticamente fora do horário de uso, não justificam compromisso de longo prazo — On-Demand é mais flexível e ainda econômico dado o desligamento programado.

**Aplicação na vida real:** Ambientes corporativos com produção estável e ambientes não-produtivos de uso limitado adotam esse mix como estratégia padrão de FinOps.

---

## Pergunta 53 — Domínio: Design secure applications and architectures
**Resposta correta: A) e C)** Bastion host aceita SSH apenas do IP público externo da empresa; instâncias de aplicação aceitam SSH apenas do IP privado do bastion.

**Por que as outras estão erradas:**
- **B)** A conexão vem via internet (IP externo), não do intervalo interno.
- **D)** Instâncias privadas devem confiar no IP privado do bastion (dentro da VPC), não no público.
- **E)** Inverte a lógica: o bastion recebe da rede externa da empresa, não das instâncias de aplicação.

**Glossário:** Bastion host; Security Group; IP privado vs. público; SSH.

**Explicação geral:** O bastion, em sub-rede pública, só aceita conexões do IP externo autorizado da empresa; as instâncias privadas, por sua vez, só aceitam SSH vindo do IP privado do bastion — isolando completamente o acesso direto da internet aos servidores de aplicação.

**Aplicação na vida real:** Esse é o modelo clássico de acesso administrativo seguro a ambientes privados na AWS, amplamente usado para SSH/RDP controlado.

---

## Pergunta 54 — Domínio: Design resilient architectures
**Resposta correta: C)** Lambda processa os vídeos; vídeos armazenados no S3, metadados no DynamoDB.

**Por que as outras estão erradas:**
- **A)** Kinesis Data Firehose é para streaming de eventos/logs, não processamento e armazenamento de arquivos de vídeo.
- **B)** DynamoDB não é adequado para armazenar arquivos binários grandes como vídeos.
- **D)** Aumentar instâncias EC2 fixas + EBS não escala automaticamente nem é econômico para tráfego variável.

**Glossário:** AWS Lambda; Amazon S3; Amazon DynamoDB; Amazon Kinesis Data Firehose; Amazon EBS.

**Explicação geral:** Separar responsabilidades — S3 para os arquivos de vídeo (armazenamento durável e escalável) e DynamoDB para metadados (consultas rápidas) — com Lambda processando sob demanda, atende picos noturnos/fins de semana sem infraestrutura fixa.

**Aplicação na vida real:** Apps de mídia com upload de usuário (vídeo, áudio, imagem) usam esse padrão de separação S3 (blob) + DynamoDB (metadados) + Lambda (processamento serverless).

---

## Pergunta 55 — Domínio: Design resilient architectures
**Resposta correta: B)** Aurora MySQL com réplicas Multi-AZ para produção + clonagem de banco de dados para staging sob demanda.

**Por que as outras estão erradas:**
- **A)** A instância standby do Multi-AZ é exclusiva para failover, não pode ser usada como ambiente de staging.
- **C) e D)** `mysqldump` é lento e gera latência/atraso, o oposto do que se busca eliminar.

**Glossário:** Amazon Aurora MySQL; Clonagem de banco de dados (Aurora); Amazon RDS Multi-AZ; mysqldump.

**Explicação geral:** A clonagem do Aurora cria uma cópia quase instantânea do banco de produção sem impactar performance, permitindo que o ambiente de staging seja atualizado sob demanda em minutos, eliminando a exportação de 4 em 4 horas.

**Aplicação na vida real:** Pipelines de CI/CD que precisam de dados de produção atualizados em staging usam a clonagem do Aurora para reduzir drasticamente o tempo de preparo de ambientes de teste.

---

## Pergunta 56 — Domínio: Design secure applications and architectures
**Resposta correta: B) e E)** AWS WAF em ambas as regiões com Web ACLs regionais no estágio da API + AWS Firewall Manager para gerenciamento centralizado.

**Por que as outras estão erradas:**
- **A)** Regras customizadas no código aumentam esforço de desenvolvimento e manutenção.
- **C) e D)** Shield Advanced é voltado a DDoS, não a injeção de SQL/XSS.

**Glossário:** AWS WAF; Web ACL; AWS Firewall Manager; AWS Shield Advanced; Injeção de SQL; XSS.

**Explicação geral:** WAF com Web ACLs regionais bloqueia ataques de aplicação (SQLi/XSS) em cada região; o Firewall Manager centraliza a gestão dessas regras em múltiplas regiões/contas, minimizando esforço de gerenciamento.

**Aplicação na vida real:** Empresas globais com APIs em múltiplas regiões usam Firewall Manager para garantir políticas de segurança consistentes sem replicar configuração manualmente.

---

## Pergunta 57 — Domínio: Design secure applications and architectures
**Resposta correta: B)** Política baseada em recursos na Lambda com `lambda:InvokeFunction` e principal `events.amazonaws.com`.

**Por que as outras estão erradas:**
- **A)** Principal `*` permite qualquer entidade invocar, violando o menor privilégio.
- **C)** Execution role não controla quem pode invocar a função — isso é papel da resource-based policy; além disso, o principal correto para o EventBridge é `events.amazonaws.com`, não `lambda.amazonaws.com`.
- **D)** `lambda:*` concede permissões excessivas além da necessária.

**Glossário:** Resource-based policy; Execution role; lambda:InvokeFunction; Service principal; Amazon EventBridge.

**Explicação geral:** A permissão mínima necessária para o EventBridge invocar a Lambda é `lambda:InvokeFunction` com principal `events.amazonaws.com` numa política baseada em recurso — não numa execution role, que serve para a Lambda acessar outros serviços durante sua execução.

**Aplicação na vida real:** Toda integração EventBridge→Lambda deve seguir esse padrão de permissão mínima e específica, evitando principals amplos como `*` ou ações amplas como `lambda:*`.

---

## Pergunta 58 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** Configurar job bookmarks no AWS Glue.

**Por que as outras estão erradas:**
- **A)** Excluir dados após execução pode ser inviável por motivos de auditoria/conformidade.
- **C)** FindMatches identifica duplicados dentro dos dados, não controla o que já foi processado entre execuções.
- **D)** `NumberOfWorkers` afeta desempenho/paralelismo, não a seleção de quais dados processar.

**Glossário:** AWS Glue Job Bookmarks; FindMatches (ML transform); NumberOfWorkers.

**Explicação geral:** Job bookmarks rastreiam o progresso de execuções anteriores do Glue, processando apenas dados novos/modificados desde a última execução — resposta direta ao problema de reprocessamento.

**Aplicação na vida real:** Qualquer job ETL agendado do Glue que processa incrementalmente novos arquivos em um bucket S3 deve habilitar job bookmarks como prática padrão.

---

## Pergunta 59 — Domínio: Design high-performing architectures
**Resposta correta: A) e B)** Upload direto do navegador para o S3 via URL pré-assinada + Notificação de evento S3 aciona Lambda para redimensionar.

**Por que as outras estão erradas:**
- **C)** S3 Glacier tem alta latência, incompatível com upload/acesso frequente.
- **D)** Continuar enviando via servidor web mantém a lentidão/acoplamento atual.
- **E)** Redimensionar em cronograma fixo atrasa a disponibilidade da imagem processada, não é imediato.

**Glossário:** URL pré-assinada; Notificações de Evento do S3; AWS Lambda; Amazon EventBridge (cronograma).

**Explicação geral:** Upload direto ao S3 remove a carga do servidor EC2; processar o redimensionamento de forma assíncrona via evento S3→Lambda desacopla completamente upload e processamento, melhorando desempenho percebido pelo usuário.

**Aplicação na vida real:** Redes sociais e apps de compartilhamento de fotos usam esse padrão (upload direto + processamento assíncrono) como arquitetura padrão de mídia gerada pelo usuário.

---

## Pergunta 60 — Domínio: Design secure applications and architectures
**Resposta correta: A)** Compartilhar a AMI via `launchPermission` exclusivamente com a conta do MSP + atualizar a política da chave KMS original para permitir que essa conta a use para decriptografar.

**Por que as outras estão erradas:**
- **B)** Confiar em uma nova chave KMS do parceiro introduz risco e perda de controle centralizado sobre a criptografia original.
- **C)** Tornar a AMI/snapshots públicos expõe os dados a qualquer conta AWS.
- **D)** Exportar via S3 com nova chave do parceiro é desnecessariamente complexo e arriscado.

**Glossário:** launchPermission; AWS KMS (política de chave); Amazon EBS; Snapshot criptografado.

**Explicação geral:** Restringir `launchPermission` à conta do MSP e atualizar a política da CMK original (mantendo-a sob controle da empresa) para permitir `kms:Decrypt` por essa conta é a forma mais segura e auditável de compartilhamento.

**Aplicação na vida real:** Parcerias com MSPs para migração exigem compartilhamento controlado de imagens sem duplicar ou ceder controle das chaves de criptografia originais.

---

## Pergunta 61 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Reserved para a carga base + Spot para os picos de tráfego.

**Por que as outras estão erradas:**
- **A) e B)** On-Demand é mais caro que a combinação Reserved+Spot para esse padrão de carga com picos previsíveis.
- **C)** Instâncias Dedicated têm custo elevado por isolamento físico desnecessário para esse cenário, e desativar Auto Scaling impede resposta a picos.

**Glossário:** Instâncias Reserved; Instâncias Spot; Instâncias Dedicated; Instâncias On-Demand.

**Explicação geral:** Reserved cobre a carga previsível (base) com desconto de longo prazo; Spot absorve os picos de eventos de vendas a custo bem menor, desde que a aplicação tolere possíveis interrupções.

**Aplicação na vida real:** Sites de e-commerce com sazonalidade (grandes datas de venda) usam esse mix para equilibrar custo constante baixo e capacidade elástica nos picos.

---

## Pergunta 62 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** AWS Backup com planos automatizados e políticas de retenção para a tabela DynamoDB.

**Por que as outras estão erradas:**
- **A)** Backup sob demanda manual não é automatizado nem escalável para conformidade de longo prazo.
- **C)** EventBridge + Lambda customizada reproduz funcionalidade já oferecida de forma gerenciada pelo AWS Backup.
- **D)** PITR só cobre até 35 dias, insuficiente para retenção de 7 anos.

**Glossário:** AWS Backup; DynamoDB PITR; Amazon S3 (lifecycle); Amazon EventBridge.

**Explicação geral:** AWS Backup centraliza e automatiza a criação e retenção de backups do DynamoDB por longos períodos, atendendo à exigência regulatória de 7 anos sem esforço manual recorrente.

**Aplicação na vida real:** Dados transacionais sujeitos a auditoria fiscal/regulatória de longo prazo usam AWS Backup como solução padrão de retenção corporativa.

---

## Pergunta 63 — Domínio: Design resilient architectures
**Resposta correta: D)** Três gateways NAT gerenciados pela AWS, um por sub-rede pública/AZ, com tabelas de rotas privadas direcionando para o NAT correspondente.

**Por que as outras estão erradas:**
- **A)** Uma VPC só pode ter um Internet Gateway; não é possível criar um segundo.
- **B)** Instâncias NAT autogerenciadas exigem mais manutenção e escalabilidade manual que o NAT Gateway gerenciado.
- **C)** Não existe "gateway de internet somente de saída" como recurso — essa opção é inválida.

**Glossário:** NAT Gateway (gerenciado); Instância NAT; Internet Gateway; Tabela de rotas por AZ.

**Explicação geral:** Um NAT Gateway gerenciado por AZ garante alta disponibilidade e baixa latência para acesso de saída das sub-redes privadas, sem dependência cruzada entre zonas de disponibilidade.

**Aplicação na vida real:** Arquiteturas VPC multi-AZ padrão sempre implantam um NAT Gateway por AZ para evitar que a falha de uma zona afete o acesso à internet das demais.

---

## Pergunta 64 — Domínio: Design resilient architectures
**Resposta correta: C)** Amazon FSx for Windows File Server com autenticação via Active Directory.

**Por que as outras estão erradas:**
- **A)** Storage Gateway não oferece a mesma disponibilidade/integração nativa com AD que o FSx.
- **B)** S3 não pode ser montado como volume de arquivos Windows (SMB).
- **D)** EFS é baseado em NFS, voltado a Linux, sem suporte nativo a SMB/AD.

**Glossário:** Amazon FSx for Windows File Server; Active Directory; SMB; Amazon EFS; AWS Storage Gateway.

**Explicação geral:** FSx for Windows File Server é o único serviço com suporte nativo a SMB e integração direta com Active Directory, essencial para uma implantação SharePoint migrada para a nuvem.

**Aplicação na vida real:** Migração de SharePoint e outras cargas Windows corporativas para a AWS usa FSx for Windows como substituto direto de file servers locais, preservando permissões e políticas de AD.

---

## Pergunta 65 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Instâncias Spot para os picos + Reserved para a carga base.

**Por que as outras estão erradas:**
- **A)** Dimensionamento manual não escala automaticamente, contrariando o requisito.
- **B)** Instâncias Dedicated são caras e desnecessárias para esse cenário.
- **C)** On-Demand para tudo não é a opção mais econômica para carga base constante.

**Glossário:** Instância Spot; Instância Reserved; Instância On-Demand; Instância Dedicated.

**Explicação geral:** Reserved cobre a carga base de forma econômica; Spot aproveita capacidade ociosa da AWS a preço reduzido para absorver picos temporários, escalando automaticamente sem intervenção manual.

**Aplicação na vida real:** Startups com tráfego imprevisível usam esse mix de instâncias para manter custos baixos em períodos ociosos e ainda assim suportar picos repentinos de acesso.
