## Pergunta 1
Uma empresa está armazenando arquivos de backup no Amazon S3 Standard. Os arquivos são acessados frequentemente apenas durante o primeiro mês e, após esse período, não são mais acessados. No entanto, os arquivos precisam ser mantidos indefinidamente por razões de conformidade. Qual solução de armazenamento atenderá a esses requisitos de forma MAIS econômica?

**A)** Criar uma configuração de ciclo de vida do S3 para transição dos objetos do S3 Standard para o S3 Glacier Deep Archive após 1 mês.
**B)** Criar uma configuração de ciclo de vida do S3 para transição dos objetos do S3 Standard para o S3 Standard-Infrequent Access (S3 Standard-IA) após 1 mês.
**C)** Criar uma configuração de ciclo de vida do S3 para transição dos objetos do S3 Standard para o S3 One Zone-Infrequent Access (S3 One Zone-IA) após 1 mês.
**D)** Configurar o S3 Intelligent-Tiering para migrar automaticamente os objetos entre as classes de armazenamento com base nos padrões de acesso.

## Pergunta 2
Uma empresa possui uma função AWS Lambda que precisa de acesso de leitura a um bucket do Amazon S3 que está localizado na mesma conta da AWS. Qual solução atenderá a esses requisitos da maneira MAIS segura?

**A)** Incorporar uma chave de acesso e uma chave secreta no código da função Lambda para conceder as permissões IAM necessárias para acesso de leitura ao bucket S3.
**B)** Aplicar uma função IAM à função Lambda. Aplicar uma política IAM à função para conceder acesso de leitura especificamente ao bucket S3 necessário.
**C)** Aplicar uma política de bucket S3 que concede acesso de leitura ao bucket S3.
**D)** Aplicar uma função IAM à função Lambda. Aplicar uma política IAM à função para conceder acesso de leitura a todos os buckets S3 na conta.

## Pergunta 3
Uma empresa executa um aplicativo em uma grande frota de instâncias Amazon EC2. O aplicativo grava entradas em uma tabela do Amazon DynamoDB, que cresce continuamente. No entanto, o aplicativo só precisa de dados dos últimos 30 dias. A empresa busca uma solução que minimize custos e esforço de desenvolvimento, garantindo que os dados mais antigos sejam removidos automaticamente. Qual solução atende a esses requisitos?

**A)** Usar um modelo AWS CloudFormation para implantar a solução completa e redesdobrar o conjunto CloudFormation a cada 30 dias, excluindo o conjunto original.
**B)** Executar uma instância EC2 com um aplicativo do AWS Marketplace que monitore os Fluxos do DynamoDB e execute scripts para excluir itens com mais de 30 dias.
**C)** Configurar os Fluxos do Amazon DynamoDB para invocar uma função AWS Lambda que periodicamente exclua os itens com mais de 30 dias.
**D)** Ampliar o aplicativo para adicionar um atributo de carimbo de data/hora (timestamp) a cada novo item criado e configurar o DynamoDB para usar esse atributo como Time-to-Live (TTL).

## Pergunta 4
Uma empresa executa uma aplicação em contêineres utilizando um cluster Kubernetes em um data center local e utiliza o MongoDB como banco de dados. A empresa deseja migrar essa aplicação para a AWS, mas sem realizar modificações de código ou de métodos de implantação. A solução deve minimizar a sobrecarga operacional e manter a compatibilidade com o banco de dados existente. Qual solução atenderá melhor a esses requisitos?

**A)** Usar o Amazon Elastic Container Service (Amazon ECS) com nós de trabalho Amazon EC2 para computação e MongoDB no EC2 para armazenamento de dados.
**B)** Usar o Amazon Elastic Container Service (Amazon ECS) com AWS Fargate para computação e Amazon DynamoDB para armazenamento de dados.
**C)** Usar o Amazon Elastic Kubernetes Service (Amazon EKS) com AWS Fargate para computação e Amazon DocumentDB (com compatibilidade com MongoDB) para armazenamento de dados.
**D)** Usar o Amazon Elastic Kubernetes Service (Amazon EKS) com nós de trabalho Amazon EC2 para computação e Amazon DynamoDB para armazenamento de dados.

## Pergunta 5
Uma empresa possui um aplicativo de várias camadas que utiliza seis servidores web front-end em um grupo de Auto Scaling do Amazon EC2 em uma única Zona de Disponibilidade, atrás de um Application Load Balancer (ALB). O arquiteto de soluções foi encarregado de modificar a infraestrutura para torná-la altamente disponível, sem a necessidade de alterar o código do aplicativo. Qual arquitetura o arquiteto de soluções deve implementar para garantir alta disponibilidade?

**A)** Criar um modelo de Auto Scaling que possa ser usado para lançar rapidamente mais instâncias em outra Região.
**B)** Alterar o Application Load Balancer para usar um método de balanceamento de carga round-robin entre as instâncias do Amazon EC2.
**C)** Criar um grupo de Auto Scaling que execute três instâncias em duas Regiões diferentes.
**D)** Modificar o grupo de Auto Scaling para executar três instâncias em cada uma de duas Zonas de Disponibilidade distintas dentro da mesma Região.

## Pergunta 6
Uma empresa possui uma aplicação web baseada em Java e PHP que atualmente está hospedada em um data center local. A empresa planeja migrar essa aplicação para a AWS e precisa de uma solução altamente disponível, gerenciada, e que permita testar novos recursos frequentemente com o mínimo esforço operacional. Qual solução atenderá a esses requisitos?

**A)** Implantar a aplicação web em instâncias Amazon EC2 configuradas com Java e PHP. Utilizar grupos de Auto Scaling e um Balanceador de Carga de Aplicativos para gerenciar a disponibilidade do site.
**B)** Criar um bucket do Amazon S3. Habilitar hospedagem estática no bucket do S3. Fazer upload do conteúdo estático para o bucket do S3. Utilizar o AWS Lambda para processar todo o conteúdo dinâmico.
**C)** Containerizar a aplicação web. Implantar a aplicação web em instâncias Amazon EC2. Utilizar o AWS Load Balancer Controller para encaminhar dinamicamente o tráfego entre contêineres que contêm os novos recursos do site para testes.
**D)** Implantar a aplicação web em um ambiente AWS Elastic Beanstalk. Usar a troca de URL para alternar entre vários ambientes Elastic Beanstalk para testes de recursos.

## Pergunta 7
Uma empresa está planejando migrar seus dados para um bucket do Amazon S3. Os dados precisam ser criptografados no momento do armazenamento, e a chave de criptografia deve ser rotacionada automaticamente uma vez por ano. Qual solução atenderá a esses requisitos com o mínimo de sobrecarga operacional?

**A)** Criptografar os dados localmente com material de chave do cliente antes de enviá-los ao bucket S3. Criar uma chave KMS sem material de chave e importar o material de chave do cliente. Habilitar a rotação automática da chave no KMS.
**B)** Criar uma chave gerenciada pelo cliente no AWS KMS. Configurar o bucket S3 para usar essa chave KMS para criptografia padrão. Mover os dados para o bucket S3. Realizar a rotação manual da chave KMS anualmente.
**C)** Criar uma chave gerenciada pelo cliente no AWS Key Management Service (KMS). Habilitar a rotação automática anual da chave. Configurar o bucket S3 para usar essa chave KMS como padrão para criptografia no lado do servidor (SSE-KMS). Em seguida, mover os dados para o bucket S3.
**D)** Mover os dados para o bucket S3 e utilizar a criptografia no lado do servidor com chaves gerenciadas pelo Amazon S3 (SSE-S3). Confiar na rotação automática embutida nas chaves SSE-S3.

## Pergunta 8
Uma empresa fornece uma API para automatizar cálculos de impostos com base nos preços dos itens. Durante a temporada de férias, o volume de consultas aumenta significativamente, causando lentidão nos tempos de resposta. Um arquiteto de soluções precisa projetar uma solução que seja escalável e elástica para lidar com esses picos de demanda. Qual das alternativas a seguir representa a melhor arquitetura para atender a esse requisito?

**A)** Projetar uma API REST usando o Amazon API Gateway que se conecta a uma API hospedada em uma instância do Amazon EC2. O API Gateway aceita e repassa os nomes dos itens para a instância do EC2 para cálculos de impostos.
**B)** Criar um Balanceador de Carga de Aplicativos que tem duas instâncias do Amazon EC2 atrás dele. As instâncias do EC2 calcularão os impostos com base nos nomes dos itens recebidos.
**C)** Projetar uma API REST usando o Amazon API Gateway que aceita os nomes dos itens. O API Gateway envia os nomes dos itens para o AWS Lambda para cálculos de impostos.
**D)** Fornecer uma API hospedada em uma instância do Amazon EC2. A instância do EC2 realiza os cálculos necessários quando a solicitação da API é feita.

## Pergunta 9
Uma empresa deseja melhorar a eficácia de suas campanhas de marketing. A empresa realiza processamento em lote (batch processing) em arquivos CSV de dados de vendas e armazena os resultados em um bucket do Amazon S3, acumulando petabytes de dados. As consultas pontuais são executadas no Amazon Athena para identificar os produtos mais vendidos em uma data específica para uma determinada região. No entanto, as consultas têm apresentado falhas ou demorado mais do que o esperado para serem concluídas. Quais ações um arquiteto de soluções deve tomar para melhorar o desempenho e a confiabilidade das consultas? (Selecione duas.)

**A)** Usar um processo de extração, transformação e carga (ETL) da AWS para converter os arquivos CSV para o formato Apache Parquet.
**B)** Usar o Amazon Kinesis Data Analytics para executar as consultas como parte da operação de processamento em lote.
**C)** Reduzir os tamanhos dos objetos no S3 para menos de 126 MB.
**D)** Particionar os dados por data e região no Amazon S3.
**E)** Armazenar os arquivos como objetos grandes e únicos no Amazon S3.

## Pergunta 10
Uma empresa precisa conectar várias VPCs na região us-east-1, distribuídas entre centenas de contas da AWS. A equipe de rede da empresa utiliza uma conta centralizada para gerenciar a infraestrutura de rede. Qual é a solução mais eficiente operacionalmente para conectar essas VPCs?

**A)** Criar um AWS Transit Gateway na conta da AWS da equipe de rede e configurar rotas estáticas para cada VPC, permitindo uma gestão centralizada e escalável das conexões entre as VPCs.
**B)** Implementar gateways VPN em cada VPC e criar uma VPC de trânsito na conta central para conectar-se a cada VPC via VPN, gerenciando a comunicação entre elas.
**C)** Configurar conexões de VPC peering entre cada VPC e atualizar manualmente as tabelas de roteamento de cada sub-rede associada para permitir a comunicação entre elas.
**D)** Configurar um NAT Gateway e um Internet Gateway em cada VPC para conectar todas as VPCs através da internet pública, permitindo a comunicação entre elas.

## Pergunta 11
Uma empresa possui uma aplicação baseada em Windows que precisa ser migrada para a AWS. A aplicação exige o uso de um sistema de arquivos compartilhado do Windows, acessível por múltiplas instâncias Amazon EC2 Windows implantadas em várias Zonas de Disponibilidade. Qual é a melhor solução para atender a esse requisito?

**A)** Configurar um sistema de arquivos usando o Amazon Elastic File System (Amazon EFS). Montar o sistema de arquivos do EFS em cada instância EC2 Windows.
**B)** Configurar um volume do Amazon Elastic Block Store (Amazon EBS) com o tamanho necessário. Anexar o volume a cada instância EC2 Windows e montar o sistema de arquivos dentro do volume em cada instância.
**C)** Configurar o AWS Storage Gateway no modo de gateway de volume. Montar o volume em cada instância EC2 Windows.
**D)** Configurar o Amazon FSx for Windows File Server. Montar o sistema de arquivos do Amazon FSx em cada instância EC2 Windows.

## Pergunta 12
Uma empresa possui uma aplicação Microsoft .NET que atualmente é executada em um servidor Windows local e utiliza um servidor Oracle Database Standard Edition para armazenamento de dados. A empresa está planejando migrar para a AWS e deseja minimizar as alterações no código e no ambiente durante a migração. O novo ambiente na AWS deve garantir alta disponibilidade. Quais combinações de ações devem ser tomadas para atender a esses requisitos? (Selecione duas.)

**A)** Utilizar o AWS Database Migration Service (AWS DMS) para migrar o banco de dados Oracle para o Amazon DynamoDB em uma arquitetura Multi-AZ.
**B)** Utilizar o AWS Database Migration Service (AWS DMS) para migrar o banco de dados Oracle local para uma instância Oracle no Amazon RDS configurada em Multi-AZ para alta disponibilidade.
**C)** Refatorar a aplicação para uma arquitetura serverless utilizando funções AWS Lambda executando .NET Core.
**D)** Replataformar a aplicação para executar em uma instância Amazon EC2 com Amazon Linux AMI, mantendo o banco Oracle local.
**E)** Re-hospedar a aplicação no AWS Elastic Beanstalk utilizando a plataforma .NET com uma implantação Multi-AZ configurada para garantir alta disponibilidade.

## Pergunta 13
Uma equipe de desenvolvimento está criando um microserviço que processa imagens carregadas por usuários. O fluxo envolve o upload de uma imagem para um bucket do Amazon S3, seguido pela compressão dessa imagem utilizando uma função AWS Lambda, e a gravação da imagem comprimida em outro bucket S3. O arquiteto de soluções precisa garantir que o processo seja totalmente automático, sem estado e resiliente. Quais ações devem ser tomadas para atender a esses requisitos? (Selecione duas.)

**A)** Configurar um evento do Amazon EventBridge (Amazon CloudWatch Events) para monitorar o bucket S3. Quando uma imagem for carregada, enviar um alerta para um tópico do Amazon Simple Notification Service (Amazon SNS) com o endereço de e-mail do proprietário do aplicativo para processamento adicional.
**B)** Criar uma fila do Amazon Simple Queue Service (Amazon SQS). Configurar o bucket S3 para enviar uma notificação à fila SQS sempre que uma imagem for carregada no bucket S3.
**C)** Iniciar uma instância do Amazon EC2 para monitorar uma fila do Amazon Simple Queue Service (Amazon SQS). Quando itens forem adicionados à fila, registrar o nome do arquivo em um arquivo de texto na instância EC2 e invocar a função Lambda para compressão.
**D)** Configurar a função Lambda para monitorar o bucket S3 em busca de novos uploads. Quando uma imagem carregada for detectada, gravar o nome do arquivo em um arquivo de texto na memória e usar esse arquivo para acompanhar as imagens processadas.
**E)** Configurar a função Lambda para usar a fila do Amazon Simple Queue Service (Amazon SQS) como fonte de invocação. Quando a mensagem SQS for processada com sucesso, excluir a mensagem da fila para evitar processamento duplicado.

## Pergunta 14
Uma empresa está executando várias aplicações de negócios em três VPCs separadas na região us-east-1. Essas aplicações precisam se comunicar entre si e enviar centenas de gigabytes de dados por dia para uma aplicação sensível à latência, localizada em um data center local. O arquiteto de soluções deve projetar uma solução que otimize os custos de conectividade. Qual solução atende a esses requisitos?

**A)** Iniciar um dispositivo de rede virtual de terceiros em cada VPC. Estabelecer um túnel VPN IPsec entre o data center e cada dispositivo virtual.
**B)** Configurar três conexões AWS Site-to-Site VPN do data center para a AWS. Estabelecer conectividade configurando uma conexão VPN para cada VPC.
**C)** Configurar três conexões AWS Direct Connect do data center para um gateway Direct Connect em us-east-1. Estabelecer conectividade configurando cada VPC para usar uma das conexões Direct Connect.
**D)** Configurar uma conexão AWS Direct Connect do data center para a AWS. Criar um Transit Gateway e associar cada VPC ao Transit Gateway. Estabelecer conectividade entre a conexão Direct Connect e o Transit Gateway.

## Pergunta 15
Uma empresa está enfrentando picos de demanda e precisa provisionar rapidamente instâncias Amazon EC2 a partir de uma Imagem de Máquina Amazon (AMI). Essas instâncias serão usadas em um grupo de Auto Scaling e devem ser lançadas com o menor tempo de inicialização possível. Qual solução atende melhor a esses requisitos?

**A)** Criar uma AMI que referencia um snapshot do Amazon Elastic Block Store (Amazon EBS) com a restauração rápida habilitada para esse snapshot. Utilizar essa AMI no grupo de Auto Scaling para garantir inicializações mais rápidas das instâncias.
**B)** Utilizar o Amazon EventBridge (anteriormente Amazon CloudWatch Events) para disparar políticas de ciclo de vida do AWS Backup que criam AMIs. Configurar o grupo de Auto Scaling para enviar eventos ao EventBridge conforme limites de capacidade são atingidos.
**C)** Utilizar o comando aws ec2 register-image para criar uma AMI a partir de um snapshot e usar AWS Step Functions para automatizar a substituição da AMI no grupo de Auto Scaling.
**D)** Ativar a criação automática de AMIs e definir regras de ciclo de vida no Amazon Data Lifecycle Manager (DLM). Criar uma função AWS Lambda para modificar a AMI usada no grupo de Auto Scaling conforme necessário.

## Pergunta 16
Um arquiteto de soluções está projetando a arquitetura de armazenamento para uma aplicação de mídia digital que utilizará o Amazon S3. Os arquivos de mídia precisam ser resilientes à perda de uma Zona de Disponibilidade e apresentam um padrão de acesso imprevisível, com alguns arquivos sendo acessados frequentemente e outros raramente. O objetivo é otimizar os custos de armazenamento e recuperação. Qual solução de armazenamento no S3 é a mais adequada para atender a esses requisitos?

**A)** S3 One Zone-Infrequent Access (S3 One Zone-IA)
**B)** S3 Intelligent-Tiering
**C)** S3 Standard-Infrequent Access (S3 Standard-IA)
**D)** S3 Standard

## Pergunta 17
Uma empresa possui uma API assíncrona utilizada para ingestão de solicitações de usuários. Conforme o tipo de solicitação, a API direciona as requisições para o microserviço apropriado para processamento. A empresa utiliza o Amazon API Gateway para gerenciar a interface da API e uma função AWS Lambda que invoca o Amazon DynamoDB para armazenar as solicitações antes de enviá-las aos microserviços de processamento. Apesar de o throughput do DynamoDB estar provisionado dentro do orçamento, a empresa enfrenta problemas de disponibilidade e perda de algumas solicitações de usuários. O que um arquiteto de soluções deve fazer para resolver esse problema sem impactar os usuários existentes?

**A)** Utilizar o DynamoDB Accelerator (DAX) junto com a função Lambda para armazenar em cache as gravações no DynamoDB e melhorar o desempenho.
**B)** Criar um índice secundário global (GSI) no DynamoDB para a tabela que armazena as solicitações de usuários, melhorando a eficiência das consultas.
**C)** Adicionar limites de throttle (redução de taxa) no Amazon API Gateway para controlar o volume de requisições e evitar sobrecarga no DynamoDB.
**D)** Utilizar a Amazon Simple Queue Service (Amazon SQS) para armazenar em buffer as solicitações e configurar uma função Lambda para processar as mensagens da fila e gravá-las gradualmente no DynamoDB.

## Pergunta 18
Uma empresa executa uma aplicação de processamento em uma frota de instâncias Amazon EC2 que lê mensagens de uma fila do Amazon SQS. O volume de mensagens varia consideravelmente ao longo do dia, com picos imprevisíveis. A aplicação precisa garantir que as mensagens sejam processadas continuamente sem interrupção, enquanto otimiza os custos. Qual é a melhor abordagem para gerenciar os custos, mantendo a escalabilidade?

**A)** Utilizar Reserved Instances para a capacidade básica e Spot Instances para lidar com capacidade adicional.
**B)** Utilizar Reserved Instances para a capacidade básica e On-Demand Instances para lidar com capacidade adicional.
**C)** Utilizar exclusivamente Reserved Instances para lidar com a capacidade máxima necessária.
**D)** Utilizar exclusivamente Spot Instances para lidar com a capacidade máxima necessária.

## Pergunta 19
Uma empresa está executando uma aplicação em lote em instâncias Amazon EC2. A aplicação realiza um alto número de leituras em bancos de dados Amazon RDS. O arquiteto de soluções precisa reduzir a carga de leitura nos bancos de dados, mantendo a alta disponibilidade. Qual solução deve ser implementada?

**A)** Adicionar réplicas de leitura do Amazon RDS
**B)** Usar o cache DNS do Amazon Route 53
**C)** Usar o Amazon ElastiCache para Memcached
**D)** Usar o Amazon ElastiCache para Redis

## Pergunta 20
Uma empresa possui uma aplicação legada de processamento de dados que é executada em instâncias Amazon EC2. O processamento de dados é sequencial, mas a ordem dos resultados não é relevante. A empresa utiliza uma arquitetura monolítica, e a única forma atual de escalar a aplicação para lidar com o aumento da demanda é aumentar o tamanho das instâncias EC2. Os desenvolvedores decidiram reescrever a aplicação para utilizar uma arquitetura de microsserviços no Amazon Elastic Container Service (Amazon ECS). Qual solução de comunicação entre os microsserviços um arquiteto de soluções deve recomendar?

**A)** Criar um tópico do Amazon Simple Notification Service (Amazon SNS). Adicionar código aos produtores de dados para publicar notificações no tópico. Adicionar código aos consumidores de dados para se inscrever no tópico e receber mensagens.
**B)** Criar uma função AWS Lambda para passar mensagens. Adicionar código aos produtores de dados para chamar a função Lambda com um objeto de dados. Adicionar código aos consumidores de dados para receber um objeto de dados que é passado pela função Lambda.
**C)** Criar uma fila do Amazon Simple Queue Service (Amazon SQS). Adicionar código aos produtores de dados para enviar mensagens para a fila. Adicionar código aos consumidores de dados para processar mensagens provenientes da fila.
**D)** Criar uma tabela no Amazon DynamoDB. Habilitar o DynamoDB Streams. Adicionar código aos produtores de dados para inserir dados na tabela. Adicionar código aos consumidores de dados para usar a API do DynamoDB Streams para detectar novas entradas na tabela e recuperar os dados.

## Pergunta 21
Um arquiteto de soluções está projetando uma solução para servir um site estático hospedado no Amazon S3. A política de segurança da empresa exige que todo o tráfego do site passe pelo AWS WAF (Web Application Firewall) para proteção contra ameaças. O arquiteto de soluções também precisa garantir que o acesso ao bucket S3 seja restrito apenas ao Amazon CloudFront. Como o arquiteto de soluções deve atender a esses requisitos?

**A)** Configurar o Amazon CloudFront para encaminhar todas as solicitações recebidas para o AWS WAF antes de solicitar conteúdo da origem S3.
**B)** Configurar uma política de bucket S3 para aceitar solicitações provenientes apenas do Amazon Resource Name (ARN) do AWS WAF.
**C)** Configurar o Amazon CloudFront e o Amazon S3 para usar uma identidade de acesso à origem (OAI) para restringir o acesso ao bucket S3. Habilitar o AWS WAF na distribuição do CloudFront para inspecionar todas as requisições.
**D)** Configurar um grupo de segurança que permita que os endereços IP do Amazon CloudFront acessem apenas o Amazon S3. Associar o AWS WAF ao CloudFront.

## Pergunta 22
Uma empresa de entretenimento está utilizando o Amazon DynamoDB para armazenar metadados de mídia. A aplicação apresenta uma alta carga de leitura e enfrenta atrasos significativos. A empresa não dispõe de recursos operacionais para gerenciar mudanças complexas ou realizar ajustes manuais e precisa melhorar o desempenho de leitura de forma eficiente, sem impactar a aplicação. Qual solução o arquiteto de soluções deve recomendar?

**A)** Utilizar o Amazon ElastiCache for Redis para implementar um cache em memória.
**B)** Replicar os dados utilizando tabelas globais do DynamoDB para distribuir a carga de leitura.
**C)** Implementar o Amazon ElastiCache for Memcached com Auto Discovery habilitado para cache de leitura.
**D)** Utilizar o Amazon DynamoDB Accelerator (DAX), um cache em memória totalmente gerenciado e integrado ao DynamoDB.

## Pergunta 23
Uma empresa possui duas aplicações: uma aplicação remetente que envia mensagens com payloads para serem processadas e uma aplicação de processamento que recebe essas mensagens. A empresa deseja implementar um serviço AWS para gerenciar a comunicação entre as duas aplicações. A aplicação remetente envia aproximadamente 1.000 mensagens por hora, e as mensagens podem levar até 2 dias para serem processadas. Caso ocorram falhas no processamento, as mensagens devem ser retidas para não impactar o processamento das demais. Qual é a solução mais eficiente operacionalmente para atender a esses requisitos?

**A)** Utilizar um fluxo de dados Amazon Kinesis Data Streams para receber as mensagens da aplicação remetente e integrar a aplicação de processamento com a Kinesis Client Library (KCL).
**B)** Configurar uma instância Amazon EC2 executando um banco de dados Redis para armazenar e gerenciar as mensagens entre as aplicações.
**C)** Inscrever a aplicação de processamento em um tópico do Amazon Simple Notification Service (Amazon SNS) para receber notificações e processar as mensagens.
**D)** Integrar as aplicações remetente e processadora com uma fila do Amazon Simple Queue Service (Amazon SQS). Configurar uma fila de mensagens não entregues (Dead-Letter Queue - DLQ) para coletar as mensagens que falharam no processamento, garantindo a retenção e o isolamento das mensagens problemáticas.

## Pergunta 24
Uma empresa de comércio eletrônico gera 300 MB de dados por mês em formato JSON e precisa de uma solução de recuperação de desastres para armazenar esses dados. A solução deve permitir a recuperação dos dados em milissegundos e manter os dados por 30 dias. Qual é a solução mais econômica que atende a esses requisitos?

**A)** Amazon OpenSearch Service (Amazon Elasticsearch Service)
**B)** Amazon S3 Standard
**C)** Amazon RDS for PostgreSQL
**D)** Amazon S3 Glacier

## Pergunta 25
Uma empresa está utilizando o Amazon S3 para armazenar documentos confidenciais e precisa garantir que todos os objetos enviados para um bucket específico sejam criptografados no lado do servidor. Como um arquiteto de soluções deve garantir que essa política seja aplicada automaticamente para todos os uploads no bucket?

**A)** Atualizar a política do bucket para negar requisições PutObject que não possuam o cabeçalho x-amz-acl configurado.
**B)** Atualizar a política do bucket para negar requisições PutObject que não utilizem a condição aws:SecureTransport configurada como true.
**C)** Atualizar a política do bucket para negar requisições PutObject que não possuam o cabeçalho x-amz-server-side-encryption configurado.
**D)** Atualizar a política do bucket para negar requisições PutObject que não possuam o cabeçalho x-amz-acl configurado como privado.

## Pergunta 26
Uma empresa hospeda sua aplicação na AWS e utiliza o Amazon Cognito para gerenciar a autenticação dos usuários. Quando os usuários fazem login, a aplicação acessa dados armazenados no Amazon DynamoDB por meio de uma API REST exposta via Amazon API Gateway. A empresa deseja implementar uma solução gerenciada pela AWS para controlar o acesso à API, minimizando o esforço de desenvolvimento e manutenção. Qual solução atenderá a esses requisitos com o MÍNIMO overhead operacional?

**A)** Configurar um autorizador de pool de usuários do Amazon Cognito no API Gateway para permitir que o Amazon Cognito valide diretamente cada solicitação.
**B)** Enviar o endereço de e-mail do usuário no cabeçalho de cada solicitação e invocar uma função AWS Lambda para validar se o usuário com esse e-mail possui acesso adequado.
**C)** Para cada usuário, criar e atribuir uma chave de API que deve ser enviada com cada solicitação, e validar essa chave usando uma função AWS Lambda.
**D)** Configurar uma função AWS Lambda como autorizador no API Gateway para validar qual usuário fez a solicitação e controlar o acesso.

## Pergunta 27
Uma empresa executa um aplicativo usando o Amazon ECS. O aplicativo processa imagens, redimensionando-as e, em seguida, armazena essas imagens redimensionadas em um bucket Amazon S3 por meio de chamadas de API. O arquiteto de soluções precisa garantir que o aplicativo tenha a permissão necessária para acessar o Amazon S3 de forma segura e eficaz. Como o arquiteto de soluções deve configurar as permissões para atender a esse requisito?

**A)** Criar um usuário IAM com permissões para o Amazon S3 e, em seguida, relançar as instâncias do Amazon EC2 do cluster ECS enquanto estiver logado com essa conta.
**B)** Atualizar a política da função IAM associada ao Amazon S3 para permitir acesso de leitura e gravação pelo Amazon ECS e, em seguida, relançar o contêiner.
**C)** Criar uma função IAM com permissões específicas para acessar o bucket Amazon S3 e, em seguida, especificar essa função como taskRoleArn na definição da tarefa do ECS.
**D)** Criar um grupo de segurança que permita o acesso do Amazon ECS ao Amazon S3 e atualizar a configuração de inicialização usada pelo cluster ECS.

## Pergunta 28
Uma empresa precisa transferir dados de uma instância Amazon EC2 para um bucket do Amazon S3. A empresa deve garantir que nenhuma chamada de API e nenhum dado sejam roteados por meio de rotas públicas da internet. Apenas a instância EC2 pode ter acesso para fazer o upload de dados para o bucket S3. Qual solução atenderá a esses requisitos?

**A)** Utilizar o arquivo ip-ranges.json fornecido pela AWS, publicamente disponível, para obter o endereço IP privado do ponto de extremidade do serviço do bucket S3. Criar uma rota na tabela de rotas da VPC para fornecer acesso da instância EC2 ao bucket S3. Anexar uma política de recurso ao bucket S3 para permitir apenas o acesso ao papel IAM da instância EC2.
**B)** Criar um ponto de extremidade de VPC (VPC endpoint) de interface para o Amazon S3 na sub-rede onde a instância EC2 está localizada. Anexar uma política de recurso ao bucket S3 para permitir apenas o acesso ao papel IAM da instância EC2.
**C)** Criar um endpoint de VPC do tipo gateway para o Amazon S3 na mesma região onde a instância EC2 está localizada. Anexar uma política de bucket no S3 que restrinja o acesso ao IAM Role da instância EC2 e garanta que somente chamadas provenientes do endpoint da VPC sejam aceitas.
**D)** Executar a ferramenta nslookup de dentro da instância EC2 para obter o endereço IP privado do ponto de extremidade do serviço do bucket S3. Criar uma rota na tabela de rotas da VPC para fornecer acesso da instância EC2 ao bucket S3. Anexar uma política de recurso ao bucket S3 para permitir apenas o acesso ao papel IAM da instância EC2.

## Pergunta 29
Uma empresa possui um aplicativo de várias camadas implantado em instâncias do Amazon EC2 em um grupo de Auto Scaling. A camada de dados utiliza uma instância do Amazon RDS for Oracle, que suporta funções PL/SQL específicas. O tráfego para o aplicativo está aumentando constantemente, o que está sobrecarregando as instâncias EC2 e a instância RDS está ficando sem armazenamento. O grupo de Auto Scaling tem apenas uma configuração mínima de instâncias saudáveis e não possui métricas de dimensionamento configuradas. A empresa prevê que o tráfego continuará aumentando de maneira imprevisível. O que um arquiteto de soluções deve fazer para garantir que o sistema possa escalar automaticamente para lidar com o aumento de tráfego? (Selecione duas.)

**A)** Migrar o banco de dados para o Amazon Aurora para usar o dimensionamento automático de armazenamento.
**B)** Configurar o dimensionamento automático de armazenamento na instância RDS for Oracle.
**C)** Configurar o grupo de Auto Scaling para usar a CPU média como métrica de dimensionamento.
**D)** Configurar o grupo de Auto Scaling para usar a média de memória livre como métrica de dimensionamento.
**E)** Configurar um alarme na instância RDS for Oracle para baixa espaço livre de armazenamento.

## Pergunta 30
Uma empresa está desenvolvendo uma aplicação que será executada em duas instâncias Amazon EC2. A aplicação deve acessar um bucket Amazon S3 para armazenar e recuperar documentos. O arquiteto de soluções precisa garantir que o acesso ao bucket seja seguro e baseado em funções. O que o arquiteto de soluções deve fazer para garantir que as instâncias EC2 possam acessar o bucket S3 de forma segura e eficiente?

**A)** Criar uma função IAM que concede acesso ao bucket S3. Anexar essa função às instâncias EC2 para que possam acessar o bucket de forma segura e eficiente.
**B)** Criar uma política IAM que concede acesso ao bucket S3. Anexar essa política diretamente às instâncias EC2.
**C)** Criar um grupo IAM que concede acesso ao bucket S3. Associar o grupo às instâncias EC2 para gerenciar permissões.
**D)** Criar um usuário IAM que concede acesso ao bucket S3. Anexar as credenciais desse usuário manualmente às instâncias EC2.

## Pergunta 31
Uma empresa está executando uma aplicação serverless publicamente acessível que utiliza o Amazon API Gateway e o AWS Lambda. Recentemente, a aplicação começou a receber um aumento de tráfego devido a solicitações fraudulentas de botnets. O arquiteto de soluções foi solicitado a implementar uma estratégia para bloquear as solicitações maliciosas e garantir que apenas usuários legítimos possam acessar a aplicação. Quais passos o arquiteto de soluções deve tomar para bloquear solicitações de usuários não autorizados? (Selecione duas.)

**A)** Criar um plano de uso no API Gateway com uma chave de API compartilhada apenas com usuários legítimos para controlar o acesso.
**B)** Implementar uma regra no AWS WAF para identificar padrões de tráfego malicioso e bloquear automaticamente as solicitações suspeitas.
**C)** Criar uma função IAM para cada usuário que tenta acessar a API, permitindo que o usuário assuma a função ao fazer a chamada de API.
**D)** Integrar lógica dentro da função Lambda para ignorar solicitações provenientes de endereços IP fraudulentos conhecidos.
**E)** Converter a API pública existente em uma API privada e atualizar os registros DNS para redirecionar os usuários para o novo endpoint da API.

## Pergunta 32
Uma empresa varejista online possui mais de 50 milhões de clientes ativos e recebe mais de 25.000 pedidos por dia. A empresa coleta dados de compra dos clientes e armazena esses dados no Amazon S3. Dados adicionais dos clientes são armazenados no Amazon RDS. A empresa deseja disponibilizar todos os dados para diversas equipes, permitindo que elas realizem análises. A solução deve fornecer a capacidade de gerenciar permissões detalhadas para os dados e minimizar a sobrecarga operacional. Qual solução atenderá a esses requisitos?

**A)** Criar um cluster Amazon Redshift. Agendar uma função do AWS Lambda para copiar periodicamente dados do Amazon S3 e Amazon RDS para o Amazon Redshift. Utilizar controles de acesso do Amazon Redshift para limitar o acesso.
**B)** Migrar os dados de compra para serem gravados diretamente no Amazon RDS. Utilizar controles de acesso do RDS para limitar o acesso.
**C)** Criar um data lake utilizando o AWS Lake Formation. Criar uma conexão JDBC AWS Glue para o Amazon RDS. Registrar o bucket S3 no Lake Formation. Utilizar controles de acesso do Lake Formation para limitar o acesso.
**D)** Agendar uma função do AWS Lambda para copiar periodicamente os dados do Amazon RDS para o Amazon S3. Criar um crawler AWS Glue. Utilizar o Amazon Athena para consultar os dados. Utilizar políticas do S3 para limitar o acesso.

## Pergunta 33
Uma empresa está desenvolvendo uma aplicação web que precisa armazenar 50 GB de imagens de produtos. O arquiteto de soluções precisa garantir que as imagens possam ser acessadas rapidamente por usuários de diferentes regiões, além de minimizar os custos de armazenamento e tráfego de dados. Qual solução deve ser implementada?

**A)** Amazon S3 com Amazon CloudFront
**B)** Amazon DynamoDB
**C)** Amazon Elastic Block Store (Amazon EBS)
**D)** Amazon RDS com Multi-AZ

## Pergunta 34
Um arquiteto de soluções precisa armazenar com segurança as credenciais de um banco de dados Amazon RDS que uma aplicação usa para acessar o banco de dados. A aplicação é executada em uma instância Amazon EC2. O arquiteto deseja armazenar essas credenciais no AWS Systems Manager Parameter Store de forma segura e garantir que a instância EC2 possa acessá-las com segurança. O que o arquiteto de soluções deve fazer para garantir o acesso seguro?

**A)** Criar uma relação de confiança IAM entre o parâmetro do Parameter Store e a instância EC2. Especificar o Amazon RDS como principal na política de confiança.
**B)** Criar um usuário IAM com permissões administrativas, incluindo acesso total ao Parameter Store e permissão Decrypt na chave do AWS Key Management Service (AWS KMS). Configurar esse usuário IAM na instância EC2 e utilizar suas credenciais para acessar o Parameter Store.
**C)** Criar uma relação de confiança IAM entre a instância do banco de dados RDS e a instância EC2. Especificar o Systems Manager como principal na política de confiança.
**D)** Criar uma função IAM com permissões de leitura específicas para o parâmetro no Parameter Store e permitir a permissão Decrypt em uma chave do AWS Key Management Service (AWS KMS) usada para criptografar o parâmetro. Atribuir essa função IAM à instância EC2 para que ela possa acessar as credenciais de forma segura.

## Pergunta 35
Os organizadores de um evento global precisam disponibilizar relatórios diários online na forma de páginas HTML estáticas. As páginas devem ser acessíveis por milhões de usuários ao redor do mundo, com tempos de carregamento rápidos e uma experiência otimizada para usuários em diversas regiões. Os arquivos HTML estão armazenados em um bucket do Amazon S3. Um arquiteto de soluções foi solicitado a projetar uma solução eficiente e otimizada para distribuir esses relatórios globalmente. Qual é a melhor solução?

**A)** Gerar URLs preassinadas para os arquivos.
**B)** Utilizar o recurso de geoproximidade do Amazon Route 53.
**C)** Utilizar o Amazon CloudFront com o bucket do S3 como sua origem.
**D)** Utilizar replicação entre regiões para todas as regiões.

## Pergunta 36
Uma aplicação é executada em instâncias do Amazon EC2 em sub-redes privadas. A aplicação precisa acessar uma tabela do Amazon DynamoDB, garantindo que o tráfego não saia da rede da AWS e preservando a segurança e o desempenho. Qual é a forma MAIS segura de acessar a tabela?

**A)** Utilizar o internet gateway conectado à VPC.
**B)** Utilizar um gateway NAT em uma sub-rede pública.
**C)** Utilizar uma instância NAT em uma sub-rede privada.
**D)** Utilizar um endpoint de VPC para o DynamoDB.

## Pergunta 37
Uma empresa de mídia precisa processar e armazenar grandes quantidades de vídeos e imagens de alta resolução. O volume de dados está crescendo rapidamente e a empresa quer garantir que o sistema de armazenamento seja capaz de lidar com picos de demanda e ofereça uma solução de baixo custo para arquivamento de longo prazo. Qual seria a melhor solução de armazenamento para atender a esses requisitos?

**A)** Amazon Elastic File System (Amazon EFS)
**B)** Amazon Relational Database Service (Amazon RDS)
**C)** Amazon Elastic Block Store (Amazon EBS)
**D)** Amazon S3 com a classe de armazenamento S3 Glacier

## Pergunta 38
Uma empresa de comércio eletrônico está utilizando uma aplicação que processa pedidos por meio do Amazon API Gateway e funções AWS Lambda. Os dados dos pedidos são armazenados em um banco de dados Amazon Aurora PostgreSQL. Durante uma recente campanha de vendas, houve um aumento repentino no tráfego, resultando em tempos limite para alguns clientes. Um arquiteto de soluções identificou que o problema foi causado por um grande número de conexões abertas no banco de dados, levando à alta utilização de CPU e memória. O arquiteto de soluções precisa resolver o problema com o mínimo de alterações no aplicativo. Qual solução atenderá a esses requisitos?

**A)** Usar o Amazon RDS Proxy para criar um proxy para o banco de dados. Modificar a função Lambda para usar o endpoint do RDS Proxy em vez do endpoint do banco de dados.
**B)** Migrar os dados do Aurora PostgreSQL para o Amazon DynamoDB usando o AWS Database Migration Service (AWS DMS). Modificar a função Lambda para usar a tabela do DynamoDB.
**C)** Configurar concorrência provisionada para a função Lambda. Modificar o banco de dados para ser um banco de dados global em várias regiões da AWS.
**D)** Criar uma réplica de leitura para o banco de dados em uma região diferente da AWS. Usar parâmetros de string de consulta no API Gateway para direcionar o tráfego para a réplica de leitura.

## Pergunta 39
Uma empresa está preocupada com ataques DDoS em sua aplicação web pública, que utiliza um Application Load Balancer (ALB). O arquiteto de soluções foi incumbido de projetar uma solução que reduza o risco de tais ataques sem causar grande impacto operacional. Qual ação o arquiteto de soluções deve tomar para atender a esse requisito?

**A)** Configurar o Amazon GuardDuty para monitorar o ALB.
**B)** Habilitar o AWS Shield Advanced para prevenir ataques DDoS.
**C)** Configurar o Amazon Macie para prevenir ataques DDoS.
**D)** Adicionar um agente do Amazon Inspector ao ALB.

## Pergunta 40
Uma empresa possui um sistema de pedidos que envia solicitações de clientes para instâncias Amazon EC2. As instâncias EC2 processam os pedidos e armazenam os dados em um banco de dados no Amazon RDS. No entanto, os usuários estão relatando a necessidade de reprocesar pedidos quando ocorre uma falha no sistema. A empresa deseja uma solução mais resiliente, capaz de reprocessar os pedidos automaticamente em caso de falha. O que um arquiteto de soluções deve implementar para atender a esses requisitos?

**A)** Mover as instâncias EC2 para um grupo de dimensionamento automático. Configurar o sistema de pedidos para enviar mensagens para uma fila do Amazon Simple Queue Service (Amazon SQS). Configurar as instâncias EC2 para consumir mensagens da fila e processar os pedidos de forma assíncrona.
**B)** Criar um tópico do Amazon Simple Notification Service (SNS). Criar uma função AWS Lambda e inscrever a função no tópico do SNS. Configurar o sistema de pedidos para enviar mensagens para o tópico do SNS. Enviar comandos para as instâncias EC2 processarem as mensagens usando o AWS Systems Manager Run Command.
**C)** Mover as instâncias EC2 para um grupo de dimensionamento automático atrás de um Balanceador de Carga de Aplicativo (ALB). Atualizar o sistema de pedidos para enviar as solicitações diretamente para o endpoint do ALB, que distribuirá o tráfego entre as instâncias.
**D)** Mover as instâncias EC2 para um grupo de dimensionamento automático. Criar uma regra do Amazon EventBridge para acionar tarefas do Amazon Elastic Container Service (ECS) que processarão os pedidos.

## Pergunta 41
Uma organização que utiliza o AWS Organizations deseja restringir o acesso a certos serviços ou ações em todas as suas contas. Todas as contas estão vinculadas a uma única organização no AWS Organizations. A solução deve ser centralizada, fácil de gerenciar e escalável para manter as permissões de forma consistente. O que um arquiteto de soluções deve fazer para atender a esse requisito?

**A)** Criar funções entre contas (cross-account roles) em cada conta para negar acesso aos serviços ou ações específicos.
**B)** Criar um grupo de segurança para permitir contas específicas e associá-lo a grupos de usuários para controlar o acesso.
**C)** Criar uma política de controle de serviço (SCP) na unidade organizacional raiz para negar acesso aos serviços ou ações específicos em todas as contas da organização.
**D)** Criar uma ACL (Access Control List) para fornecer ou negar acesso aos serviços ou ações desejados.

## Pergunta 42
Uma empresa de comércio eletrônico deseja lançar um site de oferta diária na AWS. Cada dia, um novo produto será destacado, e a empresa precisa lidar com milhões de solicitações a cada hora com latência mínima durante os períodos de pico. Qual solução atenderá a esses requisitos com o menor esforço operacional?

**A)** Implantar o site completo em instâncias Amazon EC2 que são executadas em grupos de Auto Scaling em várias Zonas de Disponibilidade. Adicionar um Balanceador de Carga de Aplicativos (ALB) para distribuir o tráfego do site. Adicionar outro ALB para as APIs de backend. Armazenar os dados no Amazon RDS para MySQL.
**B)** Usar um bucket do Amazon S3 para hospedar o conteúdo estático do site. Implantar uma distribuição do Amazon CloudFront. Configurar o bucket do S3 como origem. Utilizar o Amazon API Gateway e funções AWS Lambda para as APIs de backend. Armazenar os dados no Amazon DynamoDB.
**C)** Migrar a aplicação completa para ser executada em contêineres. Hospedar os contêineres no Amazon Elastic Kubernetes Service (Amazon EKS). Utilizar o Kubernetes Cluster Autoscaler para aumentar e diminuir o número de pods para processar picos de tráfego. Armazenar os dados no Amazon RDS para MySQL.
**D)** Usar o Amazon S3 para hospedar o site completo em diferentes buckets do S3. Adicionar distribuições do Amazon CloudFront. Configurar os buckets do S3 como origens das distribuições. Armazenar os dados de pedidos no Amazon S3.

## Pergunta 43
Um arquiteto de soluções está projetando a arquitetura de uma nova aplicação que será implantada na AWS Cloud. A aplicação será executada em instâncias Amazon EC2 On-Demand e será dimensionada automaticamente em várias Zonas de Disponibilidade, enquanto um Balanceador de Carga de Aplicações (ALB) será responsável pela distribuição de tráfego. A arquitetura precisa garantir o gerenciamento distribuído de dados de sessão para suportar a escalabilidade horizontal. O que o arquiteto de soluções deve fazer para garantir que a arquitetura suporte o gerenciamento distribuído de dados de sessão?

**A)** Utilizar o Session Manager do AWS Systems Manager para gerenciar a sessão.
**B)** Utilizar o Amazon ElastiCache para gerenciar e armazenar dados de sessão.
**C)** Utilizar a operação de API GetSessionToken no AWS Security Token Service (AWS STS) para gerenciar a sessão.
**D)** Utilizar a afinidade de sessão (sessões persistentes) do ALB para gerenciar dados de sessão.

## Pergunta 44
Uma empresa de modelagem de risco financeiro deseja utilizar infraestrutura de computação de alto desempenho (HPC) na AWS para executar seus fluxos de trabalho, que utilizam instâncias Spot do Amazon EC2 e geram milhares de arquivos de saída. Esses arquivos precisam ser armazenados em armazenamento persistente para uso futuro e análise. A empresa busca uma solução de armazenamento que permita a leitura e gravação de dados entre as instâncias EC2 e o armazenamento persistente, além de ser escalável para volumes grandes de dados e de alto desempenho. Qual combinação de serviços AWS atende a esses requisitos?

**A)** Amazon S3 Glacier integrado com o Amazon Elastic Block Store (Amazon EBS)
**B)** Amazon FSx for Lustre integrado com o Amazon S3
**C)** Bucket do Amazon S3 com um endpoint VPC integrado a um volume Amazon Elastic Block Store (Amazon EBS) General Purpose SSD (gp2)
**D)** Amazon FSx for Windows File Server integrado com o Amazon S3

## Pergunta 45
Uma empresa está oferecendo um site dinâmico hospedado em instâncias Amazon EC2, distribuídas atrás de um Application Load Balancer (ALB). A empresa atende a clientes globais e deseja otimizar a experiência para usuários em diferentes partes do mundo, reduzindo a latência de solicitação. Atualmente, a arquitetura está localizada na região us-west-1 e os usuários de outras regiões estão enfrentando latência elevada. No entanto, a empresa não deseja recriar toda a infraestrutura em várias regiões. Como um arquiteto de soluções deve resolver o problema de latência e otimizar a experiência global dos usuários?

**A)** Iniciar uma instância EC2 em cada região adicional e configurar o NGINX para atuar como um servidor de cache para essa região. Colocar todas as instâncias EC2 e o ALB atrás de um conjunto de registros do Amazon Route 53 com uma política de roteamento de geolocalização.
**B)** Criar uma API Amazon API Gateway integrada ao ALB. Configurar a API para usar o tipo de integração HTTP. Configurar um estágio do Amazon API Gateway para habilitar o cache da API com base no cabeçalho de solicitação Accept-Language.
**C)** Substituir a arquitetura existente por um site servido a partir de um bucket Amazon S3. Configurar uma distribuição Amazon CloudFront com o bucket S3 como origem. Definir as configurações de comportamento de cache para basear-se no cabeçalho de solicitação Accept-Language.
**D)** Configurar uma distribuição Amazon CloudFront com o ALB como origem. Definir as configurações de comportamento de cache para basear-se no cabeçalho de solicitação Accept-Language.

## Pergunta 46
Uma empresa executa uma aplicação web global em instâncias Amazon EC2, usando um Application Load Balancer (ALB) e armazenando dados no Amazon Aurora. A empresa precisa de uma solução de recuperação de desastres que suporte até 30 minutos de inatividade e que possa tolerar uma possível perda mínima de dados. No entanto, a solução de DR (Disaster Recovery) não precisa lidar com a carga quando a infraestrutura principal está funcionando corretamente. O que um arquiteto de soluções deve fazer para atender a esses requisitos?

**A)** Implementar a aplicação com os elementos de infraestrutura necessários no lugar. Usar o Amazon Route 53 para configurar failover ativo-passivo. Criar uma réplica Aurora em uma segunda região da AWS.
**B)** Replicar a infraestrutura primária em uma segunda região da AWS. Usar o Amazon Route 53 para configurar failover ativo-ativo. Criar um banco de dados Aurora restaurado a partir do snapshot mais recente.
**C)** Hospedar uma implantação reduzida da aplicação em uma segunda região da AWS. Usar o Amazon Route 53 para configurar failover ativo-ativo. Criar uma réplica Aurora na segunda região.
**D)** Fazer backup dos dados com o AWS Backup. Usar o backup para criar a infraestrutura necessária em uma segunda região da AWS. Usar o Amazon Route 53 para configurar failover ativo-passivo. Criar uma segunda instância primária do Aurora na segunda região.

## Pergunta 47
Uma empresa deseja gerenciar Amazon Machine Images (AMIs). Atualmente, as AMIs são copiadas para a mesma região da AWS onde foram criadas. A empresa precisa projetar uma aplicação que capture chamadas de API da AWS e envie alertas sempre que a operação de API CreateImage do Amazon EC2 for chamada dentro da conta da empresa. Qual solução atenderá a esses requisitos com o MENOR overhead operacional?

**A)** Configurar o AWS CloudTrail com uma notificação do Amazon SNS que ocorre quando os logs atualizados são enviados para o Amazon S3. Usar o Amazon Athena para criar uma nova tabela e consultar CreateImage quando uma chamada de API for detectada.
**B)** Configurar uma fila FIFO do Amazon SQS como destino para os logs do AWS CloudTrail. Criar uma função do AWS Lambda para enviar um alerta para um tópico do Amazon SNS quando uma chamada de API CreateImage for detectada.
**C)** Criar uma função do AWS Lambda para consultar os logs do AWS CloudTrail e enviar um alerta quando uma chamada de API CreateImage for detectada.
**D)** Criar uma regra do Amazon EventBridge (Amazon CloudWatch Events) para a chamada de API CreateImage. Configurar o destino como um tópico do Amazon SNS para enviar um alerta quando uma chamada de API CreateImage for detectada.

## Pergunta 48
Uma empresa de comércio eletrônico deseja otimizar o processamento de seus relatórios financeiros, que são gerados diariamente em grandes volumes e armazenados no Amazon S3. A empresa precisa realizar análises detalhadas desses dados sem precisar gerenciar infraestrutura adicional, buscando minimizar os custos de armazenamento e maximizar a eficiência operacional. Qual solução o arquiteto de soluções deve implementar para atender a esses requisitos?

**A)** Executar uma instância Amazon EC2 com MySQL e armazenar os relatórios em volumes Amazon EBS.
**B)** Usar o Amazon Athena para realizar consultas diretamente no Amazon S3, onde os relatórios financeiros estão armazenados.
**C)** Configurar um cluster Amazon Redshift para armazenar os dados e realizar consultas analíticas.
**D)** Migrar os relatórios para o Amazon RDS MySQL e configurar uma réplica de leitura para consultas analíticas.

## Pergunta 49
Uma empresa possui um aplicativo orientado a eventos que invoca funções AWS Lambda até 800 vezes por minuto, com tempos de execução variáveis. As funções Lambda acessam dados armazenados em um cluster Aurora MySQL na AWS. A empresa está enfrentando tempos limite de conexão à medida que a atividade do usuário aumenta, embora o banco de dados não mostre sinais de sobrecarga e as métricas de CPU, memória e disco estejam baixas. Qual solução resolverá esse problema com o MENOR esforço operacional?

**A)** Usar o Amazon RDS Proxy para criar um proxy. Configurar o cluster de banco de dados como o banco de dados de destino. Configurar as funções Lambda para se conectar ao proxy em vez do cluster de banco de dados diretamente.
**B)** Adicionar uma réplica do Aurora como um nó leitor. Configurar as funções Lambda para se conectar ao endpoint leitor do cluster em vez do endpoint gravador.
**C)** Ajustar o tamanho dos nós do Aurora MySQL para lidar com mais conexões. Configurar lógica de repetição nas funções Lambda para tentativas de conexão ao banco de dados.
**D)** Configurar o Amazon ElastiCache para Redis para armazenar em cache itens comumente lidos do banco de dados. Configurar as funções Lambda para se conectar ao ElastiCache para leituras.

## Pergunta 50
Uma empresa está migrando sua aplicação conteinerizada local para a AWS. A aplicação precisa ser implantada para milhares de usuários e deve operar em uma arquitetura altamente disponível, sem a necessidade de gerenciamento direto da infraestrutura. O objetivo da empresa é minimizar a sobrecarga operacional e garantir que a aplicação escale automaticamente conforme a demanda dos usuários. Qual solução atenderá melhor a esses requisitos?

**A)** Armazenar imagens de contêiner no repositório Amazon Elastic Container Registry (Amazon ECR). Utilizar um cluster do Amazon Elastic Container Service (Amazon ECS) com o tipo de lançamento Amazon EC2 para executar os contêineres. Usar o rastreamento de destino para dimensionar automaticamente com base na demanda.
**B)** Armazenar imagens de contêiner no repositório Amazon Elastic Container Registry (Amazon ECR). Utilizar um cluster do Amazon Elastic Container Service (Amazon ECS) com o tipo de lançamento AWS Fargate para executar os contêineres. Usar o rastreamento de destino para dimensionar automaticamente com base na demanda.
**C)** Armazenar imagens de contêiner em um repositório que é executado em uma instância Amazon EC2. Executar os contêineres em instâncias EC2 distribuídas em várias Zonas de Disponibilidade. Monitorar a utilização média da CPU no Amazon CloudWatch. Iniciar novas instâncias EC2 conforme necessário.
**D)** Criar uma Amazon Machine Image (AMI) do Amazon EC2 que contenha a imagem do contêiner. Iniciar instâncias EC2 em um grupo de dimensionamento automático distribuído em várias Zonas de Disponibilidade. Usar um alarme do Amazon CloudWatch para dimensionar as instâncias EC2 quando o limite de utilização média da CPU for ultrapassado.

## Pergunta 51
Uma startup está construindo um sistema de backup de dados na AWS para armazenar 50 TB de dados que não são acessados com frequência. A startup tem um orçamento limitado e precisa de uma solução que minimize os custos de armazenamento. No entanto, os dados precisam estar disponíveis para recuperação dentro de algumas horas, se necessário. Qual solução de armazenamento atenderá melhor a esses requisitos de custo?

**A)** Armazenar os dados no Amazon S3 Glacier Deep Archive.
**B)** Armazenar os dados no Amazon S3 Standard.
**C)** Armazenar os dados no Amazon EFS Standard.
**D)** Armazenar os dados no Amazon S3 Glacier.

## Pergunta 52
Um arquiteto de soluções está criando uma nova distribuição do Amazon CloudFront para uma aplicação que lida com informações sensíveis fornecidas pelos usuários. A aplicação já utiliza HTTPS, mas precisa de uma camada adicional de segurança. As informações sensíveis devem ser protegidas ao longo de toda a cadeia de processamento e o acesso deve ser restrito a determinadas aplicações. Qual ação o arquiteto de soluções deve tomar? (Selecione três.)

**A)** Configurar cookies assinados do CloudFront para controlar o acesso baseado em sessões dos usuários.
**B)** Configurar URLs assinadas do CloudFront para restringir o acesso ao conteúdo servido pela distribuição, garantindo que apenas aplicações autorizadas possam acessar os dados.
**C)** Implementar AWS WAF para criar regras que bloqueiem ou permitam o acesso a solicitações específicas, protegendo a aplicação contra ataques e acessos não autorizados.
**D)** Garantir que a aplicação utilize criptografia em repouso com AWS KMS para proteger os dados sensíveis armazenados, complementando a segurança em trânsito fornecida pelo HTTPS.
**E)** Habilitar logs de acesso no Amazon CloudFront para monitorar solicitações e auditar acessos aos dados sensíveis.
**F)** Configurar o CloudFront para usar apenas HTTPS na política de protocolo do visualizador, garantindo que todo o tráfego entre o cliente e o CloudFront seja criptografado.

## Pergunta 53
Uma empresa de comércio eletrônico em rápido crescimento está operando suas cargas de trabalho em uma única Região da AWS. Um arquiteto de soluções foi solicitado a criar uma estratégia de recuperação de desastres (DR) que inclua uma Região AWS adicional. A empresa deseja que o banco de dados esteja continuamente atualizado na Região de DR com a menor latência possível. A infraestrutura restante na Região de DR deve estar em um estado de capacidade mínima e ser capaz de escalar automaticamente conforme a demanda. Qual solução atenderá a esses requisitos com o menor objetivo de tempo de recuperação (RTO)?

**A)** Utilizar uma instância de banco de dados Amazon RDS Multi-AZ com uma implantação de "pilot light".
**B)** Utilizar uma instância de banco de dados Amazon RDS Multi-AZ com uma implantação de "warm standby".
**C)** Utilizar um banco de dados global Amazon Aurora com uma implantação de "pilot light".
**D)** Utilizar um banco de dados global Amazon Aurora com uma implantação de "warm standby".

## Pergunta 54
Uma empresa está enfrentando problemas de desempenho em sua aplicação stateful executada em instâncias Amazon EC2 da família M5, que são utilizadas para processar tarefas em memória. A infraestrutura foi implantada com AWS CloudFormation, e à medida que o tráfego aumentou, os usuários começaram a relatar lentidão. O arquiteto de soluções precisa otimizar o desempenho da aplicação de forma operacionalmente eficiente, garantindo que os problemas de latência sejam resolvidos. Qual solução resolverá esses problemas da maneira MAIS operacionalmente eficiente?

**A)** Modificar os modelos do AWS CloudFormation para executar as instâncias EC2 em um grupo de Auto Scaling. Aumentar manualmente a capacidade desejada e a capacidade máxima do grupo de Auto Scaling quando necessário.
**B)** Substituir as instâncias EC2 por instâncias T3 que são executadas em um grupo de Auto Scaling. Fazer as alterações usando o Console de Gerenciamento da AWS.
**C)** Modificar os modelos do AWS CloudFormation. Substituir as instâncias EC2 por instâncias R5. Utilizar as métricas de memória EC2 integradas do Amazon CloudWatch para monitorar o desempenho da aplicação para o planejamento futuro de capacidade.
**D)** Modificar os modelos do AWS CloudFormation. Substituir as instâncias EC2 por instâncias R5. Implantar o agente do Amazon CloudWatch nas instâncias EC2 para gerar métricas personalizadas de latência da aplicação para o planejamento futuro de capacidade.

## Pergunta 55
Uma empresa de mídia hospeda uma aplicação baseada em navegador na AWS. Os usuários da aplicação consomem uma grande quantidade de vídeos e imagens armazenados no Amazon S3. Esse conteúdo é o mesmo para todos os usuários, e a aplicação está crescendo rapidamente, com milhões de usuários em todo o mundo acessando esses arquivos de mídia. A empresa deseja garantir que os arquivos sejam entregues de forma eficiente, reduzindo a carga na origem e otimizando o custo. Qual é a solução mais eficaz em termos de custo para atender a esses requisitos?

**A)** Implantar uma instância Amazon ElastiCache for Redis na frente dos servidores web.
**B)** Implantar um AWS Global Accelerator na frente dos servidores web.
**C)** Implantar uma instância Amazon ElastiCache for Memcached na frente dos servidores web.
**D)** Implantar uma distribuição web Amazon CloudFront na frente do bucket do S3.

## Pergunta 56
Uma empresa precisa migrar 20 TB de dados de seu centro de dados para a AWS Cloud dentro de 30 dias. A largura de banda da rede é limitada a 15 Mbps e a empresa não pode utilizar mais de 70% dessa capacidade para a migração. Qual é a solução mais eficiente para realizar essa migração dentro do prazo e sem exceder o limite de utilização da rede?

**A)** Utilizar a Amazon S3 Transfer Acceleration para acelerar a transferência de dados diretamente para o Amazon S3.
**B)** Utilizar o AWS DataSync para automatizar e acelerar a transferência de dados pela rede.
**C)** Utilizar uma conexão VPN segura para transferir os dados diretamente pela rede.
**D)** Utilizar o AWS Snowball para transferir fisicamente os dados usando dispositivos de armazenamento dedicados da AWS.

## Pergunta 57
Uma empresa está executando uma aplicação web em instâncias Amazon EC2 atrás de um Application Load Balancer (ALB). Recentemente, a empresa implementou uma nova política de segurança que exige que o acesso à aplicação seja restrito a usuários de um único país. Qual solução atenderá a esse requisito de forma eficiente?

**A)** Configurar uma ACL (Access Control List) de rede na sub-rede que contém as instâncias EC2 para bloquear IPs fora do país desejado.
**B)** Configurar o grupo de segurança das instâncias EC2 para permitir somente conexões de IPs do país autorizado.
**C)** Configurar o grupo de segurança associado ao Application Load Balancer para permitir apenas o tráfego proveniente do país autorizado.
**D)** Configurar o AWS WAF (Web Application Firewall) no Application Load Balancer para criar regras de bloqueio ou permissão baseadas em geolocalização, restringindo o acesso apenas aos usuários do país autorizado.

## Pergunta 58
Uma empresa utiliza um aplicativo legado que gera dados no formato CSV e armazena esses dados no Amazon S3. A empresa está implementando um novo aplicativo comercial (COTS) que realiza consultas SQL complexas sobre dados armazenados no Amazon Redshift e no Amazon S3. No entanto, o aplicativo COTS não consegue processar arquivos CSV diretamente. A empresa precisa de uma solução para que o aplicativo COTS possa utilizar os dados CSV, sem modificar o aplicativo legado e com o mínimo de overhead operacional. Qual solução atenderá a esses requisitos com o mínimo de overhead operacional?

**A)** Criar um job de extração, transformação e carga (ETL) no AWS Glue que é executado em um cronograma. Configurar o job para processar os arquivos CSV e armazenar os dados processados diretamente no Amazon Redshift.
**B)** Utilizar o Amazon EventBridge para iniciar um cluster Amazon EMR em um cronograma semanal. Configurar o cluster EMR para executar um job de ETL que processa os arquivos CSV e armazena os dados processados em uma tabela no Amazon Redshift.
**C)** Criar uma função AWS Lambda acionada por eventos do Amazon S3 e uma tabela no Amazon DynamoDB. Configurar a função Lambda para executar um job de ETL que processa os arquivos CSV e armazena os dados processados na tabela DynamoDB para consultas posteriores.
**D)** Desenvolver um script em Python que é executado em instâncias do Amazon EC2 para converter os arquivos CSV em arquivos SQL. Agendar a execução do script para armazenar os arquivos de saída no Amazon S3 para posterior consulta.

## Pergunta 59
Uma empresa possui uma aplicação web de três camadas implantada na AWS. Os servidores web estão em uma sub-rede pública, enquanto os servidores de aplicação e banco de dados estão em sub-redes privadas na mesma VPC. A empresa utiliza um appliance de firewall virtual de terceiros, adquirido no AWS Marketplace, implantado em uma VPC de inspeção. O appliance está configurado para inspecionar o tráfego de pacotes. Um arquiteto de soluções precisa integrar o appliance de firewall de modo que todo o tráfego da aplicação seja inspecionado antes de atingir o servidor web. Qual é a solução com o menor overhead operacional que atenderá a esses requisitos?

**A)** Implantar um Transit Gateway na VPC de inspeção e configurar tabelas de rotas para rotear os pacotes de entrada através do Transit Gateway para o appliance de firewall.
**B)** Criar um Network Load Balancer (NLB) na sub-rede pública da VPC da aplicação para rotear o tráfego para o appliance de firewall para inspeção de pacotes.
**C)** Implantar um Gateway Load Balancer (GWLB) na VPC de inspeção. Criar um endpoint do Gateway Load Balancer para receber os pacotes de entrada e encaminhar o tráfego diretamente para o appliance de firewall para inspeção.
**D)** Criar um Application Load Balancer (ALB) na sub-rede pública da VPC da aplicação para rotear o tráfego para o appliance de firewall para inspeção de pacotes.

## Pergunta 60
Uma empresa deseja migrar seu banco de dados MySQL de suas instalações para a AWS. Recentemente, a empresa enfrentou uma interrupção no banco de dados, impactando significativamente o negócio. A empresa agora procura uma solução de banco de dados na AWS que ofereça alta disponibilidade e armazene transações em pelo menos dois nós, garantindo recuperação rápida e minimizando a perda de dados. Qual seria a melhor solução para atender a esses requisitos?

**A)** Amazon RDS MySQL com réplica de leitura em uma Região diferente
**B)** Criar uma instância RDS com replicação síncrona para três nós em três Zonas de Disponibilidade
**C)** Criar uma instância de banco de dados em Amazon EC2 com MySQL e usar um AWS Lambda para replicação personalizada
**D)** Amazon RDS MySQL com funcionalidade Multi-AZ ativada

## Pergunta 61
Uma empresa armazena os arquivos de log de sua aplicação em um bucket do Amazon S3 no formato JSON. Eles precisam consultar os logs periodicamente com consultas simples e sob demanda. Um arquiteto de soluções precisa propor uma solução que cause o menor impacto na arquitetura atual e ofereça o mínimo de sobrecarga operacional. Qual abordagem deve ser utilizada?

**A)** Use o Amazon Redshift para carregar todo o conteúdo em um único local e execute as consultas SQL conforme necessário.
**B)** Use o AWS Glue para catalogar os logs. Utilize um cluster Apache Spark transitório no Amazon EMR para executar as consultas SQL conforme necessário.
**C)** Use o Amazon Athena diretamente com o Amazon S3 para executar as consultas conforme necessário.
**D)** Use o Amazon CloudWatch Logs para armazenar os logs. Execute consultas SQL conforme necessário a partir do console do Amazon CloudWatch.

## Pergunta 62
Uma empresa está construindo uma solução de computação de alto desempenho (HPC) na AWS para realizar simulações científicas complexas. O grupo de instâncias Amazon EC2 precisa ter a menor latência possível para comunicação entre si. Além disso, as instâncias devem compartilhar um volume de armazenamento com alto desempenho e latência consistente para garantir o processamento eficiente dos dados. Qual é a solução ideal para atender a esses requisitos?

**A)** Use um grupo de colocação de cluster (placement group). Anexe um volume Amazon EBS SSD com IOPS provisionado a todas as instâncias usando o EBS Multi-Attach.
**B)** Use um grupo de colocação (placement group) de spread. Anexe um único volume Amazon EBS SSD com IOPS provisionado a todas as instâncias usando o EBS Multi-Attach.
**C)** Use um grupo de colocação (placement group) de partição. Crie sistemas de arquivos compartilhados entre as instâncias usando o Amazon EFS.
**D)** Use um grupo de colocação de cluster (placement group). Crie sistemas de arquivos compartilhados usando o Amazon EFS.

## Pergunta 63
Uma empresa de telemarketing está projetando a funcionalidade do seu centro de atendimento ao cliente na AWS. A empresa precisa de uma solução que forneça reconhecimento de vários falantes durante as chamadas e gere arquivos de transcrição. Além disso, a empresa deseja consultar os arquivos de transcrição para analisar os padrões de negócios e armazenar esses arquivos por 7 anos para fins de auditoria. Qual solução atenderá a esses requisitos?

**A)** Usar o Amazon Rekognition para reconhecimento de vários falantes, armazenar os arquivos de transcrição no Amazon S3 e utilizar o Amazon Textract para análise dos arquivos.
**B)** Usar o Amazon Transcribe para reconhecimento de vários falantes e geração de transcrições. Armazenar os arquivos de transcrição no Amazon S3 e utilizar o Amazon Athena para consultas e análise dos dados.
**C)** Usar o Amazon Translate para reconhecimento de vários falantes, armazenar os arquivos de transcrição no Amazon Redshift e utilizar consultas SQL para análise dos arquivos.
**D)** Usar o Amazon Rekognition para reconhecimento de vários falantes, armazenar os arquivos de transcrição no Amazon S3 e utilizar modelos personalizados de machine learning para análise dos arquivos.

## Pergunta 64
Uma empresa está lançando um novo aplicativo implantado em um cluster do Amazon Elastic Container Service (Amazon ECS) utilizando o tipo de execução Fargate para suas tarefas. A empresa espera um alto tráfego no lançamento do aplicativo e está monitorando o uso de CPU e memória. No entanto, também deseja otimizar custos, garantindo que a escalabilidade se ajuste conforme a demanda diminui. Qual estratégia o arquiteto de soluções deve recomendar para atender a esses requisitos?

**A)** Utilizar o AWS Application Auto Scaling com políticas de rastreamento de destino para escalar automaticamente quando violações de métricas do ECS acionam um alarme do Amazon CloudWatch.
**B)** Utilizar uma função AWS Lambda para escalar o Amazon ECS com base em violações de métricas que acionam um alarme do Amazon CloudWatch.
**C)** Utilizar o Amazon EC2 Auto Scaling com políticas de escalonamento simples para escalar quando violações de métricas do ECS acionam um alarme do Amazon CloudWatch.
**D)** Utilizar o Amazon EC2 Auto Scaling para escalar em determinados períodos com base em padrões de tráfego anteriores.

## Pergunta 65
Uma empresa está projetando uma plataforma de comunicação em nuvem baseada em APIs. A aplicação está hospedada em instâncias Amazon EC2 por trás de um Network Load Balancer (NLB), e o acesso é fornecido a usuários externos através do Amazon API Gateway. A empresa deseja proteger a plataforma contra explorações web, como injeção de SQL, e mitigar grandes ataques DDoS. Qual combinação de soluções oferece a MAIOR proteção? (Selecione duas.)

**A)** Usar o AWS WAF para proteger o Amazon API Gateway.
**B)** Usar o AWS Shield Standard com o Amazon API Gateway.
**C)** Usar o AWS Shield Advanced com o Network Load Balancer (NLB).
**D)** Usar o AWS WAF para proteger o Network Load Balancer (NLB).
**E)** Usar o Amazon GuardDuty com o AWS Shield Standard.
