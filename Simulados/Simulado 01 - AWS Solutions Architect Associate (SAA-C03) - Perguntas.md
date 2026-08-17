## Pergunta 1
Uma empresa de processamento de imagens possui um aplicativo web que permite aos usuários fazer upload de imagens. O aplicativo armazena essas imagens em um bucket Amazon S3 e utiliza notificações de eventos do S3 para enviar eventos de criação de objetos para uma fila padrão do Amazon Simple Queue Service (SQS). A fila SQS é consumida por uma função AWS Lambda que processa as imagens e envia os resultados por e-mail aos usuários. No entanto, os usuários estão relatando o recebimento de múltiplos e-mails para uma única imagem enviada. O arquiteto de soluções determinou que a função Lambda está sendo invocada mais de uma vez pela mesma mensagem SQS. O que o arquiteto de soluções deve fazer para resolver esse problema com o menor esforço operacional?

**A)** Configure long polling na fila SQS aumentando o tempo de espera do ReceiveMessage para 30 segundos.
**B)** Altere a fila padrão do SQS para uma fila FIFO do SQS. Use o ID de desduplicação de mensagens para descartar mensagens duplicadas.
**C)** Modifique a função Lambda para excluir cada mensagem da fila SQS imediatamente após a mensagem ser lida, antes de processá-la.
**D)** Aumente o tempo de visibilidade na fila SQS para um valor maior que o tempo total do timeout da função Lambda e da janela de lote.

## Pergunta 2
Uma empresa de tecnologia está desenvolvendo um novo serviço de conversão de documentos que permite aos usuários carregar arquivos .pdf e convertê-los em imagens .jpg. A empresa estima um crescimento rápido, com mais de 700.000 usuários cadastrados, e cada arquivo .pdf tem em média 5 MB. A empresa precisa de uma solução escalável e econômica para armazenar os arquivos originais e convertidos, além de realizar a conversão automática dos arquivos. Qual a melhor solução para atender a esses requisitos?

**A)** Salve os arquivos .pdf no Amazon DynamoDB. Use o recurso DynamoDB Streams para invocar uma função AWS Lambda para converter os arquivos para o formato .jpg e armazená-los de volta no DynamoDB.
**B)** Salve os arquivos .pdf no Amazon S3. Configure um evento S3 PUT para invocar uma função AWS Lambda para converter os arquivos para o formato .jpg e armazená-los de volta no Amazon S3.
**C)** Carregue os arquivos .pdf em uma aplicação AWS Elastic Beanstalk que inclui instâncias Amazon EC2, armazenamento Amazon Elastic Block Store (Amazon EBS) e um grupo de Auto Scaling. Use um programa nas instâncias EC2 para converter os arquivos para o formato .jpg. Salve os arquivos .pdf e os arquivos .jpg no armazenamento EBS.
**D)** Carregue os arquivos .pdf em uma aplicação AWS Elastic Beanstalk que inclui instâncias Amazon EC2, armazenamento Amazon Elastic File System (Amazon EFS) e um grupo de Auto Scaling. Use um programa nas instâncias EC2 para converter os arquivos para o formato .jpg. Salve os arquivos .pdf e os arquivos .jpg no armazenamento EFS.

## Pergunta 3
Uma empresa está se preparando para implantar uma nova carga de trabalho serverless. Um arquiteto de soluções deve seguir o princípio do menor privilégio para configurar permissões que serão usadas para executar uma função AWS Lambda. A função será invocada por uma regra Amazon EventBridge (anteriormente Amazon CloudWatch Events). Qual solução atende a esses requisitos?

**A)** Adicione uma política baseada em recursos à função Lambda com a ação lambda:InvokeFunction e Service principal lambda.amazonaws.com.
**B)** Adicione uma política baseada em recursos à função Lambda com a ação lambda:InvokeFunction e Service principal * (qualquer entidade).
**C)** Adicione uma política baseada em recursos à função Lambda com a ação lambda:* e Service principal events.amazonaws.com.
**D)** Adicione uma política baseada em recursos à função Lambda com a ação lambda:InvokeFunction e Service principal events.amazonaws.com.

## Pergunta 4
Uma empresa possui aplicações rodando em instâncias Amazon EC2 dentro de uma VPC. Uma das aplicações precisa acessar a API do Amazon S3 para armazenar e recuperar objetos. As políticas de segurança da empresa exigem que nenhum tráfego dessas instâncias EC2 trafegue pela internet. Qual solução permitirá o acesso ao S3 atendendo a esses requisitos de segurança?

**A)** Configure um endpoint de gateway S3.
**B)** Crie um bucket S3 em uma sub-rede privada.
**C)** Configure um NAT Gateway na mesma sub-rede que as instâncias EC2.
**D)** Crie um bucket S3 na mesma região AWS das instâncias EC2.

## Pergunta 5
Uma empresa possui um aplicativo que gera um grande volume de arquivos, cada um com aproximadamente 5 MB, que são armazenados no Amazon S3. A política da empresa exige que esses arquivos sejam mantidos por 4 anos antes de serem excluídos. Embora a maioria dos arquivos seja acessada frequentemente nos primeiros 30 dias, raramente são acessados após esse período. No entanto, a acessibilidade imediata é necessária durante toda a vida útil dos arquivos, pois eles contêm dados críticos para os negócios. Qual solução de armazenamento oferece o melhor custo-benefício, atendendo a esses requisitos?

**A)** Mover arquivos do S3 Standard para o S3 Standard-Infrequent Access (S3 Standard-IA) após 30 dias. Excluir os arquivos após 4 anos.
**B)** Mover arquivos do S3 Standard para o S3 One Zone-Infrequent Access (S3 One Zone-IA) após 30 dias. Excluir os arquivos após 4 anos.
**C)** Mover arquivos do S3 Standard para o S3 Glacier após 30 dias. Excluir os arquivos após 4 anos.
**D)** Mover arquivos do S3 Standard para o S3 Standard-Infrequent Access (S3 Standard-IA) após 30 dias e, em seguida, para o S3 Glacier após 4 anos.

## Pergunta 6
Uma empresa precisa armazenar dados no Amazon S3 e deve garantir que esses dados permaneçam imutáveis por um período de tempo, permitindo que apenas usuários específicos possam modificar ou excluir os objetos posteriormente. Qual é a melhor abordagem para atender a esse requisito de imutabilidade e controle de acesso?

**A)** Crie um bucket S3 com o S3 Object Lock habilitado, ative o versionamento, defina um período de retenção de 100 anos e configure o modo de governança como padrão para novos objetos no bucket.
**B)** Crie um cofre no S3 Glacier e aplique uma política de bloqueio WORM (Write Once, Read Many) aos objetos armazenados.
**C)** Crie um bucket S3, utilize o AWS CloudTrail para monitorar eventos da API S3 que modifiquem objetos e, após notificações, restaure manualmente os objetos modificados a partir de backups de versões anteriores.
**D)** Crie um bucket S3 com o S3 Object Lock habilitado, ative o versionamento, aplique retenção legal (Legal Hold) aos objetos e conceda permissões S3 específicas via políticas IAM para os usuários que precisam excluir os objetos.

## Pergunta 7
Uma empresa deseja migrar um aplicativo multinível do ambiente local para a AWS com o objetivo de melhorar o desempenho e garantir que as transações não sejam perdidas quando uma camada do aplicativo estiver sobrecarregada. O aplicativo utiliza comunicação entre camadas por meio de serviços RESTful e, atualmente, transações são perdidas durante picos de demanda. Um arquiteto de soluções precisa modernizar o aplicativo e assegurar uma comunicação resiliente entre as camadas. Qual solução atende a esses requisitos de forma eficiente?

**A)** Use métricas do Amazon CloudWatch para analisar o histórico de desempenho do aplicativo e determinar a utilização máxima dos servidores. Aumente o tamanho das instâncias Amazon EC2 para atender aos requisitos de pico de desempenho.
**B)** Use o Amazon Simple Queue Service (Amazon SQS) para gerenciar a comunicação entre servidores de aplicação no Amazon EC2 em um grupo de Auto Scaling. Utilize o Amazon CloudWatch para monitorar o tamanho da fila e escalar os servidores EC2 quando falhas de comunicação forem detectadas.
**C)** Use o Amazon Simple Notification Service (Amazon SNS) para gerenciar a comunicação entre servidores de aplicação no Amazon EC2 em um grupo de Auto Scaling. Utilize o Amazon CloudWatch para monitorar o comprimento da fila e escalar conforme necessário.
**D)** Use o Amazon API Gateway para direcionar transações para funções AWS Lambda como a camada de aplicação. Utilize o Amazon Simple Queue Service (Amazon SQS) como a camada de comunicação entre os serviços de aplicação.

## Pergunta 8
Uma empresa hospeda um aplicativo em várias instâncias Amazon EC2. O aplicativo consome mensagens de uma fila Amazon SQS, grava os dados em uma tabela Amazon RDS e, em seguida, exclui a mensagem da fila. No entanto, registros duplicados estão sendo encontrados na tabela RDS, mesmo que a fila SQS não contenha mensagens duplicadas. O arquiteto de soluções deve garantir que as mensagens sejam processadas apenas uma vez. O que ele deve fazer para corrigir o problema?

**A)** Use a chamada da API AddPermission para adicionar permissões apropriadas.
**B)** Use a chamada da API CreateQueue para criar uma nova fila.
**C)** Use a chamada da API ChangeMessageVisibility para aumentar o tempo de visibilidade.
**D)** Use a chamada da API ReceiveMessage para definir um tempo de espera apropriado.

## Pergunta 9
Uma empresa hospeda um aplicativo utilizando funções AWS Lambda, que são invocadas por uma API do Amazon API Gateway. As funções Lambda salvam dados de clientes em um banco de dados Amazon Aurora MySQL. Durante as atualizações do banco de dados, as funções Lambda não conseguem estabelecer conexões, resultando em perda de dados para alguns eventos de clientes. Um arquiteto de soluções deve projetar uma solução que garanta que os dados dos clientes sejam armazenados corretamente, mesmo durante as atualizações do banco de dados. Qual das soluções a seguir atenderá a esses requisitos?

**A)** Provisione um proxy Amazon RDS para atuar entre as funções Lambda e o banco de dados. Configure as funções Lambda para se conectar ao proxy RDS para gerenciar conexões.
**B)** Armazene os dados dos clientes em uma fila Amazon Simple Queue Service (Amazon SQS) FIFO. Crie uma função Lambda separada que consome a fila e grava os dados no banco de dados após a conclusão das atualizações.
**C)** Persista os dados dos clientes no armazenamento local temporário das funções Lambda. Crie funções Lambda adicionais que escaneiem esse armazenamento local e salvem os dados no banco de dados posteriormente.
**D)** Aumente o tempo máximo de execução das funções Lambda e implemente um mecanismo de retry no código para tentar gravar os dados no banco de dados em caso de falha.

## Pergunta 10
Uma empresa utiliza o Amazon S3 para armazenar documentos de auditoria confidenciais. O bucket S3 foi configurado com políticas que restringem o acesso conforme o princípio do menor privilégio para a equipe de auditoria. Os gerentes estão preocupados com a exclusão acidental desses documentos e solicitam uma solução mais segura. Qual a melhor abordagem que um arquiteto de soluções deve adotar para proteger os documentos de auditoria?

**A)** Habilite a autenticação multifator (MFA) nas credenciais do usuário IAM para cada conta de usuário IAM da equipe de auditoria.
**B)** Habilite o versionamento e os recursos de exclusão MFA (MFA Delete) no bucket S3.
**C)** Use o AWS Key Management Service (AWS KMS) para criptografar o bucket S3 e restrinja as contas de usuário IAM da equipe de auditoria de acessar a chave KMS.
**D)** Adicione uma política de ciclo de vida do S3 às contas de usuário IAM da equipe de auditoria para negar a ação s3:DeleteObject durante as datas de auditoria.

## Pergunta 11
Uma empresa deseja migrar um data center on-premises para a AWS. O data center hospeda um servidor SFTP que armazena seus dados em um sistema de arquivos baseado em NFS. O servidor possui 200 GB de dados que precisam ser transferidos. O servidor deve ser hospedado em uma instância Amazon EC2 que utiliza um sistema de arquivos Amazon Elastic File System (Amazon EFS). Qual combinação de etapas um arquiteto de soluções deve seguir para automatizar essa tarefa? (Selecione duas.)

**A)** Use o AWS DataSync para criar uma configuração de local (location) adequada para o servidor SFTP on-premises e para o sistema de arquivos Amazon EFS.
**B)** Instale um agente AWS DataSync no data center on-premises para facilitar a transferência dos dados para o Amazon EFS.
**C)** Lance a instância EC2 na mesma Zona de Disponibilidade (AZ) em que o sistema de arquivos Amazon EFS está configurado para garantir baixa latência.
**D)** Use manualmente um comando de cópia do sistema operacional (como scp ou rsync) para transferir os dados para a instância EC2.
**E)** Crie um volume Amazon Elastic Block Store (Amazon EBS) secundário na instância EC2 para armazenar os dados.

## Pergunta 12
Uma empresa está executando um aplicativo conteinerizado em uma instância Amazon EC2. O aplicativo precisa baixar e usar certificados de segurança antes de se comunicar com outros sistemas internos da empresa. A solução precisa criptografar e descriptografar os certificados em tempo real e garantir armazenamento altamente disponível para os dados após a criptografia. Qual solução atenderá a esses requisitos com o menor esforço operacional?

**A)** Crie uma chave gerenciada pelo cliente no AWS Key Management Service (AWS KMS). Permita que o papel da instância EC2 utilize essa chave para criptografia e descriptografia. Armazene os dados criptografados em volumes Amazon Elastic Block Store (Amazon EBS).
**B)** Utilize o AWS Secrets Manager para armazenar os certificados criptografados como segredos. Atualize manualmente os certificados conforme necessário e controle o acesso com políticas IAM granulares.
**C)** Crie uma chave gerenciada pelo cliente no AWS Key Management Service (AWS KMS). Permita que o papel da instância EC2 utilize essa chave KMS para operações de criptografia e descriptografia em tempo real. Armazene os certificados criptografados no Amazon S3, aproveitando sua alta disponibilidade e durabilidade.
**D)** Crie uma função AWS Lambda que utilize bibliotecas de criptografia em Python para realizar as operações de criptografia e descriptografia. Armazene a função Lambda em um bucket Amazon S3 para distribuição e execução.

## Pergunta 13
Uma empresa implementou uma solução de DNS autogerenciada em três instâncias Amazon EC2 atrás de um Network Load Balancer (NLB) na região us-west-2. A maioria dos usuários da empresa está localizada nos Estados Unidos e na Europa. Para melhorar o desempenho e a disponibilidade, a empresa lança e configura três instâncias EC2 adicionais na região eu-west-1 e adiciona as novas instâncias a um segundo NLB. Qual solução deve ser usada para rotear o tráfego de forma eficiente entre as instâncias EC2 nas duas regiões?

**A)** Crie um acelerador padrão no AWS Global Accelerator. Configure grupos de endpoints nas regiões us-west-2 e eu-west-1 e adicione os dois NLBs como endpoints para esses grupos, permitindo que o Global Accelerator distribua o tráfego automaticamente com base no ponto de entrada mais próximo e na saúde dos endpoints.
**B)** Anexe endereços IP elásticos (EIPs) às seis instâncias EC2. Configure uma política de roteamento de geolocalização no Amazon Route 53 para rotear o tráfego diretamente para uma das instâncias e utilize uma distribuição Amazon CloudFront com o registro do Route 53 como origem.
**C)** Crie uma política de roteamento de geolocalização no Amazon Route 53 para direcionar as solicitações para um dos dois NLBs, e crie uma distribuição Amazon CloudFront que utilize o registro do Route 53 como origem para distribuir o conteúdo.
**D)** Substitua os NLBs por dois Application Load Balancers (ALBs). Configure uma política de roteamento de latência no Amazon Route 53 para rotear o tráfego para um dos ALBs e crie uma distribuição Amazon CloudFront usando o registro do Route 53 como origem.

## Pergunta 14
Uma empresa está desenvolvendo um aplicativo web de dois níveis na AWS. O aplicativo é hospedado em uma instância Amazon EC2 e se conecta diretamente a um banco de dados Amazon RDS. A empresa deve garantir que as credenciais do banco de dados não sejam codificadas no aplicativo e que possam ser rotacionadas automaticamente com o menor esforço operacional. Qual solução atende melhor a esses requisitos?

**A)** Armazene as credenciais do banco de dados em um arquivo de configuração dentro de um bucket Amazon S3 criptografado. Use regras do Amazon EventBridge para executar uma função AWS Lambda agendada que atualiza as credenciais do RDS e o arquivo de configuração simultaneamente. Utilize versionamento do S3 para garantir a possibilidade de reverter para versões anteriores.
**B)** Armazene as credenciais do banco de dados como parâmetros criptografados no AWS Systems Manager Parameter Store. Ative a rotação automática para os parâmetros criptografados. Anexe a permissão necessária ao papel do EC2 para conceder acesso aos parâmetros criptografados.
**C)** Armazene as credenciais do banco de dados como um segredo no AWS Secrets Manager. Ative a rotação automática para o segredo. Anexe a permissão necessária ao papel do EC2 para conceder acesso ao segredo.
**D)** Armazene as credenciais do banco de dados nos metadados da instância EC2. Use regras do Amazon EventBridge (Amazon CloudWatch Events) para executar uma função AWS Lambda agendada que atualiza as credenciais do RDS e os metadados da instância simultaneamente.

## Pergunta 15
Uma empresa recebe diariamente 10 TB de dados de várias máquinas localizadas em uma fábrica. Os dados são armazenados em formato JSON em uma rede de armazenamento (SAN) no local e precisam ser enviados ao Amazon S3 para análises quase em tempo real. A transferência deve ser segura, pois os dados são considerados sensíveis. Qual solução oferece a transferência de dados mais confiável e segura?

**A)** AWS DataSync pela internet pública
**B)** AWS Database Migration Service (AWS DMS) sobre internet pública
**C)** AWS Database Migration Service (AWS DMS) sobre AWS Direct Connect
**D)** AWS DataSync sobre AWS Direct Connect

## Pergunta 16
Uma empresa de streaming de vídeos está migrando seu conteúdo de mídia de 100 TB para a AWS. Os vídeos precisam estar disponíveis para usuários globais com baixa latência e devem ser acessíveis em vários formatos, conforme a região do usuário. A empresa também quer garantir que os custos de armazenamento e entrega sejam otimizados. Qual solução o arquiteto de soluções deve recomendar?

**A)** Armazenar os vídeos no Amazon S3 e usar o Amazon CloudFront para entregar o conteúdo globalmente.
**B)** Armazenar os vídeos no Amazon RDS e usar um Elastic Load Balancer para distribuir o tráfego para os usuários.
**C)** Usar Amazon EFS para armazenar os vídeos e configurar Amazon Route 53 para distribuir o tráfego entre várias zonas de disponibilidade.
**D)** Armazenar os vídeos em Amazon EBS e usar um Application Load Balancer para distribuir o tráfego globalmente.

## Pergunta 17
Uma empresa está se preparando para armazenar dados confidenciais no Amazon S3. Por exigências de conformidade, os dados devem ser criptografados em repouso. Além disso, é necessário registrar o uso das chaves de criptografia para auditoria, e as chaves precisam ser rotacionadas anualmente. Qual solução atende a esses requisitos com o menor esforço operacional?

**A)** Criptografia do lado do servidor com chaves gerenciadas pelo Amazon S3 (SSE-S3).
**B)** Criptografia do lado do servidor com chaves do AWS KMS (SSE-KMS) com rotação automática.
**C)** Criptografia do lado do servidor com chaves do AWS KMS (SSE-KMS) com rotação manual.
**D)** Criptografia do lado do servidor com chaves fornecidas pelo cliente (SSE-C).

## Pergunta 18
Uma empresa de e-commerce está migrando seu banco de dados MySQL local para o Amazon RDS. O banco de dados contém informações críticas de vendas, e a empresa deseja minimizar o tempo de inatividade durante a migração, além de garantir alta disponibilidade no novo ambiente na AWS. Qual é a melhor solução para atender a esses requisitos?

**A)** Usar o AWS Database Migration Service (DMS) com um dump inicial de banco de dados e desativar o banco de dados de origem durante a migração.
**B)** Usar o AWS Database Migration Service (DMS) com replicação contínua. Configurar o Amazon RDS para MySQL com uma implantação Multi-AZ.
**C)** Realizar um backup manual do banco de dados MySQL local, enviar o backup para o Amazon S3 e restaurar no Amazon RDS.
**D)** Migrar o banco de dados local diretamente para uma instância Amazon EC2 com MySQL instalado, utilizando uma ferramenta de sincronização manual.

## Pergunta 19
Uma empresa executa um trabalho AWS Glue de extração, transformação e carga (ETL) diariamente para processar dados XML armazenados em um bucket Amazon S3. Novos dados são adicionados ao bucket S3 diariamente, mas o trabalho AWS Glue está processando todos os dados, incluindo os já processados. Qual abordagem o arquiteto de soluções deve adotar para garantir que apenas novos dados sejam processados a cada execução?

**A)** Utilizar uma transformação de aprendizado de máquina (ML) FindMatches para identificar registros duplicados e evitar o reprocessamento dos dados já ingeridos.
**B)** Editar o trabalho para usar marcadores de trabalho (job bookmarks) do AWS Glue, que rastreiam o progresso das execuções anteriores e permitem processar apenas os dados novos ou modificados desde a última execução.
**C)** Editar o trabalho para excluir os dados do bucket S3 após o processamento, garantindo que dados antigos não sejam reprocessados.
**D)** Editar o trabalho definindo o campo NumberOfWorkers para 1, reduzindo a quantidade de recursos computacionais alocados para o trabalho.

## Pergunta 20
Uma empresa está utilizando uma instância Amazon RDS MySQL para armazenar dados de produtos e permitir que usuários internos acessem esses dados. Recentemente, a equipe de operações identificou uma queda no desempenho do aplicativo devido ao aumento no tráfego de leitura e gravação. O arquiteto de soluções foi encarregado de otimizar o desempenho do aplicativo separando o tráfego de leitura do tráfego de gravação de forma rápida e eficiente. O que o arquiteto de soluções deve recomendar?

**A)** Crie réplicas de leitura para o banco de dados. Configure as réplicas de leitura com os mesmos recursos de computação e armazenamento do banco de dados de origem.
**B)** Altere o banco de dados existente para uma implantação Multi-AZ. Atenda às solicitações de leitura da zona de disponibilidade primária.
**C)** Crie réplicas de leitura para o banco de dados. Configure as réplicas de leitura com metade dos recursos de computação e armazenamento do banco de dados de origem.
**D)** Altere o banco de dados existente para uma implantação Multi-AZ. Atenda às solicitações de leitura da zona de disponibilidade secundária.

## Pergunta 21
Uma empresa contratou um Parceiro Provedor de Serviços Gerenciados (MSP) da AWS para auxiliar na migração de seus aplicativos. Um arquiteto de soluções precisa compartilhar uma Amazon Machine Image (AMI) criptografada, que utiliza snapshots EBS com uma chave gerenciada pelo cliente do AWS KMS, da conta AWS da empresa para a conta AWS do MSP. Qual é a maneira mais segura de compartilhar essa AMI com o parceiro MSP?

**A)** Solicite que o MSP crie uma nova chave KMS e modifique a política da chave original para confiar nessa nova chave, compartilhando a AMI com a conta do MSP.
**B)** Torne a AMI e os snapshots EBS publicamente disponíveis e modifique a política da chave KMS para permitir que o MSP utilize a chave.
**C)** Modifique a propriedade launchPermission da AMI para compartilhá-la exclusivamente com a conta AWS do MSP e ajuste a política da chave KMS para permitir que a conta do MSP utilize a chave gerenciada pelo cliente.
**D)** Exporte a AMI para um bucket Amazon S3 na conta AWS do MSP e criptografe o bucket com uma chave KMS gerenciada pelo MSP.

## Pergunta 22
Uma empresa está desenvolvendo uma aplicação web que será executada em instâncias Amazon EC2 distribuídas por várias Zonas de Disponibilidade. A aplicação precisa acessar um repositório de documentos de 500 TB e garantir alta disponibilidade e durabilidade. O arquiteto de soluções deve recomendar uma solução de armazenamento que permita escalar automaticamente para lidar com picos de demanda, minimizando os custos operacionais. Qual solução é a mais adequada?

**A)** Amazon RDS (Relational Database Service)
**B)** Amazon Elastic Block Store (EBS)
**C)** Amazon S3 (Simple Storage Service)
**D)** Amazon Elastic File System (EFS)

## Pergunta 23
Uma empresa do setor de saúde está desenvolvendo uma aplicação que armazenará informações confidenciais de pacientes. Eles precisam garantir que os dados estejam criptografados em repouso e que somente usuários autorizados tenham acesso a esses dados. Além disso, a empresa necessita de uma solução que permita auditar o acesso aos dados para cumprir com regulamentações de conformidade. Qual é a melhor solução para atender a esses requisitos?

**A)** Armazenar os dados em um volume Amazon EBS criptografado e usar um firewall de rede para controlar o acesso.
**B)** Usar o Amazon RDS com criptografia nativa para armazenar os dados, mas não ativar o AWS CloudTrail.
**C)** Armazenar os dados no Amazon S3 e habilitar a criptografia do lado do servidor com chaves gerenciadas pelo AWS Key Management Service (SSE-KMS). Ativar o AWS CloudTrail para registrar todas as chamadas de API e auditar o acesso aos dados.
**D)** Armazenar os dados em um bucket Amazon S3 e usar criptografia do lado do cliente (CSE).

## Pergunta 24
Uma empresa está planejando usar uma tabela Amazon DynamoDB para armazenar dados. A empresa deseja otimizar os custos e gerenciar picos de tráfego de maneira eficiente. Durante as manhãs, o uso da tabela será baixo, mas à noite, o tráfego de leitura e gravação pode ser imprevisível, com picos rápidos. Qual a melhor estratégia para gerenciar esses picos de tráfego de forma eficiente e econômica?

**A)** Crie uma tabela DynamoDB com capacidade provisionada e auto scaling configurado.
**B)** Crie uma tabela DynamoDB no modo de capacidade provisionada e configure-a como uma tabela global.
**C)** Crie uma tabela DynamoDB no modo de capacidade sob demanda.
**D)** Crie uma tabela DynamoDB com um índice global secundário (GSI).

## Pergunta 25
Uma empresa precisa armazenar dados de transações de usuários em uma tabela Amazon DynamoDB e garantir que os dados sejam retidos por 7 anos. A empresa busca uma solução eficiente e automatizada para atender a esses requisitos de retenção. Qual é a melhor solução?

**A)** Use o AWS Backup para criar horários de backup e políticas de retenção para a tabela.
**B)** Use a recuperação point-in-time (PITR) do DynamoDB para fazer backup contínuo da tabela.
**C)** Crie um backup sob demanda da tabela usando o console do DynamoDB. Armazene o backup em um bucket Amazon S3. Defina uma configuração de ciclo de vida do S3 para o bucket.
**D)** Crie uma regra do Amazon EventBridge (Amazon CloudWatch Events) para invocar uma função AWS Lambda. Configure a função Lambda para fazer backup da tabela e armazenar o backup em um bucket Amazon S3. Defina uma configuração de ciclo de vida do S3 para o bucket.

## Pergunta 26
Uma empresa de registros médicos está hospedando um aplicativo em instâncias Amazon EC2. O aplicativo processa arquivos de dados de clientes que estão armazenados no Amazon S3. As instâncias EC2 estão em sub-redes públicas e atualmente acessam o Amazon S3 pela internet. Um novo requisito exige que o tráfego de rede para transferências de arquivos ocorra em uma rota privada, sem passar pela internet. Qual alteração na arquitetura de rede o arquiteto de soluções deve recomendar para atender a esse requisito?

**A)** Crie um endpoint VPC para o Amazon S3 e vincule o endpoint à tabela de rotas para as sub-redes públicas onde as instâncias EC2 estão localizadas.
**B)** Remova o gateway de internet do VPC. Configure uma conexão AWS Direct Connect e roteie o tráfego para o Amazon S3 através da conexão Direct Connect.
**C)** Crie um gateway NAT. Configure a tabela de rotas para as sub-redes públicas para enviar tráfego para o Amazon S3 através do gateway NAT.
**D)** Configure o grupo de segurança para as instâncias EC2 para restringir o tráfego de saída para que apenas o tráfego para a lista de prefixos S3 seja permitido.

## Pergunta 27
Uma empresa está implantando um novo aplicativo web público na AWS. O aplicativo será executado atrás de um Application Load Balancer (ALB). O aplicativo precisa ser criptografado na borda com um certificado SSL/TLS emitido por uma autoridade certificadora (CA) externa. O certificado deve ser rotacionado anualmente antes de expirar. O que um arquiteto de soluções deve fazer para atender a esses requisitos?

**A)** Use o AWS Certificate Manager (ACM) para emitir um certificado SSL/TLS. Importe o material da chave do certificado. Aplique o certificado ao ALB. Use o recurso de renovação gerenciada para girar automaticamente o certificado.
**B)** Use o AWS Certificate Manager (ACM) para emitir um certificado SSL/TLS. Aplique o certificado ao ALB. Use o recurso de renovação gerenciada para girar automaticamente o certificado.
**C)** Use o AWS Certificate Manager (ACM) para importar um certificado SSL/TLS emitido pela CA externa. Aplique o certificado ao ALB. Use o Amazon EventBridge (antigo CloudWatch Events) para enviar notificações quando o certificado estiver próximo da expiração e realize a rotação manual do certificado.
**D)** Use o AWS Certificate Manager (ACM) Private Certificate Authority para emitir um certificado SSL/TLS da CA raiz. Aplique o certificado ao ALB. Use o recurso de renovação gerenciada para girar automaticamente o certificado.

## Pergunta 28
Uma empresa de pesquisa nos Estados Unidos armazenou 3 TB de dados em um bucket Amazon S3, que está em constante crescimento. A empresa começou a compartilhar esses dados com uma empresa de marketing na Europa que também utiliza buckets S3. O arquiteto de soluções da empresa precisa garantir que os custos de transferência de dados sejam minimizados. Qual é a melhor solução para atingir esse objetivo?

**A)** Configure o acesso entre contas para a empresa de marketing, permitindo que ela acesse diretamente o bucket S3 da empresa de pesquisa.
**B)** Configure a replicação entre regiões (Cross-Region Replication - CRR) do bucket S3 da empresa para um dos buckets S3 da empresa de marketing.
**C)** Configure o recurso Requester Pays no bucket S3 da empresa para que a empresa de marketing assuma os custos de transferência de dados.
**D)** Configure o bucket S3 da empresa para usar o S3 Intelligent-Tiering e sincronize os dados com um dos buckets S3 da empresa de marketing.

## Pergunta 29
Uma empresa global está utilizando o Amazon API Gateway para projetar APIs REST para seus usuários do clube de fidelidade nas regiões us-east-1 e ap-southeast-2. O arquiteto de soluções precisa proteger essas APIs REST gerenciadas pelo API Gateway contra ataques de injeção de SQL e scripts entre sites (XSS), garantindo uma administração centralizada e eficiente para múltiplas contas. Qual solução atenderá a esses requisitos com o menor esforço administrativo?

**A)** Configure o AWS Shield em uma das regiões e associe ACLs web regionais a um estágio da API para proteção parcial.
**B)** Configure o AWS WAF em ambas as regiões e associe ACLs web regionais a um estágio da API, gerenciando as regras manualmente em cada região.
**C)** Configure o AWS Shield em ambas as regiões e associe ACLs web regionais a um estágio da API para proteção contra ataques.
**D)** Configure o AWS Firewall Manager em ambas as regiões para gerenciar centralmente as regras do AWS WAF, aplicando políticas de segurança consistentes contra ataques de injeção de SQL e XSS em múltiplas contas e regiões.

## Pergunta 30
Uma empresa precisa mover 50 TB de dados de seu data center on-premises para a AWS. O data center não possui largura de banda de rede disponível para essa transferência, e a empresa deseja iniciar o processo o mais rápido possível. Após a transferência, um aplicativo de transformação de dados, que atualmente roda on-premises, deverá ser executado na AWS. Qual é a solução mais eficaz para atender a esses requisitos com o menor esforço operacional?

**A)** Solicite um dispositivo AWS Snowcone para mover os dados. Implante o aplicativo de transformação no dispositivo.
**B)** Use o AWS DataSync para mover os dados. Crie um trabalho de transformação personalizado usando o AWS Glue.
**C)** Peça um dispositivo AWS Snowball Edge com capacidade de computação. Copie os dados para o dispositivo. Crie uma nova instância EC2 na AWS para executar a aplicação de transformação.
**D)** Solicite um dispositivo AWS Snowball Edge Storage Optimized. Copie os dados para o dispositivo. Crie um trabalho de transformação personalizado usando o AWS Glue.

## Pergunta 31
Uma empresa de mídia social permite que os usuários façam upload de imagens para seu site. O site é hospedado em instâncias Amazon EC2 e, durante o upload, as imagens são redimensionadas para um tamanho padrão antes de serem armazenadas no Amazon S3. Os usuários estão enfrentando lentidão durante o upload de imagens. A empresa deseja reduzir o acoplamento do sistema e melhorar a performance. Qual é a solução mais eficiente operacionalmente para lidar com o upload e o processamento de imagens? (Selecione duas.)

**A)** Configure o aplicativo para carregar imagens diretamente do navegador de cada usuário para o Amazon S3 através de uma URL pré-assinada.
**B)** Configure Notificações de Eventos do S3 para invocar uma função AWS Lambda quando uma imagem for carregada. Use a função para redimensionar a imagem.
**C)** Configure o servidor web para carregar as imagens originais no Amazon S3.
**D)** Crie uma regra do Amazon EventBridge (Amazon CloudWatch Events) que invoque uma função AWS Lambda em um cronograma para redimensionar as imagens carregadas.
**E)** Configure o aplicativo para carregar imagens no S3 Glacier.

## Pergunta 32
Uma empresa está desenvolvendo uma aplicação que processa grandes volumes de dados em paralelo. O aplicativo é sem estado e requer adição e remoção dinâmica de nós de processamento conforme o número de tarefas aumenta ou diminui. As tarefas precisam ser armazenadas de maneira durável e o aplicativo deve ser fracamente acoplado para facilitar a escalabilidade. Como o arquiteto de soluções deve projetar a arquitetura para atender a esses requisitos?

**A)** Crie um tópico Amazon SNS para enviar as tarefas. Utilize uma Amazon Machine Image (AMI) com o aplicativo processador. Crie uma configuração de lançamento e um grupo de Auto Scaling para adicionar ou remover nós com base no uso da CPU.
**B)** Crie um tópico Amazon SNS para enviar as tarefas a serem processadas. Crie uma Amazon Machine Image (AMI) que contém o aplicativo processador. Utilize um template de lançamento com essa AMI e configure um grupo de Auto Scaling para adicionar ou remover nós com base no número de mensagens publicadas no tópico SNS.
**C)** Crie uma fila Amazon SQS para armazenar as tarefas a serem processadas. Crie uma Amazon Machine Image (AMI) com o aplicativo processador. Configure um grupo de Auto Scaling para adicionar ou remover nós com base no uso da rede.
**D)** Crie uma fila Amazon SQS para armazenar as tarefas que precisam ser processadas. Crie uma Amazon Machine Image (AMI) com o aplicativo processador. Utilize um template de lançamento com essa AMI e configure um grupo de Auto Scaling para adicionar ou remover nós com base no número de mensagens na fila SQS.

## Pergunta 33
Uma empresa está executando um aplicativo web crítico para os negócios em instâncias Amazon EC2 atrás de um Application Load Balancer. As instâncias EC2 estão configuradas em um grupo de Auto Scaling. O aplicativo utiliza um banco de dados Amazon Aurora PostgreSQL implantado em uma única zona de disponibilidade (AZ). A empresa deseja aumentar a disponibilidade do aplicativo, garantindo tempo de inatividade mínimo e pouca ou nenhuma perda de dados. Qual solução atenderá melhor a esses requisitos com o menor esforço operacional?

**A)** Configure o grupo de Auto Scaling para usar múltiplas regiões da AWS. Armazene os dados do aplicativo no Amazon S3. Use as Notificações de Eventos do S3 para disparar uma função AWS Lambda que atualize o banco de dados.
**B)** Configure o grupo de Auto Scaling para usar múltiplas zonas de disponibilidade. Configure o banco de dados como Multi-AZ no Amazon Aurora PostgreSQL. Utilize uma instância Amazon RDS Proxy para o banco de dados.
**C)** Configure o grupo de Auto Scaling para usar uma única zona de disponibilidade. Gere snapshots horários do banco de dados. Recupere o banco de dados dos snapshots em caso de falha.
**D)** Coloque as instâncias EC2 em diferentes regiões AWS. Use verificações de integridade do Amazon Route 53 para redirecionar o tráfego. Use a replicação cruzada de região do Aurora PostgreSQL.

## Pergunta 34
Uma empresa possui um aplicativo de produção onde os usuários fazem upload de documentos por meio de uma interface web ou aplicativo móvel. Devido a novos requisitos regulatórios, os documentos carregados não podem ser modificados ou excluídos após serem armazenados. Qual é a solução mais adequada para atender a essa exigência de conformidade?

**A)** Armazene os documentos carregados em um bucket Amazon S3. Configure uma política de ciclo de vida do S3 para arquivar os documentos periodicamente.
**B)** Armazene os documentos carregados em um volume Amazon Elastic File System (Amazon EFS). Acesse os dados montando o volume no modo somente leitura.
**C)** Armazene os documentos carregados em um bucket Amazon S3 com o versionamento do S3 habilitado. Configure uma ACL para restringir todo acesso a apenas leitura.
**D)** Armazene os documentos carregados em um bucket Amazon S3 com Versionamento S3 e Bloqueio de Objetos S3 (S3 Object Lock) ativados.

## Pergunta 35
Um hospital implantou uma API RESTful usando Amazon API Gateway e AWS Lambda para fazer upload de relatórios em formato PDF e JPEG. Agora, o hospital precisa identificar informações de saúde protegidas (PHI) nesses relatórios de maneira automatizada, com o menor esforço operacional possível. Qual solução atenderá a esses requisitos?

**A)** Use o Amazon Textract para extrair o texto dos relatórios. Use o Amazon SageMaker para identificar as PHI a partir do texto extraído.
**B)** Use o Amazon Textract para extrair o texto dos relatórios. Use o Amazon Comprehend Medical para identificar as PHI a partir do texto extraído.
**C)** Use bibliotecas Python existentes para extrair o texto dos relatórios e identificar as PHI a partir do texto extraído.
**D)** Use o Amazon Rekognition para extrair o texto dos relatórios. Use o Amazon Comprehend Medical para identificar as PHI a partir do texto extraído.

## Pergunta 36
Uma empresa está lançando seu produto na Europa e deseja otimizar o tempo de carregamento de seu site dinâmico para novos usuários europeus. O backend do site continuará hospedado em servidores locais nos Estados Unidos. Com o lançamento do produto em poucos dias, uma solução imediata é necessária para garantir uma experiência de usuário otimizada. O que um arquiteto de soluções deve recomendar?

**A)** Mova o site para o Amazon S3. Use a replicação entre regiões (Cross-Region Replication) entre regiões.
**B)** Lance uma instância Amazon EC2 em us-east-1 e migre o site para ela.
**C)** Use uma política de roteamento de geoproximidade do Amazon Route 53 apontando para servidores on-premises.
**D)** Use o Amazon CloudFront com uma origem personalizada apontando para os servidores on-premises.

## Pergunta 37
Uma empresa está utilizando um banco de dados SQL para armazenar dados públicos sobre filmes. O banco de dados está hospedado em uma instância Amazon RDS Single-AZ. Um script executa consultas em intervalos aleatórios diariamente para contar o número de novos filmes adicionados, gerando um relatório durante o horário comercial. A equipe de desenvolvimento percebe que o desempenho do banco de dados se degrada significativamente enquanto o script está em execução. Como um arquiteto de soluções, qual abordagem você recomendaria para resolver esse problema com o menor esforço operacional possível?

**A)** Instrua a equipe de desenvolvimento a exportar manualmente os dados do banco de dados ao final de cada dia.
**B)** Crie uma réplica de leitura do banco de dados e configure o script para consultar exclusivamente essa réplica.
**C)** Modifique a instância do banco de dados para uma implantação Multi-AZ para melhorar a disponibilidade e o desempenho.
**D)** Utilize o Amazon ElastiCache para armazenar em cache as consultas frequentes executadas pelo script contra o banco de dados.

## Pergunta 38
Uma empresa está executando vários servidores web que precisam acessar frequentemente uma instância Amazon RDS MySQL Multi-AZ. A equipe de segurança exige que as credenciais do banco de dados sejam rotacionadas com frequência para atender aos padrões de conformidade. Qual é a solução mais segura e eficiente para gerenciar essas credenciais de forma automatizada?

**A)** Armazene as credenciais do usuário do banco de dados em arquivos criptografados com o AWS Key Management Service (AWS KMS) no sistema de arquivos do servidor web. O servidor web deve ser capaz de descriptografar os arquivos e acessar o banco de dados.
**B)** Armazene as credenciais do usuário do banco de dados em um bucket Amazon S3 seguro. Conceda as permissões IAM necessárias para permitir que os servidores web recuperem as credenciais e acessem o banco de dados.
**C)** Armazene as credenciais do usuário do banco de dados no AWS Systems Manager OpsCenter. Conceda as permissões necessárias do IAM para permitir que os servidores web acessem o OpsCenter.
**D)** Armazene as credenciais do usuário do banco de dados no AWS Secrets Manager. Conceda as permissões necessárias do IAM para permitir que os servidores web acessem o AWS Secrets Manager.

## Pergunta 39
Uma empresa deseja otimizar os custos de sua arquitetura web de três camadas. Atualmente, os servidores web, de aplicativos e de banco de dados estão executando em instâncias Amazon EC2 para os ambientes de desenvolvimento, teste e produção. Durante o horário de pico, a utilização média da CPU das instâncias EC2 é de 30%, enquanto fora de pico é de apenas 10%. As instâncias de produção são executadas 24 horas por dia, enquanto as instâncias de desenvolvimento e teste são usadas por cerca de 8 horas por dia. A empresa deseja automatizar o desligamento das instâncias de desenvolvimento e teste quando não estiverem em uso. Qual é a melhor estratégia de compra de instâncias EC2 para reduzir os custos?

**A)** Use instâncias On-Demand para as instâncias EC2 de produção. Use instâncias Spot para as instâncias EC2 de desenvolvimento e teste, com automação para desligamento quando não estiverem em uso.
**B)** Use instâncias Spot para as instâncias EC2 de produção. Use instâncias reservadas para as instâncias EC2 de desenvolvimento e teste.
**C)** Use instâncias Spot para as instâncias EC2 de produção. Use instâncias reservadas para as instâncias EC2 de desenvolvimento e teste.
**D)** Use instâncias reservadas para as instâncias EC2 de produção. Use instâncias On-Demand para as instâncias EC2 de desenvolvimento e teste.

## Pergunta 40
Uma empresa está desenvolvendo um aplicativo onde os usuários podem fazer upload de pequenos arquivos para o Amazon S3. Após o upload, os arquivos devem passar por um processamento simples e rápido, e os dados transformados devem ser salvos em formato JSON para análise. A demanda pelo aplicativo é variável, com picos em alguns dias e poucas ou nenhuma submissão em outros dias. Qual é a solução mais eficiente em termos operacionais para processar esses arquivos assim que forem enviados?

**A)** Configure o Amazon S3 para enviar uma notificação de evento para uma fila Amazon Simple Queue Service (Amazon SQS). Use uma função AWS Lambda para ler da fila e processar os dados. Armazene o arquivo JSON resultante no Amazon DynamoDB.
**B)** Configure o Amazon EventBridge para enviar um evento para o Amazon Kinesis Data Streams quando um novo arquivo for carregado. Use uma função AWS Lambda para consumir o evento do stream e processar os dados. Armazene o arquivo JSON resultante em um cluster Amazon Aurora.
**C)** Configure o Amazon EMR para ler arquivos de texto do Amazon S3. Execute scripts de processamento para transformar os dados. Armazene o arquivo JSON resultante em um cluster de banco de dados Amazon Aurora.
**D)** Configure o Amazon S3 para enviar uma notificação de evento para uma fila Amazon Simple Queue Service (Amazon SQS). Use instâncias Amazon EC2 para ler da fila e processar os dados. Armazene o arquivo JSON resultante no Amazon DynamoDB.

## Pergunta 41
Uma empresa de compartilhamento de bicicletas deseja desenvolver uma arquitetura em várias camadas para rastrear em tempo real a localização das bicicletas durante horários de pico. A empresa também quer que esses dados sejam acessíveis através de uma API REST e usados para análises em sua plataforma existente. Qual solução melhor atende a esses requisitos para armazenar e processar os dados de localização?

**A)** Use o Amazon QuickSight com o Amazon Redshift.
**B)** Use o Amazon Athena com o Amazon S3.
**C)** Use o Amazon API Gateway com o AWS Lambda.
**D)** Use o Amazon API Gateway com o Amazon Kinesis Data Analytics.

## Pergunta 42
Uma empresa armazena seus logs de aplicativos em um grupo de logs do Amazon CloudWatch Logs. A empresa agora tem uma política que exige que todos os logs de aplicativos sejam armazenados no Amazon OpenSearch Service (antigo Amazon Elasticsearch Service) em tempo quase real. Qual é a solução mais eficiente, com o menor esforço operacional, para atender a esse requisito?

**A)** Instale e configure o Amazon Kinesis Agent em cada servidor de aplicação para entregar os logs para o Amazon Kinesis Data Streams. Configure o Kinesis Data Streams para entregar os logs ao Amazon OpenSearch Service (antigo Amazon Elasticsearch Service).
**B)** Crie uma função AWS Lambda. Use o grupo de logs para invocar a função que gravará os logs no Amazon OpenSearch Service (antigo Amazon Elasticsearch Service).
**C)** Configure uma assinatura de logs do CloudWatch para transmitir os logs diretamente para o Amazon OpenSearch Service (antigo Amazon Elasticsearch Service).
**D)** Crie um stream de entrega do Amazon Kinesis Data Firehose. Configure o grupo de logs como a fonte dos streams de entrega. Configure o Amazon OpenSearch Service (antigo Amazon Elasticsearch Service) como o destino dos streams de entrega.

## Pergunta 43
Uma empresa está migrando seu aplicativo on-premises, alimentado por um banco de dados MySQL, para a AWS para melhorar a elasticidade e a disponibilidade. O banco de dados experimenta alta atividade de leitura durante a operação normal. A cada 4 horas, a empresa exporta o banco de dados de produção para preencher o ambiente de staging, o que causa alta latência no aplicativo e impede que a equipe de desenvolvimento use o ambiente de staging até que o processo seja concluído. Qual solução o arquiteto de soluções deve recomendar para eliminar a latência no aplicativo e permitir que o ambiente de staging seja utilizado sem interrupções?

**A)** Use o Amazon Aurora MySQL com réplicas Aurora Multi-AZ para produção. Utilize a clonagem de banco de dados para criar o banco de dados de staging sob demanda.
**B)** Use o Amazon RDS para MySQL com uma implantação Multi-AZ e réplicas de leitura para produção. Use a instância de standby para o banco de dados de staging.
**C)** Use o Amazon RDS para MySQL com uma implantação Multi-AZ e réplicas de leitura para produção. Popule o banco de dados de staging implementando um processo de backup e restauração que usa a utilidade mysqldump.
**D)** Use o Amazon Aurora MySQL com réplicas Aurora Multi-AZ para produção. Popule o banco de dados de staging implementando um processo de backup e restauração que usa a utilidade mysqldump.

## Pergunta 44
Uma empresa está desenvolvendo um aplicativo web de dois níveis. A camada web será hospedada no Amazon EC2 em sub-redes públicas, enquanto a camada de banco de dados será hospedada em instâncias do Microsoft SQL Server no Amazon EC2 em sub-redes privadas. A segurança é uma alta prioridade para a empresa. Como o arquiteto de soluções deve configurar os grupos de segurança para essa aplicação? (Selecione três.)

**A)** Configure o grupo de segurança para o tier de banco de dados para negar todo o tráfego de entrada exceto aquele explicitamente permitido pela camada web.
**B)** Configure o grupo de segurança para o tier web para permitir tráfego de saída na porta 443 para 0.0.0.0/0.
**C)** Configure o grupo de segurança para o tier de banco de dados para permitir tráfego de saída nas portas 443 e 1433 para o grupo de segurança do tier web.
**D)** Configure o grupo de segurança para o tier de banco de dados para permitir tráfego de entrada na porta 1433 do grupo de segurança para o tier web.
**E)** Configure o grupo de segurança para o tier web para permitir tráfego de entrada na porta 443 de 0.0.0.0/0.
**F)** Configure o grupo de segurança para o tier de banco de dados para permitir tráfego de entrada na porta 443 do grupo de segurança do tier web.

## Pergunta 45
Uma empresa possui mais de 5 TB de arquivos armazenados em servidores Windows on-premises, acessados diariamente por usuários e aplicativos. A empresa está migrando suas operações para a AWS e precisa de uma solução de armazenamento que permita acesso simultâneo aos arquivos tanto na nuvem quanto on-premises, com baixa latência. A solução deve exigir o mínimo esforço operacional e manter os padrões de acesso aos arquivos existentes, utilizando uma conexão VPN site-to-site entre a empresa e a AWS. Qual solução o arquiteto de soluções deve implementar?

**A)** Implemente e configure um Amazon S3 File Gateway on-premises. Mova os dados dos arquivos on-premises para o Amazon S3. Reconfigure as cargas de trabalho para usar diretamente o Amazon S3 ou o S3 File Gateway, dependendo da localização de cada carga de trabalho.
**B)** Implemente e configure o Amazon FSx for Windows File Server na AWS. Mova os dados dos arquivos on-premises para o FSx for Windows File Server. Reconfigure as cargas de trabalho para usar o FSx for Windows File Server na AWS.
**C)** Implemente e configure um Amazon S3 File Gateway on-premises. Mova os dados dos arquivos on-premises para o S3 File Gateway. Reconfigure as cargas de trabalho on-premises e na nuvem para usar o S3 File Gateway.
**D)** Implante e configure o Amazon FSx for Windows File Server na AWS. Implante e configure um Amazon FSx File Gateway on-premises. Mova os dados dos arquivos on-premises para o FSx File Gateway. Configure as cargas de trabalho na nuvem para usar o FSx for Windows File Server na AWS. Configure as cargas de trabalho on-premises para usar o FSx File Gateway.

## Pergunta 46
Uma empresa está configurando uma VPC com sub-redes públicas e privadas distribuídas em três Zonas de Disponibilidade (AZs) para garantir alta disponibilidade. As sub-redes públicas precisam de acesso à internet para os serviços front-end, enquanto as sub-redes privadas requerem acesso à internet apenas para download de atualizações de software para instâncias EC2. O arquiteto de soluções deve garantir o acesso à internet para as sub-redes privadas de forma escalável e eficiente. Qual solução deve ser implementada?

**A)** Crie um segundo internet gateway em uma das sub-redes privadas. Atualize a tabela de rotas para as sub-redes privadas que encaminham o tráfego não-VPC para o internet gateway privado.
**B)** Crie três gateways NAT, um para cada sub-rede pública em cada AZ. Crie uma tabela de rotas privada para cada AZ que encaminhe o tráfego não-VPC para o gateway NAT em sua respectiva AZ.
**C)** Crie três instâncias NAT, uma para cada sub-rede privada em cada AZ. Crie uma tabela de rotas privada para cada AZ que encaminhe o tráfego não-VPC para a instância NAT em sua respectiva AZ.
**D)** Crie um gateway de internet somente de saída em uma das sub-redes públicas. Atualize a tabela de rotas para as sub-redes privadas que encaminham o tráfego não-VPC para o gateway de internet somente de saída.

## Pergunta 47
Uma startup de análise de dados precisa de uma solução para armazenar e processar grandes volumes de dados IoT que chegam de dispositivos em tempo real. Esses dados devem ser armazenados de maneira durável e o sistema deve ser capaz de escalar automaticamente para lidar com variações de tráfego. A startup também quer processar os dados em tempo real para gerar insights. Qual é a melhor arquitetura para atender a esses requisitos?

**A)** Usar Amazon Redshift para armazenar os dados IoT e AWS Lambda para processar os dados em tempo real.
**B)** Usar Amazon Kinesis Data Streams para capturar e processar os dados em tempo real, e armazenar os dados no Amazon S3 para armazenamento durável e escalável.
**C)** Usar Amazon DynamoDB para armazenar e processar os dados IoT em tempo real.
**D)** Usar Amazon RDS para armazenar os dados e Amazon SQS para processar as mensagens em tempo real.

## Pergunta 48
Uma empresa migrou recentemente um sistema de processamento de mensagens para a AWS. O sistema usa uma fila ActiveMQ rodando em uma instância Amazon EC2 e mensagens são processadas por um aplicativo consumidor que também roda no Amazon EC2. Os resultados do processamento são gravados em um banco de dados MySQL rodando em outra instância EC2. Agora, a empresa quer melhorar a alta disponibilidade do sistema, com foco em reduzir a complexidade operacional. Qual arquitetura oferece a MAIOR disponibilidade?

**A)** Use o Amazon MQ com brokers ativos/standby configurados em duas zonas de disponibilidade. Adicione um grupo de Auto Scaling para as instâncias consumidoras EC2 em duas zonas de disponibilidade. Use o Amazon RDS para MySQL com Multi-AZ habilitado.
**B)** Use o Amazon MQ com brokers ativos/standby configurados em duas zonas de disponibilidade. Adicione uma instância de consumidor EC2 adicional em outra zona de disponibilidade. Use o Amazon RDS para MySQL com Multi-AZ habilitado.
**C)** Use o Amazon MQ com brokers ativos/standby configurados em duas zonas de disponibilidade. Adicione uma instância de consumidor EC2 adicional em outra zona de disponibilidade. Replicar o banco de dados MySQL para outra zona de disponibilidade.
**D)** Adicione um segundo servidor ActiveMQ em outra zona de disponibilidade. Adicione uma instância de consumidor EC2 adicional em outra zona de disponibilidade. Replicar o banco de dados MySQL para outra zona de disponibilidade.

## Pergunta 49
Uma empresa está executando um aplicativo HTTP por trás de um Network Load Balancer (NLB). O NLB está associado a um grupo de Auto Scaling do Amazon EC2, onde várias instâncias EC2 estão executando o serviço web. A empresa notou que o NLB não está detectando erros HTTP no aplicativo, exigindo uma reinicialização manual das instâncias EC2 afetadas. Para melhorar a disponibilidade do aplicativo e evitar a necessidade de intervenção manual, o que um arquiteto de soluções deve fazer?

**A)** Criar um alarme do Amazon CloudWatch que monitore a métrica UnhealthyHostCount do NLB e configurar uma ação do Auto Scaling para substituir instâncias com falhas quando o alarme disparar.
**B)** Adicionar um cron job nas instâncias EC2 para verificar periodicamente os logs do aplicativo e reiniciar automaticamente o serviço em caso de detecção de erros HTTP.
**C)** Habilitar verificações de integridade HTTP no Network Load Balancer (NLB), fornecendo a URL do endpoint do aplicativo para monitoramento.
**D)** Substituir o Network Load Balancer (NLB) por um Application Load Balancer (ALB). Habilitar verificações de integridade HTTP fornecendo a URL do endpoint do aplicativo e configurar uma ação do Auto Scaling para substituir instâncias com falhas automaticamente.

## Pergunta 50
Uma empresa precisa configurar uma arquitetura de ingestão de dados em tempo real para seu aplicativo. A solução deve incluir uma API, um processo de transformação dos dados à medida que são transmitidos, e um armazenamento escalável para esses dados. Qual solução atenderá a esses requisitos com o menor esforço operacional?

**A)** Implante uma instância Amazon EC2 para hospedar uma API que envia dados para um fluxo de dados Amazon Kinesis. Crie um fluxo de entrega Amazon Kinesis Data Firehose que use o fluxo de dados Kinesis como uma fonte de dados. Use funções AWS Lambda para transformar os dados. Use o fluxo de entrega Kinesis Data Firehose para enviar os dados para o Amazon S3.
**B)** Configure uma API do Amazon API Gateway para enviar dados para o AWS Glue. Use funções AWS Lambda para transformar os dados. Use o AWS Glue para enviar os dados para o Amazon S3.
**C)** Configure uma API do Amazon API Gateway para enviar dados para um stream de dados do Amazon Kinesis. Crie um stream de entrega do Amazon Kinesis Data Firehose que usa o stream de dados do Kinesis como uma fonte de dados. Use funções AWS Lambda para transformar os dados. Use o stream de entrega do Kinesis Data Firehose para enviar os dados para o Amazon S3.
**D)** Implante uma instância Amazon EC2 para hospedar uma API que envia dados para o AWS Glue. Pare a verificação de origem/destino na instância EC2. Use o AWS Glue para transformar os dados e enviá-los para o Amazon S3.

## Pergunta 51
Uma empresa está migrando sua infraestrutura de arquivos para a AWS. Ela utiliza o Microsoft SharePoint rodando on-premises, que requer armazenamento de arquivos compartilhados compatível com o Microsoft Windows. A empresa também precisa garantir que a solução de armazenamento na AWS seja altamente disponível e integrada ao Active Directory para controle de acesso. Qual é a solução mais adequada para atender a esses requisitos?

**A)** Crie um sistema de arquivos Amazon FSx for Windows File Server na AWS e defina o domínio Active Directory para autenticação.
**B)** Configure o armazenamento Amazon EFS e defina o domínio Active Directory para autenticação.
**C)** Crie um compartilhamento de arquivos SMB em um gateway de arquivos AWS Storage Gateway em duas zonas de disponibilidade.
**D)** Crie um bucket Amazon S3 e configure o Microsoft Windows Server para montá-lo como um volume.

## Pergunta 52
Uma empresa possui um site de vendas de automóveis que armazena seus anúncios em um banco de dados no Amazon RDS. Quando um automóvel é vendido, o anúncio deve ser removido do site e os dados do veículo precisam ser enviados para vários sistemas de destino. O arquiteto de soluções precisa garantir que os dados sejam processados de forma eficiente e enviados corretamente para os sistemas de destino. Qual solução atende melhor a esses requisitos? (Selecione duas.)

**A)** Configure uma função AWS Lambda para ser acionada periodicamente por um Amazon EventBridge Scheduler que consulta o banco de dados Amazon RDS para detectar vendas e envia os dados para um tópico Amazon Simple Notification Service (SNS) para distribuição aos sistemas de destino.
**B)** Use o Amazon EventBridge para monitorar logs do Amazon RDS e acione uma função AWS Lambda que envia as informações para uma fila Amazon SQS FIFO para os sistemas de destino consumirem.
**C)** Implemente triggers no banco de dados Amazon RDS que escrevem diretamente em uma fila Amazon SQS padrão, que é consumida por funções AWS Lambda para atualizar os sistemas de destino.
**D)** Use o AWS Database Migration Service (DMS) com captura de alterações (CDC) para capturar as atualizações do banco de dados Amazon RDS e enviar os dados para um tópico Amazon SNS, que distribui as mensagens para múltiplas filas Amazon SQS consumidas pelos sistemas de destino.
**E)** Configure triggers no banco de dados Amazon RDS para registrar alterações em uma tabela auxiliar e use o AWS Database Migration Service (DMS) com captura de alterações (CDC) para enviar esses dados para um Amazon Kinesis Data Stream. Em seguida, crie uma função AWS Lambda acionada pelo Kinesis para processar os dados e enviá-los para uma fila Amazon Simple Queue Service (Amazon SQS) padrão para os sistemas de destino consumirem.

## Pergunta 53
Uma empresa está armazenando informações sensíveis de usuários em um bucket Amazon S3. A empresa deseja garantir que a camada de aplicação, rodando em instâncias Amazon EC2 dentro de uma VPC, tenha acesso seguro ao bucket S3, evitando exposição pública. Qual combinação de etapas um arquiteto de soluções deve seguir para realizar isso? (Selecione duas.)

**A)** Crie uma política de bucket que limite o acesso apenas à camada de aplicação executando na VPC.
**B)** Crie um usuário IAM com uma política de acesso ao S3 e copie as credenciais IAM para a instância EC2.
**C)** Configure um endpoint de gateway VPC para o Amazon S3 dentro da VPC.
**D)** Crie uma instância NAT e configure as instâncias EC2 para usarem a instância NAT para acessar o bucket S3.
**E)** Crie uma política de bucket para tornar os objetos no bucket S3 públicos.

## Pergunta 54
Uma empresa está lançando uma aplicação web que permite aos usuários fazerem upload de documentos sensíveis, como contratos e relatórios financeiros. A empresa precisa garantir que, após o upload, esses documentos não possam ser modificados ou excluídos por um período de 7 anos, em conformidade com as normas regulatórias. Qual é a solução mais apropriada para atender a esse requisito?

**A)** Utilizar o Amazon Elastic File System (EFS) e definir permissões de acesso somente leitura para os arquivos armazenados.
**B)** Configurar uma política de ciclo de vida do Amazon S3 para mover os documentos para o Amazon Glacier após 30 dias, garantindo a retenção por 7 anos.
**C)** Armazenar os documentos em um bucket Amazon S3 com Bloqueio de Objetos S3 (S3 Object Lock) ativado e configurar políticas de retenção legais para 7 anos.
**D)** Armazenar os documentos em um bucket Amazon S3 com Versionamento ativado e definir uma política de exclusão para apagar objetos somente após 7 anos.

## Pergunta 55
Uma empresa executa um aplicativo de compras que utiliza o Amazon DynamoDB para armazenar informações de clientes. O arquiteto de soluções precisa garantir uma recuperação eficiente dos dados em caso de corrupção, atendendo a um RPO (Objetivo de Ponto de Recuperação) de 15 minutos e um RTO (Objetivo de Tempo de Recuperação) de 1 hora. Qual é a melhor solução para atender a esses requisitos?

**A)** Configure tabelas globais do DynamoDB para replicação entre regiões e, em caso de corrupção, aponte o aplicativo para uma região AWS diferente para continuidade.
**B)** Agende snapshots do Amazon Elastic Block Store (Amazon EBS) a cada 15 minutos para a tabela DynamoDB e, em caso de corrupção, restaure a tabela a partir desses snapshots.
**C)** Exporte os dados do DynamoDB para o Amazon S3 Glacier diariamente e, em caso de necessidade, importe os dados do S3 Glacier para restaurar a tabela.
**D)** Configure a recuperação point-in-time (PITR) do DynamoDB para a tabela. Em caso de corrupção, restaure a tabela para o ponto no tempo desejado dentro dos últimos 35 dias, garantindo o atendimento ao RPO e RTO estabelecidos.

## Pergunta 56
Uma empresa está planejando estender sua infraestrutura local para a AWS e precisa de uma conexão de rede altamente disponível e com baixa latência para uma região específica da AWS. A conexão principal deve ter alta performance, mas a empresa está disposta a aceitar uma conexão de backup com latência maior em caso de falha. A solução deve ser custo-eficiente. Qual é a melhor estratégia para atender a esses requisitos?

**A)** Configure uma conexão VPN site-to-site para a região AWS, utilizando túneis redundantes para garantir alta disponibilidade em caso de falha da conexão VPN principal.
**B)** Provisione uma conexão AWS Direct Connect para a região e utilize o recurso de failover do AWS CLI para criar automaticamente uma conexão de backup Direct Connect em caso de falha da conexão primária.
**C)** Provisione uma conexão AWS Direct Connect dedicada para a região desejada e, adicionalmente, configure uma segunda conexão AWS Direct Connect para a mesma região como backup, garantindo alta disponibilidade em caso de falha da conexão principal.
**D)** Provisione uma conexão AWS Direct Connect para a região desejada como conexão principal e configure uma conexão VPN site-to-site como backup para ser usada caso a conexão Direct Connect falhe, equilibrando alta performance e custo-eficiência.

## Pergunta 57
Uma empresa está redesenhando seu site corporativo que é atualizado apenas quatro vezes por ano e não contém conteúdo dinâmico. O atual sistema de gerenciamento de conteúdo (CMS) tem gerado altos custos de manutenção. A empresa quer uma solução que forneça alta escalabilidade e segurança aprimorada, com o menor esforço operacional possível. Qual solução atende a esses requisitos? (Selecione duas.)

**A)** Crie o novo site e implemente-o em um bucket Amazon S3 com hospedagem de site estático habilitada.
**B)** Crie e implante uma função AWS Lambda para gerenciar e servir o conteúdo do site.
**C)** Configure o Amazon CloudFront na frente do site para usar a funcionalidade HTTPS.
**D)** Implante um ACL web AWS WAF na frente do site para fornecer funcionalidade HTTPS.
**E)** Crie e implemente o site usando um grupo de Auto Scaling de instâncias Amazon EC2 atrás de um Application Load Balancer.

## Pergunta 58
Uma empresa está executando um site em servidores web Windows que rodam em instâncias Amazon EC2. O arquiteto de soluções precisa projetar uma infraestrutura altamente disponível para o site, garantindo proteção contra ataques DDoS em grande escala que se originam de milhares de endereços IP. O tempo de inatividade não é aceitável. Quais ações devem ser tomadas para proteger o site contra tais ataques? (Selecione duas.)

**A)** Use instâncias EC2 Spot em um grupo de Auto Scaling com política de escalonamento baseada em 80% de utilização da CPU para lidar com picos de tráfego.
**B)** Configure o Amazon GuardDuty para bloquear automaticamente os endereços IP dos atacantes identificados.
**C)** Use o AWS Shield Advanced para proteger o site contra ataques DDoS em larga escala, aproveitando mitigação automatizada e suporte especializado.
**D)** Implemente uma função AWS Lambda para adicionar automaticamente endereços IP de atacantes às ACLs de rede da VPC para bloquear o tráfego malicioso.
**E)** Configure o site para usar o Amazon CloudFront para distribuir conteúdo estático e dinâmico, reduzindo a carga direta nas instâncias EC2 e aproveitando a proteção integrada contra DDoS.

## Pergunta 59
Uma empresa desenvolveu um aplicativo de análise de imagens onde os usuários podem fazer upload de fotos e adicionar molduras personalizadas. As fotos e os metadados relacionados às molduras são armazenados no Amazon DynamoDB e processados por uma instância Amazon EC2. Com o aumento na popularidade do aplicativo, a empresa espera variações no número de usuários simultâneos, o que pode impactar o desempenho da aplicação. O arquiteto de soluções precisa garantir que o aplicativo seja capaz de escalar automaticamente para atender à demanda crescente de usuários. Qual solução atenderá melhor a esses requisitos?

**A)** Aumente o número de instâncias EC2 para três. Use volumes Provisioned IOPS SSD (io2) do Amazon Elastic Block Store (Amazon EBS) para armazenar as fotos e metadados.
**B)** Use o AWS Lambda para processar as fotos. Armazene as fotos no Amazon S3. Mantenha o DynamoDB para armazenar os metadados.
**C)** Use o Amazon Kinesis Data Firehose para processar as fotos e armazenar as fotos e os metadados.
**D)** Use o AWS Lambda para processar as fotos. Armazene as fotos e os metadados no DynamoDB.

## Pergunta 60
Uma empresa está hospedando um aplicativo conteinerizado em uma frota de servidores on-premises, mas o número de solicitações de entrada está crescendo rapidamente e os servidores locais não conseguem lidar com o aumento de demanda. A empresa deseja migrar o aplicativo para a AWS, mantendo o mínimo de alterações no código e o menor esforço de desenvolvimento possível. Qual solução atenderá a esses requisitos com o MENOR esforço operacional?

**A)** Use o AWS Lambda com um novo código que utiliza uma das linguagens suportadas. Crie múltiplas funções Lambda para suportar a carga. Use o Amazon API Gateway como ponto de entrada para as funções Lambda.
**B)** Use duas instâncias Amazon EC2 para hospedar o aplicativo conteinerizado. Use um Application Load Balancer para distribuir as solicitações de entrada.
**C)** Use uma solução de computação de alto desempenho (HPC) como o AWS ParallelCluster para estabelecer um cluster HPC que possa processar as solicitações recebidas na escala apropriada.
**D)** Use o AWS Fargate no Amazon Elastic Container Service (Amazon ECS) para executar o aplicativo conteinerizado com Auto Scaling de Serviço. Use um Application Load Balancer para distribuir as solicitações de entrada.

## Pergunta 61
Uma empresa lançou recentemente instâncias de aplicativo baseadas em Linux no Amazon EC2 em uma sub-rede privada e configurou um bastion host baseado em Linux em uma instância Amazon EC2 em uma sub-rede pública de uma VPC. Um arquiteto de soluções precisa garantir que a equipe de operações da empresa possa se conectar da rede local, através da conexão de internet, ao bastion host e, em seguida, acessar as instâncias de aplicativo. Como o arquiteto de soluções deve configurar os grupos de segurança dessas instâncias para permitir o acesso seguro? (Selecione duas.)

**A)** Substitua o grupo de segurança atual das instâncias da aplicação por um que permita acesso SSH de entrada apenas do endereço IP público do bastion host.
**B)** Substitua o grupo de segurança atual do bastion host por um que permita acesso de entrada do intervalo de IP externo da empresa.
**C)** Substitua o grupo de segurança atual do bastion host por um que permita apenas acesso de entrada das instâncias do aplicativo.
**D)** Substitua o grupo de segurança atual do bastion host por um que permita apenas acesso de entrada do intervalo de IP público autorizado da empresa.
**E)** Substitua o grupo de segurança atual das instâncias da aplicação por um que permita acesso SSH de entrada apenas do endereço IP privado do bastion host.
**F)** Adicione uma regra de entrada no bastion host para permitir apenas tráfego SSH (porta 22) do IP público da empresa e uma regra de saída nas instâncias da aplicação permitindo tráfego apenas para o bastion host.

## Pergunta 62
Uma empresa está redesenhando seu site em instâncias Amazon EC2 distribuídas por várias Zonas de Disponibilidade. O aplicativo acessará um repositório com 900 TB de documentos de texto e experimentará períodos de alta demanda. A empresa precisa garantir que o armazenamento escale automaticamente para lidar com esses picos de demanda e, ao mesmo tempo, otimizar os custos. Qual é a solução de armazenamento mais econômica e adequada para esse cenário?

**A)** Amazon Simple Storage Service (Amazon S3)
**B)** Amazon Elastic File System (Amazon EFS)
**C)** Amazon OpenSearch Service (Amazon Elasticsearch Service)
**D)** Amazon Elastic Block Store (Amazon EBS)

## Pergunta 63
Uma empresa está implementando uma solução de armazenamento compartilhado para um aplicativo de jogos hospedado em um data center on-premises. A empresa precisa que os clientes Lustre acessem os dados e deseja uma solução totalmente gerenciada. Qual solução atende melhor a esses requisitos?

**A)** Crie um sistema de arquivos Amazon FSx for Lustre. Anexe o sistema de arquivos ao servidor de origem no data center on-premises. Conecte o servidor de aplicação ao sistema de arquivos para acesso compartilhado e de alta performance.
**B)** Crie um sistema de arquivos Amazon Elastic File System (Amazon EFS) e configure-o para suportar Lustre. Anexe o sistema de arquivos ao servidor de origem. Conecte o servidor de aplicativos ao sistema de arquivos.
**C)** Crie uma instância Windows Amazon EC2. Instale e configure uma função de compartilhamento de arquivos Windows na instância. Conecte o servidor de aplicativos ao compartilhamento de arquivos.
**D)** Implemente um gateway de arquivos AWS Storage Gateway. Crie um compartilhamento de arquivos que utilize o protocolo necessário para o cliente. Conecte o servidor de aplicativos ao compartilhamento de arquivos.

## Pergunta 64
Uma empresa hospeda seus aplicativos web na AWS Cloud e utiliza Elastic Load Balancers com certificados gerenciados pelo AWS Certificate Manager (ACM). A equipe de segurança precisa ser notificada 30 dias antes da expiração de qualquer certificado. Qual solução o arquiteto de soluções deve implementar para atender a essa exigência?

**A)** Crie uma regra do AWS Config que verifica certificados que expirarão dentro de 30 dias. Configure o Amazon EventBridge para invocar um alerta personalizado por meio do Amazon SNS quando o AWS Config relatar um recurso não conforme.
**B)** Crie uma regra do Amazon EventBridge para detectar qualquer certificado que expire dentro de 30 dias. Configure a regra para invocar uma função AWS Lambda, que enviará um alerta personalizado por meio do Amazon SNS.
**C)** Use o AWS Trusted Advisor para verificar certificados que expirarão dentro de 30 dias. Crie um alarme do Amazon CloudWatch baseado nas métricas do Trusted Advisor para alterações de status de verificação. Configure o alarme para enviar um alerta personalizado por meio do Amazon SNS.
**D)** Adicione uma regra no ACM para publicar uma mensagem personalizada para um tópico SNS todos os dias, começando 30 dias antes de qualquer certificado expirar.

## Pergunta 65
Uma empresa executa um aplicativo de processamento de fotos que realiza uploads e downloads frequentes de fotos em buckets Amazon S3 localizados na mesma região AWS. O arquiteto de soluções identificou um aumento significativo nos custos relacionados às taxas de transferência de dados e precisa implementar uma solução para reduzir esses custos. Qual é a alternativa mais adequada para atender a essa exigência?

**A)** Implantar o aplicativo em uma sub-rede pública e permitir que ele roteie o tráfego através de um Internet Gateway para acessar os buckets S3.
**B)** Implantar um Gateway NAT em uma sub-rede pública e anexar uma política de endpoint que permita acesso aos buckets S3.
**C)** Implantar o Amazon API Gateway em uma sub-rede pública e ajustar a tabela de rotas para rotear chamadas para o S3 através dele.
**D)** Implantar um endpoint de gateway VPC para S3 no VPC e anexar uma política de endpoint que permita acesso aos buckets S3.
