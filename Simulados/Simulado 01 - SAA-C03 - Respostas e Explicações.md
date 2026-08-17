# Simulado 01 - AWS Solutions Architect Associate (SAA-C03) - Respostas e Explicações

## 📋 Gabarito

| Pergunta | Resposta | Pergunta | Resposta | Pergunta | Resposta |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 1 | B | 23 | C | 45 | D |
| 2 | B | 24 | C | 46 | B |
| 3 | D | 25 | A | 47 | B |
| 4 | A | 26 | A | 48 | A |
| 5 | A | 27 | C | 49 | D |
| 6 | A | 28 | C | 50 | C |
| 7 | D | 29 | D | 51 | A |
| 8 | C | 30 | D | 52 | D, E |
| 9 | B | 31 | A, B | 53 | A, C |
| 10 | B | 32 | D | 54 | C |
| 11 | A, B | 33 | B | 55 | D |
| 12 | C | 34 | D | 56 | D |
| 13 | A | 35 | B | 57 | A, C |
| 14 | C | 36 | D | 58 | C, E |
| 15 | D | 37 | B | 59 | B |
| 16 | A | 38 | D | 60 | D |
| 17 | B | 39 | A | 61 | D, E |
| 18 | B | 40 | A | 62 | A |
| 19 | B | 41 | C | 63 | A |
| 20 | A | 42 | D | 64 | A |
| 21 | C | 43 | A | 65 | D |
| 22 | C | 44 | B, D, E | | |

---

## Pergunta 1 — Domínio: Design resilient architectures
**Resposta correta: B)** Altere a fila padrão do SQS para uma fila FIFO do SQS. Use o ID de desduplicação de mensagens para descartar mensagens duplicadas.

Filas FIFO garantem a ordem exata de processamento das mensagens e evitam o processamento de mensagens duplicadas por meio do uso do Message Deduplication ID, resolvendo o problema dos múltiplos e-mails para a mesma imagem com o menor esforço operacional.

**Por que as outras estão erradas:**
- **A)** *Long polling (30s):* reduz chamadas vazias e custos/latência, mas não elimina duplicidade de processamento.
- **C)** *Excluir mensagem antes de processar:* pode causar perda de mensagens em caso de falha durante o processamento.
- **D)** *Aumentar visibility timeout:* evita reentrega prematura, mas não previne duplicidade inerente às filas padrão.

**Glossário:** Amazon S3; Amazon SQS; Fila padrão SQS (alta taxa de transferência, mas pode duplicar/desordenar); Fila FIFO SQS (entrega única e ordenada); Message Deduplication ID; Long polling; Visibility Timeout; AWS Lambda.

**Explicação geral:** Filas padrão do SQS não garantem entrega única — a mesma mensagem pode ser entregue mais de uma vez, causando múltiplas invocações do Lambda e e-mails duplicados. Migrar para FIFO com Message Deduplication ID garante processamento exatamente uma vez e na ordem correta, sem exigir mudanças complexas no código.

**Aplicação na vida real:** Em sistemas de e-commerce, "Pedido Confirmado" deve ser processado exatamente uma vez para gerar fatura e atualizar estoque. SQS FIFO + Lambda torna essa operação determinística mesmo sob alta carga, reduzindo esforço de monitoramento e tratamento de erros.

---

## Pergunta 2 — Domínio: Design cost-optimized architectures
**Resposta correta: B)** Salve os arquivos .pdf no Amazon S3. Configure um evento S3 PUT para invocar uma função AWS Lambda para converter os arquivos para o formato .jpg e armazená-los de volta no Amazon S3.

**Por que as outras estão erradas:**
- **A)** *DynamoDB + DynamoDB Streams:* DynamoDB não é adequado para armazenar grandes arquivos binários; uso de Streams para esse workflow não é boa prática.
- **C)** *Elastic Beanstalk + EC2 + EBS:* exige mais gerenciamento de infraestrutura e EBS não é ideal para grandes volumes de arquivos estáticos.
- **D)** *Elastic Beanstalk + EC2 + EFS:* aumenta complexidade e custo de gerenciamento comparado à solução serverless.

**Glossário:** Amazon S3; AWS Lambda; Amazon EFS; Amazon EBS; DynamoDB Streams; Elastic Beanstalk; Auto Scaling.

**Explicação geral:** S3 oferece alta durabilidade (99.999999999%), escalabilidade automática e baixo custo. Eventos S3 acionando Lambda automatizam a conversão sem servidores, resultando em arquitetura totalmente serverless, com baixo custo operacional.

**Aplicação na vida real:** Plataformas educacionais, e-commerces e sistemas de análise de documentos usam esse padrão para processar uploads (converter formatos, gerar miniaturas, extrair metadados) sem gerenciar infraestrutura, escalando automaticamente conforme o uso.

---

## Pergunta 3 — Domínio: Design secure applications and architectures
**Resposta correta: D)** Adicione uma política baseada em recursos à função Lambda com a ação lambda:InvokeFunction e Service principal events.amazonaws.com.

**Por que as outras estão erradas:**
- **A)** *Principal lambda.amazonaws.com:* é o principal errado; esse é usado para permissões internas do Lambda, não para EventBridge.
- **B)** *Principal "*":* permite qualquer entidade invocar, violando o menor privilégio.
- **C)** *Ação lambda:\* com principal events.amazonaws.com:* concede permissões excessivas além do necessário.

**Glossário:** Princípio do menor privilégio; Política baseada em recursos; lambda:InvokeFunction; Principal; events.amazonaws.com.

**Explicação geral:** Para seguir o menor privilégio, a função Lambda deve receber apenas lambda:InvokeFunction, com o principal restrito a events.amazonaws.com (EventBridge). Permissões amplas (lambda:* ou principal "*") aumentam a superfície de ataque.

**Aplicação na vida real:** Comum em pipelines de eventos e automações — por exemplo, EventBridge acionando Lambda quando novos dados chegam a um bucket S3. Restringir a permissão evita uso indevido, facilita auditorias e reforça a governança de segurança, especialmente em setores regulados (financeiro, saúde, governo).

---

## Pergunta 4 — Domínio: Design secure applications and architectures
**Resposta correta: A)** Configure um endpoint de gateway S3.

**Por que as outras estão erradas:**
- **B)** *Bucket S3 em sub-rede privada:* não é possível — S3 é um serviço global, não reside em sub-redes.
- **C)** *NAT Gateway:* o tráfego ainda sai para a internet pública, violando a política de segurança.
- **D)** *Bucket S3 na mesma região:* não impede que o acesso ocorra pela internet pública.

**Glossário:** NAT Gateway; Amazon S3; Endpoint de gateway S3; VPC; Sub-rede privada; Bucket S3.

**Explicação geral:** O endpoint de gateway S3 cria uma rota privada entre a VPC e o S3, mantendo o tráfego dentro do backbone da AWS, sem NAT ou Internet Gateway. Reduz latência, custo e aumenta a segurança.

**Aplicação na vida real:** Instituições financeiras/saúde com políticas rígidas de "nenhum tráfego pela internet" usam VPC Endpoints para acessar S3 de forma privada, garantindo conformidade com LGPD, PCI DSS, ISO 27001.

---

## Pergunta 5 — Domínio: Design cost-optimized architectures
**Resposta correta: A)** Mover arquivos do S3 Standard para o S3 Standard-Infrequent Access (S3 Standard-IA) após 30 dias. Excluir os arquivos após 4 anos.

**Por que as outras estão erradas:**
- **B)** *S3 One Zone-IA:* reduz custo, mas compromete durabilidade/resiliência (uma única AZ) — inadequado para dados críticos.
- **C)** *S3 Glacier após 30 dias:* não garante acessibilidade imediata, exigindo minutos a horas para recuperação.
- **D)** *Standard-IA depois Glacier após 4 anos:* viola acessibilidade imediata antes da exclusão, já que Glacier exige tempo de recuperação.

**Glossário:** Amazon S3; S3 Standard; S3 Standard-IA; S3 One Zone-IA; S3 Glacier; Durabilidade; Acessibilidade imediata.

**Explicação geral:** S3 Standard-IA mantém a mesma durabilidade do Standard e acesso imediato, com custo menor — ideal para dados pouco acessados mas que precisam estar disponíveis sem demora.

**Aplicação na vida real:** Empresas armazenam relatórios/logs/auditoria acessados intensamente nos primeiros dias e raramente depois. Regras de ciclo de vida do S3 movem automaticamente para Standard-IA após 30 dias, otimizando custos sem comprometer disponibilidade — prática comum em FinOps.

---

## Pergunta 6 — Domínio: Design secure applications and architectures
**Resposta correta: A)** Crie um bucket S3 com o S3 Object Lock habilitado, ative o versionamento, defina um período de retenção de 100 anos e configure o modo de governança como padrão para novos objetos no bucket.

**Por que as outras estão erradas:**
- **B)** *Cofre S3 Glacier + WORM:* não oferece controle granular de quem pode modificar/excluir objetos.
- **C)** *CloudTrail + restauração manual:* CloudTrail apenas monitora/registra, não impede modificações; depende de ação manual.
- **D)** *Object Lock com Legal Hold + IAM para exclusão:* Legal Hold é usado para impedir exclusões por motivos legais sem expiração definida — desnecessário aqui, já que o modo de governança já oferece o controle adequado.

**Glossário:** S3 Object Lock; Versionamento; Retenção Legal (Legal Hold); Modo de Governança; WORM; AWS CloudTrail.

**Explicação geral:** S3 Object Lock em modo de governança + versionamento garante que dados não sejam modificados/excluídos por usuários não autorizados durante o período de retenção, permitindo exceções controladas para administradores autorizados.

**Aplicação na vida real:** Setores financeiro, jurídico e de saúde usam Object Lock + versionamento para proteger relatórios financeiros, logs de auditoria e registros médicos, garantindo conformidade com LGPD, HIPAA, SOX.

---

## Pergunta 7 — Domínio: Design resilient architectures
**Resposta correta: D)** Use o Amazon API Gateway para direcionar transações para funções AWS Lambda como a camada de aplicação. Utilize o Amazon Simple Queue Service (Amazon SQS) como a camada de comunicação entre os serviços de aplicação.

**Por que as outras estão erradas:**
- **A)** *Aumentar tamanho das instâncias EC2:* não resolve a comunicação entre camadas nem garante resiliência.
- **B)** *SQS + EC2 em Auto Scaling escalando por falhas de comunicação:* não moderniza para arquitetura serverless, mantendo complexidade de gerenciar servidores.
- **C)** *SNS + EC2 em Auto Scaling:* SNS não garante entrega persistente por mensagem, podendo causar perda de transações.

**Glossário:** Amazon CloudWatch; Amazon EC2; Auto Scaling; Amazon SQS; Amazon API Gateway; AWS Lambda; Amazon SNS.

**Explicação geral:** API Gateway expõe as APIs RESTful, Lambda processa a lógica de forma elástica, e SQS garante comunicação assíncrona e resiliente entre camadas, evitando perda de transações em picos.

**Aplicação na vida real:** E-commerce processando pedidos: API Gateway recebe requisições, Lambda valida e registra o pedido, SQS garante processamento seguro mesmo sob alto volume — reduzindo manutenção e aumentando resiliência.

---

## Pergunta 8 — Domínio: Design resilient architectures
**Resposta correta: C)** Use a chamada da API ChangeMessageVisibility para aumentar o tempo de visibilidade.

**Por que as outras estão erradas:**
- **A)** *AddPermission:* gerencia permissões de acesso à fila, não afeta duplicidade de processamento.
- **B)** *CreateQueue:* criar nova fila não resolve o problema, que está no processamento/tempo de visibilidade.
- **D)** *ReceiveMessage com WaitTimeSeconds:* controla latência/custo de espera, não previne processamento duplicado.

**Glossário:** Amazon EC2; Amazon SQS; Amazon RDS; AddPermission; CreateQueue; ReceiveMessage; ChangeMessageVisibility; Tempo de visibilidade.

**Explicação geral:** Registros duplicados ocorrem quando o tempo de visibilidade é menor que o tempo de processamento — a mensagem reaparece na fila antes do término e é processada de novo. Aumentar o tempo de visibilidade evita reprocessamento indevido e garante idempotência.

**Aplicação na vida real:** Em sistemas de pedidos ou processamento financeiro, o tempo de execução varia com a carga. Ajustar o visibility timeout conforme o tempo médio de processamento evita duplicação de registros no banco.

---

## Pergunta 9 — Domínio: Design resilient architectures
**Resposta correta: B)** Armazene os dados dos clientes em uma fila Amazon Simple Queue Service (Amazon SQS) FIFO. Crie uma função Lambda separada que consome a fila e grava os dados no banco de dados após a conclusão das atualizações.

**Por que as outras estão erradas:**
- **A)** *RDS Proxy:* melhora gerenciamento de conexões e escalabilidade, mas não resolve indisponibilidade do banco durante atualizações nem evita perda de dados.
- **C)** *Armazenamento local temporário da Lambda:* é efêmero, não persiste entre invocações — não confiável.
- **D)** *Aumentar timeout + retry:* não garante armazenamento durante indisponibilidade prolongada; retries podem causar atrasos e ainda assim perder dados.

**Glossário:** AWS Lambda; Amazon API Gateway; Amazon Aurora MySQL; Amazon SQS FIFO; Amazon RDS Proxy; Retry; Armazenamento local da Lambda.

**Explicação geral:** Desacoplar a gravação usando SQS FIFO permite que dados continuem sendo recebidos e armazenados mesmo com o banco indisponível; uma segunda Lambda grava no banco assim que ele volta a operar, preservando ordem e integridade.

**Aplicação na vida real:** Em migrações/manutenções de banco, essa arquitetura evita perda de dados de clientes durante indisponibilidades temporárias — comum em e-commerces, sistemas financeiros e plataformas de auditoria.

---

## Pergunta 10 — Domínio: Design resilient architectures
**Resposta correta: B)** Habilite o versionamento e os recursos de exclusão MFA (MFA Delete) no bucket S3.

**Por que as outras estão erradas:**
- **A)** *MFA nas credenciais IAM:* aumenta segurança no login, mas não impede exclusão acidental de objetos.
- **C)** *KMS restringindo acesso à chave:* protege dados em repouso, mas não impede exclusão, e restringir acesso à chave impediria acesso legítimo da equipe.
- **D)** *Política de ciclo de vida negando s3:DeleteObject:* políticas de ciclo de vida gerenciam retenção/expiração, não podem negar ações a usuários IAM diretamente.

**Glossário:** Amazon S3; Versionamento; MFA Delete; Políticas de ciclo de vida; AWS KMS.

**Explicação geral:** Versionamento preserva todas as versões dos arquivos, permitindo recuperação. MFA Delete exige autenticação multifator para exclusão definitiva de versões, mesmo para usuários com permissões elevadas.

**Aplicação na vida real:** Setores financeiro, saúde e auditoria preservam relatórios/evidências por anos. Versionamento + MFA Delete garante rastreabilidade, reversão e conformidade com SOX, LGPD, HIPAA, ISO 27001.

---

## Pergunta 11 — Domínio: Design resilient architectures
**Resposta correta (Selecione duas): A) e B)**
- **A)** Use o AWS DataSync para criar uma configuração de local (location) adequada para o servidor SFTP on-premises e para o sistema de arquivos Amazon EFS.
- **B)** Instale um agente AWS DataSync no data center on-premises para facilitar a transferência dos dados para o Amazon EFS.

**Por que as outras estão erradas:**
- **C)** *Lançar EC2 na mesma AZ do EFS:* EFS é regional, acessível de qualquer AZ da região com baixa latência — não é necessário.
- **D)** *scp/rsync manual:* não automatiza, propenso a erros e lentidão.
- **E)** *Volume EBS secundário:* objetivo é usar EFS (compartilhado), não EBS (limitado a uma instância).

**Glossário:** AWS DataSync; Amazon EFS; Amazon EBS; NFS; Zona de Disponibilidade (AZ).

**Explicação geral:** DataSync com agente on-premises automatiza a transferência com alta velocidade, criptografia e verificação de integridade, eliminando scripts manuais. EFS, sendo regional, dispensa vincular a instância EC2 a uma AZ específica.

**Aplicação na vida real:** Migração de data centers com grandes volumes de dados legados (NFS/SFTP) para AWS: DataSync reduz downtime e garante integridade; EFS permite acesso simultâneo por múltiplas instâncias, comum em engenharia, mídia e projetos colaborativos.

---

## Pergunta 12 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Crie uma chave gerenciada pelo cliente no AWS Key Management Service (AWS KMS). Permita que o papel da instância EC2 utilize essa chave KMS para operações de criptografia e descriptografia em tempo real. Armazene os certificados criptografados no Amazon S3, aproveitando sua alta disponibilidade e durabilidade.

**Por que as outras estão erradas:**
- **A)** *KMS + armazenamento em EBS:* EBS está vinculado à instância e não oferece a mesma alta disponibilidade/escalabilidade do S3.
- **B)** *Secrets Manager + atualização manual:* atualização manual aumenta esforço operacional.
- **D)** *Lambda com bibliotecas Python + função armazenada em S3:* adiciona complexidade desnecessária e não resolve armazenamento altamente disponível dos certificados.

**Glossário:** AWS KMS; Amazon S3; AWS Lambda; AWS Secrets Manager; Amazon EBS.

**Explicação geral:** KMS gerencia criptografia com alta segurança e permite operações em tempo real diretamente pela instância EC2; S3 oferece armazenamento altamente disponível, durável e escalável para os certificados criptografados — menor esforço operacional via integrações nativas.

**Aplicação na vida real:** Bancos, seguradoras e empresas de tecnologia usam S3 + KMS para proteger certificados digitais e chaves de autenticação entre serviços, simplificando conformidade (LGPD, PCI-DSS, ISO 27001) sem sacrificar agilidade.

---

## Pergunta 13 — Domínio: Design high-performing architectures
**Resposta correta: A)** Crie um acelerador padrão no AWS Global Accelerator. Configure grupos de endpoints nas regiões us-west-2 e eu-west-1 e adicione os dois NLBs como endpoints para esses grupos, permitindo que o Global Accelerator distribua o tráfego automaticamente com base no ponto de entrada mais próximo e na saúde dos endpoints.

**Por que as outras estão erradas:**
- **B)** *EIPs + geolocalização Route 53 + CloudFront:* roteamento direto a instâncias individuais não oferece alta disponibilidade/escalabilidade adequadas.
- **C)** *Geolocalização Route 53 + CloudFront apontando para NLBs:* não otimiza latência nem gerencia failover tão bem quanto o Global Accelerator; CloudFront é mais indicado a conteúdo estático.
- **D)** *ALBs + roteamento por latência Route 53 + CloudFront:* ALBs otimizados para HTTP/HTTPS podem não servir para tráfego não-HTTP de uma solução DNS autogerenciada.

**Glossário:** AWS Global Accelerator; Network Load Balancer (NLB); Amazon Route 53; Amazon CloudFront; Elastic IP (EIP); Application Load Balancer (ALB).

**Explicação geral:** Global Accelerator usa a rede backbone da AWS para rotear pela rota mais rápida/estável, com failover automático entre regiões, IPs estáticos globais e suporte a TCP/UDP (agnóstico a protocolo) — ideal para DNS, VoIP, jogos, sistemas financeiros em tempo real.

**Aplicação na vida real:** Empresas globais com usuários em múltiplos continentes usam Global Accelerator para rotear automaticamente para a região mais próxima e saudável, com failover instantâneo — comum em multinacionais, plataformas de jogos, SaaS e serviços financeiros.

---

## Pergunta 14 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Armazene as credenciais do banco de dados como um segredo no AWS Secrets Manager. Ative a rotação automática para o segredo. Anexe a permissão necessária ao papel do EC2 para conceder acesso ao segredo.

**Por que as outras estão erradas:**
- **A)** *Arquivo de configuração em S3 + EventBridge/Lambda + versionamento:* usar S3 para credenciais não é boa prática, exige gerenciamento manual de rotação, alto risco de exposição.
- **B)** *Systems Manager Parameter Store:* pode armazenar parâmetros criptografados, mas não oferece rotação automática nativa.
- **D)** *Metadados da instância EC2:* prática insegura, dados acessíveis por usuários/processos não autorizados; automação da rotação é complexa.

**Glossário:** AWS Secrets Manager; AWS Systems Manager Parameter Store; Amazon EventBridge; AWS Lambda; Metadados da instância EC2; Versionamento do S3.

**Explicação geral:** Secrets Manager oferece integração nativa com RDS para rotação automática sem intervenção manual, eliminando credenciais codificadas no aplicativo, com acesso controlado via IAM e criptografia via KMS.

**Aplicação na vida real:** Em sistemas multicamadas que acessam o mesmo banco, Secrets Manager garante credenciais válidas e sincronizadas sem downtime, melhorando conformidade (LGPD, ISO 27001, SOC 2) e reduzindo risco de vazamento.

---

## Pergunta 15 — Domínio: Design resilient architectures
**Resposta correta: D)** AWS DataSync sobre AWS Direct Connect

**Por que as outras estão erradas:**
- **A)** *DataSync pela internet pública:* expõe dados sensíveis a riscos e apresenta maior variabilidade de latência/confiabilidade.
- **B)** *DMS sobre internet pública:* DMS é focado em migração/replicação de bancos relacionais, não é adequado para grandes volumes de arquivos JSON em SAN; internet pública adiciona riscos.
- **C)** *DMS sobre Direct Connect:* DMS não é apropriado para esse tipo de transferência de arquivos, apesar da conexão segura.

**Glossário:** AWS DataSync; AWS Direct Connect; Amazon S3; AWS DMS; SAN; JSON; Criptografia em trânsito; Latência.

**Explicação geral:** DataSync automatiza e otimiza a movimentação com compressão, paralelismo e verificação de integridade; Direct Connect estabelece conexão privada dedicada, evitando internet pública, com baixa latência e transferência consistente — ideal para dados sensíveis em análises quase em tempo real.

**Aplicação na vida real:** Fábricas inteligentes que coletam dados de sensores/máquinas em SAN local e precisam transferir continuamente para S3 usam DataSync + Direct Connect para garantir segurança, baixa latência e análises quase em tempo real — comum em manufatura, energia, saúde, finanças.

---

## Pergunta 16 — Domínio: Design high-performing architectures
**Resposta correta: A)** Armazenar os vídeos no Amazon S3 e usar o Amazon CloudFront para entregar o conteúdo globalmente.

**Por que as outras estão erradas:**
- **B)** *RDS + Elastic Load Balancer:* RDS é para dados estruturados/transacionais, não mídia; ELB distribui tráfego entre instâncias, não entrega conteúdo com baixa latência global.
- **C)** *EFS + Route 53 multi-AZ:* EFS não é otimizado para distribuição global de mídia; Route 53 resolve nomes, mas não entrega conteúdo nem reduz latência como uma CDN.
- **D)** *EBS + Application Load Balancer:* EBS é armazenamento em bloco para EC2, não para hospedar/distribuir mídia globalmente; ALB atua numa única região.

**Glossário:** Amazon S3; Amazon CloudFront; Amazon RDS; Elastic Load Balancer (ELB); Amazon EFS; Amazon Route 53; Amazon EBS; Application Load Balancer (ALB); CDN.

**Explicação geral:** S3 fornece armazenamento escalável, durável e econômico para 100 TB de vídeo; CloudFront distribui a partir de edge locations próximas aos usuários, reduzindo latência, com adaptação de formatos/qualidade e redução de custos via cache.

**Aplicação na vida real:** Streaming, e-learning e e-commerce usam S3 + CloudFront para entrega global com baixa latência, escalabilidade automática, redução de custos de transferência/infraestrutura e melhor experiência do usuário, independente da localização.

---

## Pergunta 17 — Domínio: Design secure applications and architectures
**Resposta correta: B)** Criptografia do lado do servidor com chaves do AWS KMS (SSE-KMS) com rotação automática.

**Por que as outras estão erradas:**
- **A)** *SSE-S3:* não permite controle sobre rotação nem registros detalhados de uso das chaves.
- **C)** *SSE-KMS com rotação manual:* oferece auditoria via CloudTrail, mas rotação manual exige mais esforço operacional.
- **D)** *SSE-C:* toda a gestão/rotação/registro fica sob responsabilidade do cliente, aumentando esforço operacional e risco de erro.

**Glossário:** SSE-C; SSE-KMS; SSE-S3; AWS CloudTrail; Rotação automática de chaves.

**Explicação geral:** SSE-KMS com rotação automática renova as chaves anualmente sem intervenção manual, evitando erros humanos, e a integração com CloudTrail permite auditar quem usou a chave, quando e para quê — atendendo compliance (ISO 27001, PCI-DSS, GDPR) com baixo esforço operacional.

**Aplicação na vida real:** Instituições financeiras usam SSE-KMS com rotação automática para criptografar dados de clientes/transações no S3 e auditar acessos via CloudTrail, demonstrando maturidade em governança de dados sem carga operacional manual.

---

## Pergunta 18 — Domínio: Design resilient architectures
**Resposta correta: B)** Usar o AWS Database Migration Service (DMS) com replicação contínua. Configurar o Amazon RDS para MySQL com uma implantação Multi-AZ.

**Por que as outras estão erradas:**
- **A)** *DMS com dump inicial + desativar origem:* desativar o banco de origem gera tempo de inatividade significativo.
- **C)** *Backup manual → S3 → restaurar no RDS:* exige que o banco fique offline durante backup/restauração, gerando indisponibilidade.
- **D)** *Migrar para EC2 com sincronização manual:* não garante alta disponibilidade nativa; sincronização manual é propensa a erros e aumenta o tempo de inatividade.

**Glossário:** AWS Database Migration Service (DMS); Amazon RDS Multi-AZ; Replicação contínua; Backup manual; Instância EC2.

**Explicação geral:** DMS com replicação contínua mantém os dados sincronizados durante a migração, permitindo cutover com impacto mínimo; RDS Multi-AZ garante failover automático em caso de falha, sem intervenção manual.

**Aplicação na vida real:** E-commerces que não podem parar as vendas usam DMS para sincronizar continuamente durante a migração e RDS Multi-AZ para garantir disponibilidade contínua pós-migração — padrão comum em bancos, ERPs e plataformas SaaS.

---

## Pergunta 19 — Domínio: Design resilient architectures
**Resposta correta: B)** Editar o trabalho para usar marcadores de trabalho (job bookmarks) do AWS Glue, que rastreiam o progresso das execuções anteriores e permitem processar apenas os dados novos ou modificados desde a última execução.

**Por que as outras estão erradas:**
- **A)** *FindMatches:* identifica registros duplicados, não controla o que já foi processado.
- **C)** *Excluir dados do S3 após processamento:* risco de perda de dados e problemas de conformidade/auditoria.
- **D)** *NumberOfWorkers = 1:* apenas reduz recursos computacionais, não afeta quais dados são processados.

**Glossário:** AWS Glue; Job bookmarks; FindMatches; NumberOfWorkers; Bucket S3.

**Explicação geral:** Job bookmarks armazenam o estado da última execução, permitindo que o Glue ignore dados já processados, tornando o pipeline incremental, eficiente e econômico.

**Aplicação na vida real:** Empresas que recebem arquivos diários (ex.: transações financeiras em XML) usam job bookmarks para processar apenas os novos arquivos, preservando histórico para auditoria e evitando retrabalho.

---

## Pergunta 20 — Domínio: Design high-performing architectures
**Resposta correta: A)** Crie réplicas de leitura para o banco de dados. Configure as réplicas de leitura com os mesmos recursos de computação e armazenamento do banco de dados de origem.

**Por que as outras estão erradas:**
- **B)** *Multi-AZ atendendo leitura na AZ primária:* Multi-AZ é para disponibilidade/failover; todas as leituras/gravações continuam na instância primária, sem separar tráfego.
- **C)** *Réplicas com metade dos recursos:* pode causar gargalos de desempenho por subprovisionamento.
- **D)** *Multi-AZ atendendo leitura na AZ secundária:* a instância standby não é acessível para leitura.

**Glossário:** Multi-AZ; Réplica de leitura; Instância primária; Zona de disponibilidade (AZ).

**Explicação geral:** Réplicas de leitura distribuem consultas entre várias instâncias, aliviando a carga da instância primária; devem ter recursos equivalentes à principal para suportar o volume esperado.

**Aplicação na vida real:** Lojas virtuais com alto volume de consultas usam réplicas de leitura para distribuir tráfego, mantendo a instância primária focada em gravações — padrão amplamente usado para escalar horizontalmente de forma econômica.

---

## Pergunta 21 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Modifique a propriedade launchPermission da AMI para compartilhá-la exclusivamente com a conta AWS do MSP e ajuste a política da chave KMS para permitir que a conta do MSP utilize a chave gerenciada pelo cliente.

**Por que as outras estão erradas:**
- **A)** *MSP cria nova chave KMS e política de confiança cruzada:* adiciona complexidade desnecessária e risco de configuração incorreta.
- **B)** *Tornar AMI/snapshots públicos:* expõe dados sensíveis a qualquer usuário AWS, violando confidencialidade.
- **D)** *Exportar AMI para S3 na conta do MSP + criptografar com chave do MSP:* aumenta superfície de ataque e não mantém o controle original da chave gerenciada pelo cliente.

**Glossário:** AMI; EBS Snapshot; KMS; launchPermission; Política da chave KMS; Bucket S3; MSP; Criptografia gerenciada pelo cliente.

**Explicação geral:** launchPermission restrita à conta do MSP + política de chave KMS ajustada mantém o controle da criptografia sob o cliente, limitando o acesso ao parceiro autorizado, sem expor a AMI publicamente nem exportar para fora.

**Aplicação na vida real:** Em migrações apoiadas por MSPs, compartilhar AMIs criptografadas dessa forma garante colaboração segura sem comprometer confidencialidade, atendendo requisitos de governança em migrações multi-conta.

---

## Pergunta 22 — Domínio: Design resilient architectures
**Resposta correta: C)** Amazon S3 (Simple Storage Service)

**Por que as outras estão erradas:**
- **A)** *Amazon RDS:* ideal para dados estruturados/transacionais, não para 500 TB de documentos não estruturados.
- **B)** *Amazon Elastic Block Store (EBS):* limitado em escalabilidade para grandes volumes não estruturados; não escala automaticamente para variações de demanda.
- **D)** *Amazon Elastic File System (EFS):* compartilhado entre instâncias, mas custo elevado para dados estáticos massivos; mais indicado para acesso em nível de sistema de arquivos.

**Glossário:** Amazon S3; Amazon RDS; Amazon EFS; Amazon EBS; Alta disponibilidade; Durabilidade; Escalabilidade automática; Custos operacionais.

**Explicação geral:** S3 é ideal para 500 TB de documentos: durabilidade de 99,999999999%, crescimento automático conforme demanda e custo otimizado.

**Aplicação na vida real:** Projetos de migração usam S3 para arquivos estáticos, backups, logs e dados de aplicações distribuídas, eliminando provisionamento manual de capacidade.

---

## Pergunta 23 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Armazenar os dados no Amazon S3 e habilitar a criptografia do lado do servidor com chaves gerenciadas pelo AWS Key Management Service (SSE-KMS). Ativar o AWS CloudTrail para registrar todas as chamadas de API e auditar o acesso aos dados.

**Por que as outras estão erradas:**
- **A)** *EBS criptografado + firewall de rede:* não oferece mecanismo de auditoria detalhado sobre quem acessa os dados.
- **B)** *RDS com criptografia nativa sem CloudTrail:* ausência de auditoria compromete conformidade.
- **D)** *S3 com criptografia do lado do cliente (CSE):* transfere gestão de chaves para o cliente, aumentando complexidade e dificultando auditoria centralizada.

**Glossário:** Amazon EBS; Firewall de rede; Criptografia do lado do cliente (CSE); Amazon RDS; AWS CloudTrail; Amazon S3; SSE-KMS; AWS KMS; Auditoria; Conformidade.

**Explicação geral:** SSE-KMS protege dados em repouso com chaves centralizadas e controláveis; CloudTrail registra todas as operações (uploads, downloads, mudanças de permissão), garantindo rastreabilidade e conformidade.

**Aplicação na vida real:** Hospitais que armazenam prontuários usam S3 + SSE-KMS + CloudTrail para criptografar automaticamente e registrar cada acesso, essencial em auditorias LGPD/HIPAA e para identificar atividades suspeitas.

---

## Pergunta 24 — Domínio: Design cost-optimized architectures
**Resposta correta: C)** Crie uma tabela DynamoDB no modo de capacidade sob demanda.

**Por que as outras estão erradas:**
- **A)** *Capacidade provisionada + Auto Scaling:* pode não responder imediatamente a picos imprevisíveis, causando latência/throttling; exige estimativa inicial.
- **B)** *Capacidade provisionada + tabela global:* tabelas globais servem para replicação/alta disponibilidade entre regiões, não para gerenciar picos locais de tráfego.
- **D)** *Índice global secundário (GSI):* melhora flexibilidade de consultas, não gerencia picos de tráfego nem custo de capacidade.

**Glossário:** DynamoDB; Índice Global Secundário (GSI); Capacidade sob demanda; Capacidade provisionada; Auto Scaling; Tabela global.

**Explicação geral:** Modo sob demanda escala automaticamente e instantaneamente conforme a carga, cobrando apenas pelas operações executadas — ideal para tráfego imprevisível com picos rápidos.

**Aplicação na vida real:** E-commerces com picos noturnos ou sazonais (ex.: Black Friday) usam capacidade sob demanda para ajustar automaticamente sem intervenção manual, reduzindo custo em períodos de baixa utilização.

---

## Pergunta 25 — Domínio: Design resilient architectures
**Resposta correta: A)** Use o AWS Backup para criar horários de backup e políticas de retenção para a tabela.

**Por que as outras estão erradas:**
- **B)** *PITR:* permite restaurar apenas dentro dos últimos 35 dias, não atende retenção de 7 anos.
- **C)** *Backup sob demanda + S3 + ciclo de vida:* depende de operações manuais, não escalável nem automatizado.
- **D)** *EventBridge + Lambda + S3 + ciclo de vida:* adiciona complexidade operacional desnecessária comparado ao AWS Backup nativo.

**Glossário:** Amazon DynamoDB; Amazon EventBridge; AWS Lambda; Amazon S3; Ciclo de vida do S3; Recuperação point-in-time (PITR); AWS Backup; Políticas de retenção.

**Explicação geral:** AWS Backup integra-se nativamente ao DynamoDB, permitindo políticas de retenção de longo prazo (7 anos) totalmente automatizadas, centralizadas e auditáveis, sem necessidade de soluções personalizadas.

**Aplicação na vida real:** Instituições financeiras/auditoria com exigência regulatória (LGPD, GDPR, SOX) de retenção de 7 anos usam AWS Backup para automatizar backups diários, retenção e exclusão conforme política, simplificando auditorias.

---

## Pergunta 26 — Domínio: Design resilient architectures
**Resposta correta: A)** Crie um endpoint VPC para o Amazon S3 e vincule o endpoint à tabela de rotas para as sub-redes públicas onde as instâncias EC2 estão localizadas.

**Por que as outras estão erradas:**
- **B)** *Direct Connect removendo Internet Gateway:* solução mais complexa, custosa e desnecessária apenas para acessar S3 privadamente.
- **C)** *NAT Gateway:* o tráfego ainda passa pela internet pública, não atendendo à rota privada.
- **D)** *Grupo de segurança restringindo saída para prefixos S3:* limita conexões, mas não altera a rota — o acesso continuaria pela internet pública.

**Glossário:** Amazon EC2; Sub-rede pública; Endpoint VPC; Gateway NAT; AWS Direct Connect; Grupo de segurança; Tabela de rotas.

**Explicação geral:** VPC Endpoint Gateway para S3 roteia o tráfego internamente na rede da AWS, sem NAT nem Direct Connect apenas para esse fim, reduzindo custo e latência, aumentando segurança.

**Aplicação na vida real:** Empresas de saúde (registros médicos) usam VPC Endpoints para garantir que dados sensíveis nunca trafeguem pela internet pública, atendendo HIPAA/LGPD e reduzindo dependência de NAT Gateways.

---

## Pergunta 27 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Use o AWS Certificate Manager (ACM) para importar um certificado SSL/TLS emitido pela CA externa. Aplique o certificado ao ALB. Use o Amazon EventBridge (antigo CloudWatch Events) para enviar notificações quando o certificado estiver próximo da expiração e realize a rotação manual do certificado.

**Por que as outras estão erradas:**
- **A)** *ACM emite certificado + importa material de chave + renovação gerenciada:* renovação automática do ACM só funciona para certificados emitidos pelo próprio ACM, não para importados.
- **B)** *ACM emite certificado próprio + renovação gerenciada:* ACM não emite certificados de CA externas.
- **D)** *ACM Private CA:* emite certificados de uma CA privada gerenciada pela AWS, não de uma CA externa.

**Glossário:** Application Load Balancer (ALB); AWS Certificate Manager (ACM); ACM Private Certificate Authority; Certificado SSL/TLS; Autoridade Certificadora (CA); Amazon EventBridge; Renovação automática; Rotação manual; Criptografia na borda.

**Explicação geral:** Certificados importados no ACM não têm renovação automática; EventBridge monitora a expiração e dispara alertas para rotação manual proativa antes do vencimento, mantendo criptografia na borda com o ALB.

**Aplicação na vida real:** Setores financeiro/governo/saúde que exigem certificados de CA externa configuram ACM (importado) + ALB + EventBridge + SNS para alertar a equipe de segurança com antecedência, evitando interrupções por certificado expirado.

---

## Pergunta 28 — Domínio: Design cost-optimized architectures
**Resposta correta: C)** Configure o recurso Requester Pays no bucket S3 da empresa para que a empresa de marketing assuma os custos de transferência de dados.

**Por que as outras estão erradas:**
- **A)** *Acesso entre contas simples:* não resolve quem paga os custos de transferência — a empresa de pesquisa continua arcando com eles.
- **B)** *Replicação entre regiões (CRR):* gera custos adicionais de transferência entre regiões, podendo aumentar em vez de reduzir custos.
- **D)** *S3 Intelligent-Tiering + sincronização:* otimiza custo de armazenamento por padrão de acesso, mas não reduz custo de transferência entre contas/regiões.

**Glossário:** Amazon S3; S3 Intelligent-Tiering; Replicação entre regiões (CRR); Requester Pays; Transferência de dados.

**Explicação geral:** Requester Pays transfere o custo de requisições/transferência para a conta solicitante (empresa de marketing), evitando que a empresa de pesquisa arque com os custos ao compartilhar dados.

**Aplicação na vida real:** Colaborações entre empresas/parceiros (marketing, fusões, projetos interorganizacionais) usam Requester Pays para estabelecer transparência de custos, evitando disputas de faturamento — prática de FinOps e governança de nuvem.

---

## Pergunta 29 — Domínio: Design secure applications and architectures
**Resposta correta: D)** Configure o AWS Firewall Manager em ambas as regiões para gerenciar centralmente as regras do AWS WAF, aplicando políticas de segurança consistentes contra ataques de injeção de SQL e XSS em múltiplas contas e regiões.

**Por que as outras estão erradas:**
- **A)** *Shield em uma região:* Shield não protege contra SQL Injection/XSS; cobrir apenas uma região deixa a outra vulnerável.
- **B)** *WAF em ambas regiões com gestão manual:* funciona, mas aumenta esforço administrativo por não ser centralizado.
- **C)** *Shield em ambas regiões:* Shield foca em DDoS, não em SQL Injection/XSS.

**Glossário:** AWS Firewall Manager; AWS WAF; AWS Shield; Injeção de SQL; XSS; ACL; API Gateway.

**Explicação geral:** Firewall Manager gerencia centralmente as regras do WAF em múltiplas contas/regiões, garantindo proteção uniforme contra SQL Injection e XSS, reduzindo configuração manual repetitiva.

**Aplicação na vida real:** Empresas globais com APIs em múltiplas regiões usam Firewall Manager para distribuir regras de WAF automaticamente, essencial em fusões/aquisições e migrações para evitar inconsistências de configuração.

---

## Pergunta 30 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Solicite um dispositivo AWS Snowball Edge Storage Optimized. Copie os dados para o dispositivo. Crie um trabalho de transformação personalizado usando o AWS Glue.

**Por que as outras estão erradas:**
- **A)** *Snowcone:* capacidade limitada (até 8 TB), inadequado para 50 TB.
- **B)** *DataSync:* depende de largura de banda de rede, indisponível no cenário.
- **C)** *Snowball Edge com computação + EC2:* aumenta complexidade operacional ao exigir provisionamento/gerenciamento de instâncias EC2 em vez de usar Glue.

**Glossário:** AWS Snowball Edge Storage Optimized; AWS Glue; AWS DataSync; AWS Snowcone; Instância EC2.

**Explicação geral:** Snowball Edge Storage Optimized transfere fisicamente grandes volumes sem depender de rede; após a importação, o AWS Glue processa a transformação de forma serverless e automatizada.

**Aplicação na vida real:** Migrações de data centers com terabytes de dados e conectividade limitada usam Snowball Edge físico + Glue para acelerar a transferência (de semanas para dias) e preparar dados para análises em Redshift/Athena/SageMaker.

---

## Pergunta 31 — Domínio: Design resilient architectures
**Resposta correta (Selecione duas): A) e B)**
- **A)** Configure o aplicativo para carregar imagens diretamente do navegador de cada usuário para o Amazon S3 através de uma URL pré-assinada.
- **B)** Configure Notificações de Eventos do S3 para invocar uma função AWS Lambda quando uma imagem for carregada. Use a função para redimensionar a imagem.

**Por que as outras estão erradas:**
- **C)** *Servidor web carrega imagens originais no S3:* upload continua passando pelas instâncias EC2, mantendo o acoplamento.
- **D)** *EventBridge com cronograma fixo para redimensionar:* não é imediato, causa atrasos na disponibilidade das imagens.
- **E)** *Carregar no S3 Glacier:* Glacier é para arquivamento de longo prazo com acesso lento, inadequado para acesso/processamento imediato.

**Glossário:** URL pré-assinada; Notificações do S3; AWS Lambda; S3 Glacier; Amazon EventBridge; Acoplamento; Processamento assíncrono.

**Explicação geral:** URLs pré-assinadas eliminam o gargalo do servidor web no upload; notificações do S3 acionam Lambda automaticamente para processamento assíncrono, event-driven, escalável e de baixo custo.

**Aplicação na vida real:** Plataformas de mídia social com milhares de uploads simultâneos usam esse padrão para reduzir sobrecarga nos servidores, melhorar performance e reduzir custos de infraestrutura.

---

## Pergunta 32 — Domínio: Design resilient architectures
**Resposta correta: D)** Crie uma fila Amazon SQS para armazenar as tarefas que precisam ser processadas. Crie uma Amazon Machine Image (AMI) com o aplicativo processador. Utilize um template de lançamento com essa AMI e configure um grupo de Auto Scaling para adicionar ou remover nós com base no número de mensagens na fila SQS.

**Por que as outras estão erradas:**
- **A)** *SNS + Auto Scaling por uso de CPU:* SNS não oferece armazenamento durável nem desacoplamento ideal para filas de trabalho.
- **B)** *SNS + Auto Scaling pelo número de mensagens publicadas:* SNS não garante armazenamento durável; escalar por mensagens publicadas não reflete volume real de trabalho pendente.
- **C)** *SQS + Auto Scaling por uso de rede:* uso de rede pode não refletir com precisão o volume de tarefas pendentes.

**Glossário:** Amazon SQS; Amazon Machine Image (AMI); Auto Scaling; Amazon SNS; Desacoplamento; Escalabilidade dinâmica; Armazenamento durável; Aplicação sem estado.

**Explicação geral:** SQS oferece armazenamento durável e desacoplamento; escalar com base no número de mensagens na fila reflete a demanda real de processamento, permitindo ajuste dinâmico e preciso da capacidade.

**Aplicação na vida real:** Migração de sistemas monolíticos usando fila interna limitada para SQS + Auto Scaling permite processar grandes volumes sem perda de dados, mesmo durante falhas ou picos de tráfego.

---

## Pergunta 33 — Domínio: Design resilient architectures
**Resposta correta: B)** Configure o grupo de Auto Scaling para usar múltiplas zonas de disponibilidade. Configure o banco de dados como Multi-AZ no Amazon Aurora PostgreSQL. Utilize uma instância Amazon RDS Proxy para o banco de dados.

**Por que as outras estão erradas:**
- **A)** *Auto Scaling multi-região + S3 + Lambda atualizando banco:* complexidade elevada na sincronização entre regiões; eventos S3/Lambda não são adequados para transações críticas.
- **C)** *Auto Scaling em uma única AZ + snapshots horários:* deixa vulnerável a falhas de AZ; snapshots são apenas backup, não failover automático, podendo perder dados recentes.
- **D)** *EC2 em múltiplas regiões + Route 53 health checks + replicação cruzada do Aurora:* mais adequado para DR do que alta disponibilidade diária; failover entre regiões pode levar a maior indisponibilidade.

**Glossário:** Amazon EC2; Application Load Balancer (ALB); Auto Scaling Group; Amazon Aurora PostgreSQL; Zona de Disponibilidade (AZ); Multi-AZ; Amazon RDS Proxy; Failover automático.

**Explicação geral:** Distribuir EC2 em múltiplas AZs evita que falha isolada afete toda a aplicação; Aurora Multi-AZ replica de forma síncrona com failover transparente; RDS Proxy otimiza conexões durante failovers, evitando picos de reconexão.

**Aplicação na vida real:** Sistemas de pagamento no setor financeiro usam essa combinação para garantir failover em segundos sem perda de dados, mantendo continuidade operacional mesmo com falhas inesperadas.

---

## Pergunta 34 — Domínio: Design secure applications and architectures
**Resposta correta: D)** Armazene os documentos carregados em um bucket Amazon S3 com Versionamento S3 e Bloqueio de Objetos S3 (S3 Object Lock) ativados.

**Por que as outras estão erradas:**
- **A)** *Política de ciclo de vida:* gerencia custos/arquivamento automático, não garante imutabilidade.
- **B)** *EFS somente leitura:* não garante imutabilidade real; permissões podem ser alteradas e arquivos modificados/excluídos por usuários com privilégios adequados.
- **C)** *Versionamento + ACL somente leitura:* ACL não impede que usuários com permissões apropriadas modifiquem/excluam objetos; não garante imutabilidade nem conformidade regulatória.

**Glossário:** Amazon EFS; Amazon S3; Versionamento S3; S3 Object Lock; Retenção Legal; Política de ciclo de vida.

**Explicação geral:** S3 Object Lock (modos Governance/Compliance) garante que objetos não possam ser modificados/excluídos durante o período de retenção, mesmo por administradores no modo Compliance — atendendo requisitos regulatórios de imutabilidade.

**Aplicação na vida real:** Financeiro, jurídico, saúde e governo usam Object Lock para preservar notas fiscais, relatórios de auditoria, contratos e registros médicos, atendendo LGPD, SEC 17a-4, HIPAA.

---

## Pergunta 35 — Domínio: Design secure applications and architectures
**Resposta correta: B)** Use o Amazon Textract para extrair o texto dos relatórios. Use o Amazon Comprehend Medical para identificar as PHI a partir do texto extraído.

**Por que as outras estão erradas:**
- **A)** *Textract + SageMaker:* SageMaker exigiria desenvolvimento e treinamento de modelos personalizados, complexidade desnecessária quando o Comprehend Medical já oferece isso pronto.
- **C)** *Bibliotecas Python:* maior esforço de desenvolvimento e manutenção, sem a escalabilidade/automação dos serviços gerenciados.
- **D)** *Rekognition + Comprehend Medical:* Rekognition é focado em análise de imagens/vídeo (reconhecimento facial, objetos), não em extração de texto de documentos.

**Glossário:** Amazon Textract; Amazon Comprehend Medical; PHI; Amazon SageMaker; Amazon Rekognition; API Gateway; AWS Lambda.

**Explicação geral:** Textract extrai texto/dados estruturados de PDFs/JPEGs; Comprehend Medical detecta e classifica automaticamente PHI (nomes, diagnósticos, números de prontuário) usando IA pré-treinada, sem necessidade de modelos customizados.

**Aplicação na vida real:** Hospitais processam laudos em PDF: S3 → Lambda → Textract extrai texto → Comprehend Medical identifica/anonimiza PHI, atendendo HIPAA/LGPD com automação serverless via API Gateway.

---

## Pergunta 36 — Domínio: Design high-performing architectures
**Resposta correta: D)** Use o Amazon CloudFront com uma origem personalizada apontando para os servidores on-premises.

**Por que as outras estão erradas:**
- **A)** *Mover para S3 + CRR:* S3 não hospeda sites dinâmicos com backend ativo; CRR não é solução imediata.
- **B)** *EC2 em us-east-1:* não melhora latência para usuários na Europa; migração exige tempo, não é imediata.
- **C)** *Route 53 geoproximidade apontando para on-premises:* não reduz latência inerente ao acesso direto, pois o conteúdo não é cacheado/distribuído globalmente.

**Glossário:** Amazon CloudFront; Origem personalizada; Amazon Route 53; Geoproximidade; Amazon EC2; Amazon S3; Replicação entre regiões (CRR).

**Explicação geral:** CloudFront com origem personalizada mantém conexões otimizadas e persistentes entre edge locations e a origem on-premises, reduzindo latência sem migrar o backend nem alterar a infraestrutura existente — solução rápida e de baixo impacto.

**Aplicação na vida real:** Empresas lançando produtos internacionalmente usam CloudFront apontando para o backend local existente para acelerar o acesso de novos usuários, com benefícios adicionais de segurança (TLS, WAF, proteção DDoS).

---

## Pergunta 37 — Domínio: Design resilient architectures
**Resposta correta: B)** Crie uma réplica de leitura do banco de dados e configure o script para consultar exclusivamente essa réplica.

**Por que as outras estão erradas:**
- **A)** *Exportação manual diária:* depende de intervenção manual, sujeita a erros, não resolve o problema durante a execução.
- **C)** *Multi-AZ:* oferece failover automático, mas não melhora desempenho de consultas de leitura nem reduz o impacto do script no banco principal.
- **D)** *ElastiCache:* pode reduzir carga em alguns cenários, mas não resolve quando o script exige dados constantemente atualizados; cache pode ficar desatualizado.

**Glossário:** Amazon RDS Single-AZ; Réplica de leitura; Multi-AZ; Amazon ElastiCache; Esforço operacional; Script.

**Explicação geral:** A réplica de leitura distribui a carga de leitura entre o banco principal e a réplica, evitando sobrecarga durante relatórios/consultas intensivas, com replicação assíncrona gerenciada automaticamente pelo RDS.

**Aplicação na vida real:** Relatórios de auditoria/geração de dados que degradam o banco de produção são isolados usando réplicas de leitura, comum em e-commerce, streaming, fintechs e sistemas corporativos.

---

## Pergunta 38 — Domínio: Design secure applications and architectures
**Resposta correta: D)** Armazene as credenciais do usuário do banco de dados no AWS Secrets Manager. Conceda as permissões necessárias do IAM para permitir que os servidores web acessem o AWS Secrets Manager.

**Por que as outras estão erradas:**
- **A)** *Arquivos criptografados com KMS no servidor web:* não oferece rotação automática; aumenta complexidade e risco.
- **B)** *Bucket S3 seguro:* não oferece rotação automática de credenciais.
- **C)** *Systems Manager OpsCenter:* ferramenta de gestão/resolução de incidentes operacionais, não para armazenamento/rotação de credenciais.

**Glossário:** AWS KMS; AWS Systems Manager OpsCenter; Amazon S3; AWS Secrets Manager; IAM; Amazon RDS Multi-AZ.

**Explicação geral:** Secrets Manager integra-se nativamente ao RDS, rotacionando credenciais automaticamente sem indisponibilidade, com acesso controlado via IAM — atendendo padrões de conformidade (ISO 27001, SOC 2, PCI-DSS).

**Aplicação na vida real:** Políticas internas de troca de senha a cada 30 dias são atendidas com Secrets Manager rotacionando automaticamente e sincronizando com o RDS, sem impactar aplicações em produção; acesso restrito via IAM e rastreável via CloudTrail.

---

## Pergunta 39 — Domínio: Design cost-optimized architectures
**Resposta correta: A)** Use instâncias On-Demand para as instâncias EC2 de produção. Use instâncias Spot para as instâncias EC2 de desenvolvimento e teste, com automação para desligamento quando não estiverem em uso.

**Por que as outras estão erradas:**
- **B) e C)** *Spot para produção + Reservadas para dev/teste:* Spot pode ser interrompida a qualquer momento, inadequado para produção 24/7; Reservadas para dev/teste geram custo fixo mesmo sem uso, reduzindo flexibilidade.
- **D)** *Reservadas para produção + On-Demand para dev/teste:* não aproveita a economia e flexibilidade das instâncias Spot para ambientes intermitentes, resultando em custo mais alto.

**Glossário:** Instância On-Demand; Instância Spot; Instância Reservada; Automação de desligamento.

**Explicação geral:** On-Demand garante disponibilidade contínua para produção (24/7); Spot oferece grandes descontos para dev/teste (uso ~8h/dia), combinada com automação de desligamento fora do horário de uso.

**Aplicação na vida real:** Equipes ágeis mantêm produção em On-Demand/Reservadas e ambientes de teste/dev em Spot com desligamento automático (ex.: AWS Instance Scheduler), reduzindo custos mensais significativamente — prática de FinOps.

---

## Pergunta 40 — Domínio: Design operationally excellent architectures
**Resposta correta: A)** Configure o Amazon S3 para enviar uma notificação de evento para uma fila Amazon Simple Queue Service (Amazon SQS). Use uma função AWS Lambda para ler da fila e processar os dados. Armazene o arquivo JSON resultante no Amazon DynamoDB.

**Por que as outras estão erradas:**
- **B)** *EventBridge + Kinesis Data Streams + Lambda + Aurora:* Kinesis Data Streams é desnecessário para eventos intermitentes/pequenos arquivos; Aurora adiciona complexidade/custo desnecessários para dados JSON simples.
- **C)** *Amazon EMR + Aurora:* EMR é para processamento em larga escala/big data, excessivo para processamento simples e rápido; Aurora aumenta custo/complexidade.
- **D)** *SQS + instâncias EC2 + DynamoDB:* uso de EC2 exige gerenciamento manual de escalabilidade/manutenção, menos eficiente que uma solução serverless.

**Glossário:** Amazon S3; Amazon EventBridge; Amazon Kinesis Data Streams; AWS Lambda; Amazon SQS; Amazon EC2; Amazon EMR; Amazon Aurora; Amazon DynamoDB.

**Explicação geral:** S3 como entrada + SQS desacoplando + Lambda processando de forma elástica + DynamoDB armazenando resultado JSON forma uma arquitetura serverless, escalável e de baixo custo, ideal para demanda variável.

**Aplicação na vida real:** Plataformas de upload de arquivos, análise de logs e processamento de imagens usam esse padrão para reduzir complexidade/custos, escalando automaticamente em picos sem servidores ociosos.

---

## Pergunta 41 — Domínio: Design high-performing architectures
**Resposta correta: C)** Use o Amazon API Gateway com o AWS Lambda.

**Por que as outras estão erradas:**
- **A)** *QuickSight + Redshift:* voltados para visualização/análise histórica, não para servir dados em tempo real via API REST com baixa latência.
- **B)** *Athena + S3:* ideal para consultas ad hoc/análises históricas em batch, não para dados contínuos em tempo real via API.
- **D)** *API Gateway + Kinesis Data Analytics:* Kinesis Data Analytics é para análises contínuas de streams, não para servir diretamente dados via API REST sob demanda.

**Glossário:** Amazon API Gateway; AWS Lambda; Amazon Kinesis Data Analytics; Amazon QuickSight; Amazon Redshift; Amazon Athena; API REST; Latência.

**Explicação geral:** API Gateway gerencia requisições de forma segura/escalável; Lambda processa dinamicamente sem servidores dedicados — baixa latência, alta disponibilidade e elasticidade automática, ideal para rastreamento em tempo real.

**Aplicação na vida real:** Apps de mobilidade urbana (bicicletas compartilhadas) usam API Gateway + Lambda para expor localização em tempo real com baixa latência e escalabilidade automática em horários de pico.

---

## Pergunta 42 — Domínio: Design operationally excellent architectures
**Resposta correta: D)** Crie um stream de entrega do Amazon Kinesis Data Firehose. Configure o grupo de logs como a fonte dos streams de entrega. Configure o Amazon OpenSearch Service (antigo Amazon Elasticsearch Service) como o destino dos streams de entrega.

**Por que as outras estão erradas:**
- **A)** *Kinesis Agent em cada servidor:* exige instalação/manutenção de agentes em cada servidor, aumentando complexidade operacional.
- **B)** *Lambda invocada pelo grupo de logs:* aumenta esforço operacional (gerenciar função, escalabilidade, falhas no pipeline).
- **C)** *Assinatura de logs do CloudWatch direto para OpenSearch:* CloudWatch Logs não suporta assinatura nativa direta para OpenSearch; é necessário um serviço intermediário (Firehose ou Lambda).

**Glossário:** Amazon CloudWatch Logs; Amazon OpenSearch Service; Kinesis Data Firehose; AWS Lambda; Assinatura de logs do CloudWatch; Kinesis Agent.

**Explicação geral:** Firehose é totalmente gerenciado, cuidando de escalabilidade/buffering/entrega automaticamente do CloudWatch Logs para o OpenSearch, dispensando Lambda personalizada ou agentes adicionais — menor esforço operacional.

**Aplicação na vida real:** E-commerces usam CloudWatch Logs + Firehose + OpenSearch para visualizar em tempo real erros de API, latência e picos de tráfego; setores regulados usam para centralizar logs para auditoria contínua.

---

## Pergunta 43 — Domínio: Design resilient architectures
**Resposta correta: A)** Use o Amazon Aurora MySQL com réplicas Aurora Multi-AZ para produção. Utilize a clonagem de banco de dados para criar o banco de dados de staging sob demanda.

**Por que as outras estão erradas:**
- **B)** *RDS Multi-AZ + instância de standby para staging:* a instância standby serve exclusivamente para failover automático, não pode ser usada como staging.
- **C)** *RDS Multi-AZ + backup/restauração via mysqldump:* mysqldump ainda causa atrasos/interrupções significativos devido ao tempo de exportar/importar.
- **D)** *Aurora Multi-AZ + backup/restauração via mysqldump:* mesmo com Aurora, usar mysqldump ainda causa atrasos e interrupções no staging.

**Glossário:** Amazon RDS Multi-AZ; Réplicas de leitura; Instância de standby; Amazon Aurora MySQL; Clonagem de banco de dados; mysqldump.

**Explicação geral:** Clonagem do Aurora cria cópias consistentes/isoladas em minutos, compartilhando o mesmo armazenamento subjacente, sem exportação completa nem impacto na produção — eliminando a latência causada pelo processo anterior de exportação a cada 4h.

**Aplicação na vida real:** Ambientes de produção/teste/homologação sincronizados sem afetar performance usam clonagem do Aurora para testar versões, validar migrações de esquema e executar testes de carga com segurança.

---

## Pergunta 44 — Domínio: Design secure applications and architectures
**Resposta correta (Selecione três): B), D) e E)**
- **B)** Configure o grupo de segurança para o tier web para permitir tráfego de saída na porta 443 para 0.0.0.0/0.
- **D)** Configure o grupo de segurança para o tier de banco de dados para permitir tráfego de entrada na porta 1433 do grupo de segurança para o tier web.
- **E)** Configure o grupo de segurança para o tier web para permitir tráfego de entrada na porta 443 de 0.0.0.0/0.

**Por que as outras estão erradas:**
- **A)** *Banco negando todo tráfego exceto o permitido pela web:* grupos de segurança são permissivos por padrão e não suportam regras explícitas de "negação" — apenas o permitido é aceito, o resto é negado automaticamente.
- **C)** *Banco permitindo saída nas portas 443/1433 para o tier web:* o banco normalmente não precisa iniciar conexões para a web; o foco deve ser tráfego de entrada da web para o banco.
- **F)** *Banco permitindo entrada na porta 443 do tier web:* o banco (SQL Server) não precisa da porta 443 (HTTPS); deve usar apenas a porta 1433.

**Glossário:** Grupo de Segurança; Porta 1433; Porta 443; 0.0.0.0/0; Sub-rede pública; Sub-rede privada.

**Explicação geral:** O banco (sub-rede privada) deve aceitar entrada apenas na porta 1433 vinda do grupo de segurança da web; a camada web (sub-rede pública) deve permitir entrada/saída na porta 443 para acesso público via HTTPS e chamadas externas.

**Aplicação na vida real:** Arquiteturas corporativas segmentam camadas (web/aplicação/banco) para reduzir superfície de ataque, essencial em setores regulados (PCI-DSS, HIPAA, GDPR), facilitando auditorias e troubleshooting.

---

## Pergunta 45 — Domínio: Design resilient architectures
**Resposta correta: D)** Implante e configure o Amazon FSx for Windows File Server na AWS. Implante e configure um Amazon FSx File Gateway on-premises. Mova os dados dos arquivos on-premises para o FSx File Gateway. Configure as cargas de trabalho na nuvem para usar o FSx for Windows File Server na AWS. Configure as cargas de trabalho on-premises para usar o FSx File Gateway.

**Por que as outras estão erradas:**
- **A) e C)** *S3 File Gateway:* não suporta nativamente ACLs/bloqueios de arquivo do Windows, exigindo mudanças nos padrões de acesso e não garantindo baixa latência on-premises.
- **B)** *FSx for Windows apenas na AWS (sem gateway):* não permite acesso simultâneo transparente on-premises e nuvem com baixa latência local.

**Glossário:** Amazon FSx for Windows File Server; FSx File Gateway; Amazon S3 File Gateway; VPN Site-to-Site; ACLs.

**Explicação geral:** FSx for Windows na AWS + FSx File Gateway on-premises permite acesso simultâneo com baixa latência local, suporte completo a ACLs/bloqueios/Active Directory, com VPN site-to-site garantindo comunicação segura.

**Aplicação na vida real:** Migrações híbridas (SharePoint, ERPs, servidores de arquivos Windows) usam FSx + FSx File Gateway para manter usuários locais acessando os mesmos compartilhamentos sem reconfigurar aplicações, comum em fábricas e fusões/aquisições.

---

## Pergunta 46 — Domínio: Design resilient architectures
**Resposta correta: B)** Crie três gateways NAT, um para cada sub-rede pública em cada AZ. Crie uma tabela de rotas privada para cada AZ que encaminhe o tráfego não-VPC para o gateway NAT em sua respectiva AZ.

**Por que as outras estão erradas:**
- **A)** *Segundo Internet Gateway em sub-rede privada:* Internet Gateways não podem ser associados a sub-redes privadas dessa forma; não oferece isolamento necessário.
- **C)** *Instâncias NAT (uma por AZ):* exigem gerenciamento manual, monitoramento constante e não escalam automaticamente como o NAT Gateway gerenciado.
- **D)** *"Gateway de internet somente de saída":* recurso não existe na AWS; o correto é NAT Gateway.

**Glossário:** VPC; Sub-rede pública; Sub-rede privada; Gateway NAT (NAT Gateway); Instância NAT; Internet Gateway; Zonas de Disponibilidade (AZs).

**Explicação geral:** Um NAT Gateway gerenciado por AZ permite que sub-redes privadas acessem a internet para atualizações sem exposição direta, mantendo tráfego dentro da mesma zona, evitando dependências cruzadas e pontos únicos de falha.

**Aplicação na vida real:** Recursos internos sensíveis (bancos de dados, back-ends) precisam de acesso externo pontual (updates, dependências); NAT Gateway por AZ garante isso de forma resiliente, comum em setores financeiro, industrial e governamental.

---

## Pergunta 47 — Domínio: Design resilient architectures
**Resposta correta: B)** Usar Amazon Kinesis Data Streams para capturar e processar os dados em tempo real, e armazenar os dados no Amazon S3 para armazenamento durável e escalável.

**Por que as outras estão erradas:**
- **A)** *Redshift + Lambda:* Redshift é otimizado para consultas analíticas complexas, não para ingestão contínua em tempo real de dados IoT.
- **C)** *DynamoDB para armazenar e processar:* baixa latência para armazenamento, mas não é projetado para processamento contínuo de streams em tempo real.
- **D)** *RDS + SQS:* RDS não escala facilmente para grandes volumes IoT; SQS não é adequado para processamento contínuo/analítico de fluxos.

**Glossário:** Amazon Kinesis Data Streams; Amazon S3; Amazon Redshift; AWS Lambda; Amazon DynamoDB; Amazon RDS; Amazon SQS.

**Explicação geral:** Kinesis Data Streams captura/processa dados em tempo real com escalabilidade automática; S3 armazena com durabilidade de 99,999999999% e custo otimizado — separação entre ingestão e armazenamento é o padrão recomendado.

**Aplicação na vida real:** Startups de IoT (sensores de temperatura, telemetria veicular) usam Kinesis + S3 para processar em tempo real e armazenar histórico para ML/dashboards, comum em indústria 4.0 e cidades inteligentes.

---

## Pergunta 48 — Domínio: Design resilient architectures
**Resposta correta: A)** Use o Amazon MQ com brokers ativos/standby configurados em duas zonas de disponibilidade. Adicione um grupo de Auto Scaling para as instâncias consumidoras EC2 em duas zonas de disponibilidade. Use o Amazon RDS para MySQL com Multi-AZ habilitado.

**Por que as outras estão erradas:**
- **B)** *Amazon MQ ativo/standby + instância adicional (sem Auto Scaling) + RDS Multi-AZ:* ausência de Auto Scaling exige gerenciamento manual, aumentando complexidade — objetivo era reduzi-la.
- **C)** *Amazon MQ ativo/standby + instância adicional + replicação manual do MySQL:* replicação manual e gerenciamento individual de instâncias aumentam a complexidade operacional.
- **D)** *Dois servidores ActiveMQ + instância adicional + replicação manual do MySQL:* mantém complexidade elevada e risco de falhas por ausência de automação.

**Glossário:** Amazon MQ; Brokers ativos/standby; Auto Scaling; Amazon RDS Multi-AZ; Replicação manual.

**Explicação geral:** Amazon MQ (gerenciado) com ativo/standby + Auto Scaling para consumidores + RDS Multi-AZ reduz complexidade operacional via failover/escalabilidade automáticos em todos os componentes críticos.

**Aplicação na vida real:** Migração de infraestrutura on-premises gerenciada manualmente para serviços gerenciados (Amazon MQ, RDS Multi-AZ, Auto Scaling) reduz esforço administrativo e aumenta confiabilidade — comum em sistemas financeiros, e-commerce e ERPs.

---

## Pergunta 49 — Domínio: Design resilient architectures
**Resposta correta: D)** Substituir o Network Load Balancer (NLB) por um Application Load Balancer (ALB). Habilitar verificações de integridade HTTP fornecendo a URL do endpoint do aplicativo e configurar uma ação do Auto Scaling para substituir instâncias com falhas automaticamente.

**Por que as outras estão erradas:**
- **A)** *Alarme CloudWatch em UnhealthyHostCount do NLB:* NLB não realiza verificações HTTP, limitando a detecção de falhas específicas do aplicativo.
- **B)** *Cron job para verificar logs e reiniciar:* depende de scripts personalizados, menos escalável e mais sujeito a erros que recursos nativos da AWS.
- **C)** *Health check HTTP no próprio NLB:* NLB opera na camada 4 (transporte) e não suporta verificações de integridade baseadas em HTTP/HTTPS.

**Glossário:** Network Load Balancer (NLB); Application Load Balancer (ALB); Verificações de integridade (Health Checks); Auto Scaling; Amazon CloudWatch.

**Explicação geral:** ALB opera na camada 7 e realiza health checks HTTP reais (ex.: detectar respostas 500), redirecionando tráfego apenas para instâncias saudáveis; integrado a Auto Scaling, substitui automaticamente instâncias com falha.

**Aplicação na vida real:** E-commerces usam ALB com verificação em endpoints (/status, /health) + Auto Scaling + CloudWatch para detectar e substituir instâncias com falha automaticamente, eliminando downtime e tarefas manuais de recuperação.

---

## Pergunta 50 — Domínio: Design resilient architectures
**Resposta correta: C)** Configure uma API do Amazon API Gateway para enviar dados para um stream de dados do Amazon Kinesis. Crie um stream de entrega do Amazon Kinesis Data Firehose que usa o stream de dados do Kinesis como uma fonte de dados. Use funções AWS Lambda para transformar os dados. Use o stream de entrega do Kinesis Data Firehose para enviar os dados para o Amazon S3.

**Por que as outras estão erradas:**
- **A)** *EC2 hospedando API + Kinesis + Firehose + Lambda + S3:* hospedar a API em EC2 aumenta complexidade e esforço de gerenciamento comparado ao API Gateway.
- **B)** *API Gateway + AWS Glue + Lambda + S3:* Glue é otimizado para ETL em lote (batch), não para ingestão/transformação em tempo real.
- **D)** *EC2 hospedando API + Glue:* aumenta esforço operacional (gerenciar EC2) e Glue não é ideal para tempo real.

**Glossário:** Amazon API Gateway; AWS Lambda; Amazon Kinesis Data Streams; Amazon Kinesis Data Firehose; AWS Glue; Amazon S3.

**Explicação geral:** API Gateway recebe dados; Kinesis Data Streams processa/distribui em tempo real; Lambda transforma sem provisionar servidores; Firehose entrega automaticamente para S3 — arquitetura serverless completa para ingestão em tempo real.

**Aplicação na vida real:** Sensores IoT, logs de aplicação e transações financeiras em tempo real usam essa pilha para dashboards, monitoramento de fraude e telemetria industrial, com baixo esforço operacional e alta resiliência.

---

## Pergunta 51 — Domínio: Design resilient architectures
**Resposta correta: A)** Crie um sistema de arquivos Amazon FSx for Windows File Server na AWS e defina o domínio Active Directory para autenticação.

**Por que as outras estão erradas:**
- **B)** *Amazon EFS + Active Directory:* EFS é compatível com NFS (Linux/Unix), não oferece suporte nativo a SMB nem integração direta com Active Directory.
- **C)** *AWS Storage Gateway (compartilhamento SMB):* não é solução nativa altamente disponível/escalável na nuvem para esse fim, além de não oferecer integração direta com AD.
- **D)** *Bucket S3 montado como volume:* S3 é armazenamento de objetos, não suporta montagem nativa como sistema de arquivos SMB/NFS nem integração com AD.

**Glossário:** Amazon FSx for Windows File Server; Amazon EFS; AWS Storage Gateway; Amazon S3; Active Directory; SMB; Alta disponibilidade.

**Explicação geral:** FSx for Windows oferece suporte nativo ao protocolo SMB, compatível com SharePoint, SQL Server, servidores de arquivos, totalmente gerenciado, com integração ao Active Directory e alta disponibilidade automática entre AZs.

**Aplicação na vida real:** Migrações de servidores de arquivos Windows locais (SharePoint, ERPs) usam FSx for Windows como substituto direto, preservando permissões/autenticação AD sem reconfigurar aplicações.

---

## Pergunta 52 — Domínio: Design resilient architectures
**Resposta correta (Selecione duas): D) e E)**
- **D)** Use o AWS Database Migration Service (DMS) com captura de alterações (CDC) para capturar as atualizações do banco de dados Amazon RDS e enviar os dados para um tópico Amazon SNS, que distribui as mensagens para múltiplas filas Amazon SQS consumidas pelos sistemas de destino.
- **E)** Configure triggers no banco de dados Amazon RDS para registrar alterações em uma tabela auxiliar e use o AWS Database Migration Service (DMS) com captura de alterações (CDC) para enviar esses dados para um Amazon Kinesis Data Stream. Em seguida, crie uma função AWS Lambda acionada pelo Kinesis para processar os dados e enviá-los para uma fila Amazon Simple Queue Service (Amazon SQS) padrão para os sistemas de destino consumirem.

**Por que as outras estão erradas:**
- **A)** *EventBridge Scheduler consultando o RDS periodicamente:* abordagem por polling, não eficiente/em tempo real, causa atrasos e carga extra no banco.
- **B)** *EventBridge monitorando logs do RDS diretamente:* EventBridge não captura diretamente alterações do RDS; fila FIFO não é necessária sem requisito de ordem estrita explícito.
- **C)** *Triggers no RDS escrevendo diretamente em SQS:* RDS não suporta integração direta de triggers com SQS; falta componente intermediário.

**Glossário:** Amazon RDS; Trigger no banco de dados; AWS DMS; Captura de alterações (CDC); Amazon Kinesis Data Stream; AWS Lambda; Amazon SQS; Amazon EventBridge; Amazon SNS; Polling; Fila FIFO.

**Explicação geral:** Como o RDS não emite eventos diretamente para o Lambda, é preciso capturar alterações via DMS/CDC (ou triggers + CDC) e distribuir via SNS/Kinesis para múltiplas filas SQS, garantindo processamento em tempo real, desacoplamento e escalabilidade.

**Aplicação na vida real:** Cada venda em um e-commerce impacta faturamento, logística, estoque e CRM — DMS/CDC captura mudanças em tempo real e distribui via SNS/Kinesis para múltiplos subsistemas de forma assíncrona e ordenada, sem sobrecarregar o banco com polling.

---

## Pergunta 53 — Domínio: Design secure applications and architectures
**Resposta correta (Selecione duas): A) e C)**
- **A)** Crie uma política de bucket que limite o acesso apenas à camada de aplicação executando na VPC.
- **C)** Configure um endpoint de gateway VPC para o Amazon S3 dentro da VPC.

**Por que as outras estão erradas:**
- **B)** *Usuário IAM com credenciais copiadas para a EC2:* prática insegura, pode levar a vazamento de credenciais; roles IAM são a abordagem recomendada.
- **D)** *Instância NAT para acessar S3:* não é necessária quando há endpoint de gateway VPC, que é mais seguro, eficiente e econômico.
- **E)** *Política tornando objetos públicos:* contraria o requisito de segurança, expõe dados sensíveis publicamente.

**Glossário:** Endpoint de gateway VPC; Política de bucket S3; Roles IAM; Instância NAT; VPC; Política de acesso.

**Explicação geral:** Endpoint de gateway VPC cria rota privada entre a VPC e o S3, sem tráfego pela internet; política de bucket restringindo acesso somente à VPC reforça segurança, mantendo tráfego dentro da rede AWS.

**Aplicação na vida real:** Dados sensíveis de clientes (LGPD, PCI-DSS) armazenados em S3 e acessados por EC2 em VPC usam VPC Gateway Endpoint + política de bucket restrita para bloquear qualquer acesso externo não autorizado.

---

## Pergunta 54 — Domínio: Design secure applications and architectures
**Resposta correta: C)** Armazenar os documentos em um bucket Amazon S3 com Bloqueio de Objetos S3 (S3 Object Lock) ativado e configurar políticas de retenção legais para 7 anos.

**Por que as outras estão erradas:**
- **A)** *EFS somente leitura:* não garante imutabilidade nem retenção regulatória; permissões podem ser alteradas.
- **B)** *Ciclo de vida movendo para Glacier após 30 dias:* não impede modificação/exclusão dos objetos antes da transição; Glacier não garante imutabilidade nativa.
- **D)** *Versionamento + política de exclusão após 7 anos:* versionamento não impede que a versão atual seja sobrescrita/excluída antes do prazo por usuários com permissão.

**Glossário:** Amazon EFS; Amazon S3; Amazon Glacier; Versionamento S3; S3 Object Lock; Retenção Legal; Política de ciclo de vida.

**Explicação geral:** S3 Object Lock com retenção configurada (modos Governance/Compliance) impede alteração/exclusão dos objetos, mesmo por administradores no modo Compliance — atendendo requisitos regulatórios rigorosos.

**Aplicação na vida real:** Instituições financeiras retêm relatórios contábeis por 7 anos usando Object Lock em modo Compliance, garantindo que ninguém, nem administradores, exclua os dados antes do prazo — atendendo normas SEC 17a-4, HIPAA, LGPD.

---

## Pergunta 55 — Domínio: Design resilient architectures
**Resposta correta: D)** Configure a recuperação point-in-time (PITR) do DynamoDB para a tabela. Em caso de corrupção, restaure a tabela para o ponto no tempo desejado dentro dos últimos 35 dias, garantindo o atendimento ao RPO e RTO estabelecidos.

**Por que as outras estão erradas:**
- **A)** *Tabelas globais + failover para outra região:* tabelas globais oferecem tolerância a falhas, não corrigem/revertem corrupção de dados (a corrupção seria replicada).
- **B)** *Snapshots EBS a cada 15 min:* DynamoDB não usa EBS, não é possível fazer snapshots EBS da tabela.
- **C)** *Exportar para S3 Glacier diariamente:* tempo de recuperação do Glacier é lento demais para o RTO de 1 hora.

**Glossário:** RPO; RTO; DynamoDB Point-in-Time Recovery (PITR); Amazon S3 Glacier; Tabelas Globais do DynamoDB; Amazon EBS.

**Explicação geral:** PITR restaura a tabela para qualquer ponto nos últimos 35 dias, totalmente gerenciado, sem scripts personalizados — atende RPO de 15 minutos e RTO de 1 hora com baixo esforço operacional.

**Aplicação na vida real:** Exclusões acidentais em sistemas financeiros/e-commerce são corrigidas restaurando a tabela ao estado minutos antes do incidente via PITR, evitando perdas e mantendo continuidade sem ferramentas externas de backup.

---

## Pergunta 56 — Domínio: Design resilient architectures
**Resposta correta: D)** Provisione uma conexão AWS Direct Connect para a região desejada como conexão principal e configure uma conexão VPN site-to-site como backup para ser usada caso a conexão Direct Connect falhe, equilibrando alta performance e custo-eficiência.

**Por que as outras estão erradas:**
- **A)** *VPN site-to-site com túneis redundantes:* oferece alta disponibilidade e baixo custo, mas não atende à exigência de baixa latência/alta performance da conexão principal.
- **B)** *Direct Connect + "failover automático via AWS CLI" criando backup Direct Connect:* não existe recurso nativo de failover que crie automaticamente uma conexão Direct Connect de backup.
- **C)** *Duas conexões Direct Connect dedicadas:* garante alta disponibilidade/baixa latência, mas não é custo-eficiente, pois manter duas conexões dedicadas é caro.

**Glossário:** AWS Direct Connect; VPN site-to-site; Failover; Alta disponibilidade; Custo-eficiência.

**Explicação geral:** Direct Connect como conexão principal oferece baixa latência/alta performance; VPN site-to-site como backup garante continuidade a um custo bem menor que duplicar o Direct Connect — equilíbrio ideal entre performance e economia.

**Aplicação na vida real:** Bancos conectam datacenters à AWS via Direct Connect para transações/replicação de dados, com VPN de contingência configurada para failover automático em caso de falha, mantendo operações críticas ativas sem duplicar custos.

---

## Pergunta 57 — Domínio: Design cost-optimized architectures
**Resposta correta (Selecione duas): A) e C)**
- **A)** Crie o novo site e implemente-o em um bucket Amazon S3 com hospedagem de site estático habilitada.
- **C)** Configure o Amazon CloudFront na frente do site para usar a funcionalidade HTTPS.

**Por que as outras estão erradas:**
- **B)** *AWS Lambda para gerenciar/servir o conteúdo:* desnecessário para site estático sem conteúdo dinâmico; aumenta complexidade e custo sem benefício.
- **D)** *AWS WAF na frente do site para fornecer HTTPS:* WAF é firewall de aplicação (proteção contra ameaças), não fornece HTTPS; usar apenas para isso é custo/complexidade desnecessários.
- **E)** *Auto Scaling de EC2 atrás de ALB:* introduz complexidade e custos elevados (gerenciar instâncias, balanceador, atualizações de SO) para um site estático de baixa frequência de atualização.

**Glossário:** AWS Lambda; Amazon API Gateway; Amazon Aurora MySQL; Amazon SQS FIFO; Amazon RDS Proxy; Retry; Armazenamento local da Lambda.

**Explicação geral:** S3 com hospedagem de site estático oferece alta escalabilidade, disponibilidade e baixo custo para sites sem conteúdo dinâmico; CloudFront na frente adiciona HTTPS nativo e distribuição global de baixa latência, sem aumentar esforço operacional.

**Aplicação na vida real:** Sites corporativos institucionais, atualizados poucas vezes ao ano, migram de CMS custosos para S3 + CloudFront, reduzindo drasticamente custos de manutenção e mantendo segurança/performance.

---

## Pergunta 58 — Domínio: Design resilient architectures
**Resposta correta (Selecione duas): C) e E)**
- **C)** Use o AWS Shield Advanced para proteger o site contra ataques DDoS em larga escala, aproveitando mitigação automatizada e suporte especializado.
- **E)** Configure o site para usar o Amazon CloudFront para distribuir conteúdo estático e dinâmico, reduzindo a carga direta nas instâncias EC2 e aproveitando a proteção integrada contra DDoS.

**Por que as outras estão erradas:**
- **A)** *EC2 Spot em ASG por CPU:* Spot pode ser interrompida a qualquer momento (inadequado para carga crítica); Auto Scaling não oferece proteção direta contra DDoS.
- **B)** *GuardDuty bloqueando IPs automaticamente:* GuardDuty gera alertas, mas não executa bloqueios automáticos.
- **D)** *Lambda adicionando IPs às ACLs de rede da VPC:* ACLs de rede têm limitações rígidas de número de regras, não escalam bem para DDoS em larga escala.

**Glossário:** AWS Shield Advanced; Amazon CloudFront; Amazon GuardDuty; Instâncias Spot; Auto Scaling; ACLs de rede da VPC; AWS Lambda.

**Explicação geral:** Shield Advanced oferece mitigação automática/inteligência de ameaças em tempo real; CloudFront distribui globalmente e absorve picos/ataques antes de atingirem a origem — combinação de defesa em profundidade recomendada pela AWS.

**Aplicação na vida real:** E-commerces em campanhas promocionais usam CloudFront + Shield Advanced para garantir disponibilidade contínua mesmo sob ataques DDoS intencionais ou picos legítimos de acesso, protegendo reputação e receita.

---

## Pergunta 59 — Domínio: Design resilient architectures
**Resposta correta: B)** Use o AWS Lambda para processar as fotos. Armazene as fotos no Amazon S3. Mantenha o DynamoDB para armazenar os metadados.

**Por que as outras estão erradas:**
- **A)** *Aumentar para 3 instâncias EC2 + volumes io2 EBS:* escalonamento manual, sem elasticidade automática; EBS não é solução escalável/econômica para arquivos estáticos.
- **C)** *Kinesis Data Firehose para processar/armazenar fotos:* Firehose é para ingestão contínua de dados, não para processamento/manipulação de imagens nem armazenamento de arquivos binários.
- **D)** *Lambda processando + fotos e metadados no DynamoDB:* DynamoDB não é recomendado para armazenar grandes arquivos binários como fotos (custo elevado, problemas de desempenho).

**Glossário:** AWS Lambda; Amazon S3; Amazon DynamoDB; Amazon EC2; Amazon EBS io2; Amazon Kinesis Data Firehose; Escalabilidade automática.

**Explicação geral:** Lambda processa imagens (redimensionar, aplicar molduras) em resposta a eventos do S3 sem gerenciar servidores; S3 armazena os arquivos de forma durável/econômica; DynamoDB mantém metadados de forma eficiente — arquitetura elástica para demanda variável.

**Aplicação na vida real:** Apps de upload de fotos com picos sazonais/promocionais escalam automaticamente com Lambda + S3 + DynamoDB, sem servidores adicionais, reduzindo custo e mantendo alta disponibilidade.

---

## Pergunta 60 — Domínio: Design resilient architectures
**Resposta correta: D)** Use o AWS Fargate no Amazon Elastic Container Service (Amazon ECS) para executar o aplicativo conteinerizado com Auto Scaling de Serviço. Use um Application Load Balancer para distribuir as solicitações de entrada.

**Por que as outras estão erradas:**
- **A)** *AWS Lambda com novo código:* exige reescrever o código em linguagem suportada pelo Lambda, contrariando o requisito de mínima alteração.
- **B)** *Duas instâncias EC2 + ALB:* não oferece escalabilidade automática adequada e aumenta esforço de gerenciamento de infraestrutura.
- **C)** *AWS ParallelCluster (HPC):* projetado para cargas HPC, não para aplicações web conteinerizadas; configuração complexa, não minimiza esforço operacional.

**Glossário:** AWS Fargate; Amazon ECS; Auto Scaling; Application Load Balancer (ALB); AWS Lambda; AWS ParallelCluster; Amazon EC2.

**Explicação geral:** Fargate elimina gerenciamento de servidores/clusters; ECS orquestra os contêineres; ALB distribui tráfego; Auto Scaling ajusta a capacidade conforme a demanda — tudo sem exigir mudanças no código do aplicativo.

**Aplicação na vida real:** Migração de backend conteinerizado on-premises para ECS + Fargate mantém o código praticamente inalterado, com Auto Scaling ajustando contêineres em picos (ex.: promoções de e-commerce), reduzindo esforço operacional e tempo de implantação.

---

## Pergunta 61 — Domínio: Design secure applications and architectures
**Resposta correta (Selecione duas): D) e E)**
- **D)** Substitua o grupo de segurança atual do bastion host por um que permita apenas acesso de entrada do intervalo de IP público autorizado da empresa.
- **E)** Substitua o grupo de segurança atual das instâncias da aplicação por um que permita acesso SSH de entrada apenas do endereço IP privado do bastion host.

**Por que as outras estão erradas:**
- **A)** *Instâncias da aplicação permitindo entrada do IP público do bastion:* a comunicação entre bastion e instâncias privadas deve ocorrer pelo IP privado (interno à VPC), não pelo IP público.
- **B)** *Bastion permitindo entrada do "intervalo de IP externo da empresa" (formulação vaga):* menos precisa/restritiva que especificar exatamente o IP público autorizado.
- **C)** *Bastion permitindo apenas entrada das instâncias do aplicativo:* inverte a lógica — o bastion precisa aceitar conexões externas da equipe de operações, não das instâncias internas.
- **F)** *Regra de entrada no bastion + regra de saída nas instâncias para o bastion:* a regra de saída nas instâncias é desnecessária para conexões SSH iniciadas pelo bastion, adicionando complexidade sem benefício.

**Glossário:** Bastion host; Sub-rede pública; Sub-rede privada; Grupo de segurança; IP privado; IP público; SSH.

**Explicação geral:** O bastion host, único ponto de entrada SSH, deve aceitar conexões apenas do IP público corporativo autorizado; as instâncias de aplicação (privadas) devem aceitar SSH apenas do IP privado do bastion, mantendo toda comunicação segregada e controlada.

**Aplicação na vida real:** Ambientes que hospedam dados sensíveis (financeiro, saúde) usam bastion host como único ponto de acesso administrativo, minimizando exposição de recursos internos à internet e garantindo rastreabilidade de acesso.

---

## Pergunta 62 — Domínio: Design cost-optimized architectures
**Resposta correta: A)** Amazon Simple Storage Service (Amazon S3)

**Por que as outras estão erradas:**
- **B)** *Amazon EFS:* escalável, mas custo mais elevado para armazenar grandes volumes de dados estáticos; mais indicado para acesso simultâneo contínuo.
- **C)** *Amazon OpenSearch Service:* voltado para busca/análise/visualização de dados, não é solução de armazenamento otimizada para custo em grandes volumes de documentos estáticos.
- **D)** *Amazon EBS:* armazenamento em bloco para EC2, não escala automaticamente para grandes variações de demanda; custo elevado para 900 TB.

**Glossário:** Amazon EC2; Zonas de Disponibilidade; Amazon EFS; Amazon EBS; Amazon OpenSearch Service; Amazon S3; Escalabilidade automática; Otimização de custos.

**Explicação geral:** S3 é a opção mais econômica e escalável para 900 TB de documentos de texto estáticos: durabilidade de 99,999999999%, escalabilidade automática sem provisionamento manual, e otimização adicional via classes de armazenamento (Standard-IA, Glacier) e políticas de ciclo de vida.

**Aplicação na vida real:** Provedores de conteúdo digital com picos de tráfego confiam no S3 para escalar automaticamente sem redimensionar infraestrutura, com acesso via API/SDK a partir de instâncias EC2 distribuídas em múltiplas AZs.

---

## Pergunta 63 — Domínio: Design resilient architectures
**Resposta correta: A)** Crie um sistema de arquivos Amazon FSx for Lustre. Anexe o sistema de arquivos ao servidor de origem no data center on-premises. Conecte o servidor de aplicação ao sistema de arquivos para acesso compartilhado e de alta performance.

**Por que as outras estão erradas:**
- **B)** *EFS configurado para suportar Lustre:* EFS não suporta o protocolo Lustre nativamente e não pode ser configurado para isso.
- **C)** *EC2 Windows com compartilhamento de arquivos Windows:* não é totalmente gerenciado pela AWS, não suporta Lustre, introduz complexidade operacional.
- **D)** *AWS Storage Gateway:* suporta NFS/SMB, mas não suporta nativamente o protocolo Lustre.

**Glossário:** Amazon FSx for Lustre; Lustre; Amazon EFS; AWS Storage Gateway; Protocolo Lustre.

**Explicação geral:** FSx for Lustre é o único serviço totalmente gerenciado com suporte nativo ao protocolo Lustre, permitindo acesso direto de clientes Lustre, armazenamento compartilhado de alta performance, e integração híbrida via rede com o data center on-premises.

**Aplicação na vida real:** Empresas de jogos, simulações científicas, renderização 3D e modelagens complexas usam FSx for Lustre para armazenamento compartilhado de alta velocidade, mantendo compatibilidade com aplicações já baseadas nesse protocolo.

---

## Pergunta 64 — Domínio: Design operationally excellent architectures
**Resposta correta: A)** Crie uma regra do AWS Config que verifica certificados que expirarão dentro de 30 dias. Configure o Amazon EventBridge para invocar um alerta personalizado por meio do Amazon SNS quando o AWS Config relatar um recurso não conforme.

**Por que as outras estão erradas:**
- **B)** *Regra do EventBridge detectando expiração diretamente:* EventBridge não possui eventos nativos que detectem diretamente a expiração de certificados ACM.
- **C)** *AWS Trusted Advisor + alarme CloudWatch:* Trusted Advisor não monitora/gera métricas específicas sobre expiração de certificados ACM.
- **D)** *Regra no próprio ACM publicando no SNS diariamente:* ACM não oferece funcionalidade nativa para criar regras/notificações automáticas de expiração dessa forma.

**Glossário:** AWS Certificate Manager (ACM); Amazon EventBridge; AWS Lambda; Amazon SNS; AWS Config; AWS Trusted Advisor.

**Explicação geral:** AWS Config avalia continuamente a conformidade dos certificados (ex.: expiração em 30 dias); quando não conforme, gera evento capturado pelo EventBridge, que aciona notificação via SNS — solução automatizada, gerenciada e sem scripts manuais.

**Aplicação na vida real:** Empresas com aplicações web críticas evitam interrupções por certificados SSL/TLS expirados configurando AWS Config + EventBridge + SNS para alertar a equipe de segurança com antecedência, mantendo conformidade (ISO 27001, SOC 2, LGPD).

---

## Pergunta 65 — Domínio: Design cost-optimized architectures
**Resposta correta: D)** Implantar um endpoint de gateway VPC para S3 no VPC e anexar uma política de endpoint que permita acesso aos buckets S3.

**Por que as outras estão erradas:**
- **A)** *Sub-rede pública + Internet Gateway:* gera custos desnecessários, pois o tráfego sai para a internet pública mesmo acessando um bucket na mesma região.
- **B)** *Gateway NAT + política de endpoint:* uso do NAT para acessar S3 na mesma região gera custos adicionais desnecessários de transferência de dados.
- **C)** *Amazon API Gateway + ajuste de tabela de rotas:* não otimiza custos de transferência para S3 na mesma região, adicionando complexidade/custo extra sem benefício direto.

**Glossário:** Endpoint de gateway VPC; Internet Gateway; Gateway NAT; Amazon API Gateway; Taxas de transferência de dados; Região AWS; Bucket S3; Sub-rede pública.

**Explicação geral:** Endpoint de gateway VPC para S3 mantém todo o tráfego dentro da rede privada da AWS, eliminando custos de transferência pela internet, reduzindo latência e aumentando segurança — ao contrário de Internet Gateway, NAT Gateway ou API Gateway, que envolvem saída desnecessária para a internet.

**Aplicação na vida real:** Empresas de mídia que processam grandes volumes de vídeo/imagem entre EC2 e S3 na mesma região implementam VPC Gateway Endpoint + política de bucket restrita à VPC, reduzindo drasticamente custos de transferência e melhorando desempenho.
