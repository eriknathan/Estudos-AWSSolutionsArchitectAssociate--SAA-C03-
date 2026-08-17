## Pergunta 1
Uma empresa de processamento de transações realiza trabalhos em lote semanais que são executados em instâncias Amazon EC2 dentro de um grupo de Auto Scaling. A utilização de CPU durante esses trabalhos sempre atinge pelo menos 60%. A empresa deseja provisionar capacidade adicional 30 minutos antes do início dos trabalhos, mas atualmente a equipe modifica manualmente os parâmetros do Auto Scaling. A empresa quer automatizar esse processo com o mínimo de sobrecarga operacional. Qual solução atenderá a esses requisitos?

**A)** Criar uma política de dimensionamento dinâmico para o Auto Scaling baseado na métrica de utilização de CPU em 60%.
**B)** Criar uma política de dimensionamento agendado para o Auto Scaling. Definir a capacidade mínima, máxima e desejada e agendar a execução semanalmente, iniciando 30 minutos antes dos trabalhos em lote.
**C)** Criar um evento no Amazon EventBridge para invocar uma função Lambda quando a utilização de CPU atingir 60% e aumentar a capacidade do Auto Scaling em 20%.
**D)** Criar uma política de dimensionamento preditivo para o Auto Scaling. Configurar para escalar com base em previsões de utilização de CPU com um valor alvo de 60% e pré-lançar instâncias 30 minutos antes dos trabalhos.

## Pergunta 2
Uma empresa está desenvolvendo um novo microsserviço que será acessado por clientes por meio de um endpoint HTTPS. O microsserviço será implementado em uma função AWS Lambda escrita em Go 1.x, e a empresa deseja utilizar AWS Identity and Access Management (IAM) para autenticar as chamadas ao microsserviço. O arquiteto de soluções deve projetar uma solução que seja operacionalmente eficiente para implantar essa função Lambda e autenticar os clientes. Qual solução atenderá a esses requisitos de maneira mais eficiente?

**A)** Criar uma distribuição Amazon CloudFront. Implementar a função usando Lambda@Edge. Integrar a lógica de autenticação IAM diretamente na função Lambda@Edge.
**B)** Criar uma URL de função Lambda para a função. Configurar a autenticação AWS_IAM para controlar o acesso direto à função Lambda.
**C)** Criar uma distribuição Amazon CloudFront. Implementar a função usando CloudFront Functions. Configurar a autenticação AWS_IAM para controlar o acesso.
**D)** Criar uma API REST no Amazon API Gateway. Configurar o método para invocar a função Lambda. Ativar a autenticação IAM na API para controlar o acesso ao endpoint HTTPS.

## Pergunta 3
Uma empresa de análise de dados está desenvolvendo um sistema de processamento de dados em tempo real na AWS. O sistema precisa processar dados de milhares de sensores de IoT e armazenar os resultados para análise posterior. A solução deve ser altamente escalável e otimizada para ingestão e processamento contínuo de dados. Qual arquitetura o arquiteto de soluções deve recomendar para atender a esses requisitos?

**A)** Use Amazon S3 para armazenar os dados dos sensores e processe-os em lote usando Amazon EMR.
**B)** Use Amazon Kinesis Data Firehose para ingerir os dados diretamente no Amazon RDS. Processe os dados com AWS Glue.
**C)** Use Amazon Kinesis Data Streams para ingerir os dados dos sensores. Processe os dados em tempo real usando AWS Lambda e armazene os resultados no Amazon S3 para análise.
**D)** Use Amazon SQS para ingerir os dados e processe-os em instâncias Amazon EC2. Armazene os resultados no Amazon RDS.

## Pergunta 4
Uma empresa executa uma aplicação em instâncias Amazon EC2 atrás de um Application Load Balancer (ALB). As instâncias estão configuradas em um grupo de Auto Scaling que opera em várias Zonas de Disponibilidade. No primeiro dia de cada mês, à meia-noite, a aplicação executa um lote de cálculos financeiros, resultando em uma utilização de CPU de 100% nas instâncias EC2, o que causa lentidão significativa e afeta a aplicação. O que o arquiteto de soluções deve recomendar para garantir que a aplicação consiga lidar com a carga e evitar tempo de inatividade?

**A)** Configurar uma política de dimensionamento simples do EC2 Auto Scaling com base na utilização da CPU.
**B)** Configurar o Amazon ElastiCache para remover parte da carga de trabalho das instâncias EC2.
**C)** Configurar uma distribuição do Amazon CloudFront na frente do ALB.
**D)** Configurar uma política de dimensionamento agendado do EC2 Auto Scaling com base no cronograma mensal.

## Pergunta 5
Uma empresa está planejando migrar um aplicativo comercial pronto para uso (COTS) de seu data center local para a AWS. O aplicativo possui um modelo de licenciamento baseado em sockets e núcleos, com requisitos previsíveis de capacidade e alta disponibilidade. A empresa deseja reutilizar suas licenças de software existentes, adquiridas recentemente. Qual é a opção de preços do Amazon EC2 mais econômica e compatível com esses requisitos?

**A)** Instâncias Reservadas Dedicadas
**B)** Hosts sob Demanda Dedicados
**C)** Hosts Reservados Dedicados
**D)** Instâncias sob Demanda Dedicadas

## Pergunta 6
Uma empresa de e-commerce está migrando seu aplicativo de processamento de pedidos para a AWS. O aplicativo utiliza um banco de dados Amazon RDS MySQL. Para garantir alta disponibilidade e evitar interrupções em caso de falhas de hardware, o arquiteto de soluções deve projetar a arquitetura do banco de dados para suportar recuperação rápida de falhas e alta durabilidade. Qual solução o arquiteto de soluções deve implementar?

**A)** Configure o Amazon RDS com Multi-AZ habilitado para replicar automaticamente os dados em uma instância standby em uma segunda Zona de Disponibilidade (AZ).
**B)** Use o Amazon RDS com réplicas de leitura em diferentes Zonas de Disponibilidade para garantir alta disponibilidade.
**C)** Implemente o Amazon RDS em uma única Zona de Disponibilidade (AZ) e configure backups automáticos.
**D)** Implemente o Amazon Aurora em uma única Zona de Disponibilidade (AZ) com réplicas de leitura.

## Pergunta 7
Uma empresa está migrando sua carga de trabalho local para a AWS Cloud. Ela já utiliza instâncias Amazon EC2 e instâncias Amazon RDS para bancos de dados. A empresa deseja que essas instâncias sejam automaticamente iniciadas e encerradas fora do horário comercial para reduzir custos. A solução deve ser simples de manter e minimizar os custos operacionais. Qual solução atende a esses requisitos?

**A)** Iniciar outra instância EC2 dedicada. Configurar um cronograma crontab para executar scripts shell que iniciarão e encerrarão as instâncias EC2 existentes e instâncias de banco de dados em um cronograma.
**B)** Explorar o AWS Marketplace em busca de soluções de parceiros que iniciarão e encerrarão automaticamente as instâncias EC2 e instâncias de banco de dados em um cronograma.
**C)** Criar uma função AWS Lambda que iniciará e encerrará as instâncias EC2 e instâncias de banco de dados. Configurar o Amazon EventBridge para invocar a função Lambda em um cronograma.
**D)** Dimensionar as instâncias EC2 usando redimensionamento elástico. Dimensionar as instâncias de banco de dados para zero fora do horário comercial.

## Pergunta 8
Uma empresa possui um serviço de streaming baseado em assinaturas, com usuários em diversas regiões. Atualmente, a aplicação está configurada em uma única Região da AWS, utilizando instâncias EC2 em grupos de Auto Scaling e um cluster de banco de dados Amazon Aurora Multi-AZ. A empresa deseja expandir globalmente, garantindo alta disponibilidade, baixa latência e recuperação rápida em caso de falhas, com o mínimo de interrupção no serviço. Qual solução deve ser implementada para suportar essa expansão global?

**A)** Configure a aplicação para rodar em uma segunda Região e utilize o AWS Database Migration Service (AWS DMS) para replicar o banco de dados principal entre Regiões. Use verificações de integridade no Amazon Route 53 para ativar o failover.
**B)** Implante a camada web e de aplicativos em uma segunda Região e crie uma Réplica Aurora PostgreSQL na segunda Região. Use verificações de integridade do Amazon Route 53 com roteamento de failover para a segunda Região. Promova a réplica para primária, se necessário.
**C)** Implante a camada web e de aplicativos em uma segunda Região. Use o banco de dados global Amazon Aurora, que permite a replicação entre Regiões, para garantir que o banco de dados esteja sincronizado em ambas as Regiões. Configure o Amazon Route 53 com verificações de integridade e política de roteamento de failover para direcionar o tráfego à segunda Região em caso de falha.
**D)** Estenda os grupos de Auto Scaling para incluir instâncias em Zones de Disponibilidade em uma segunda Região. Configure um banco de dados global Aurora com réplicas entre Regiões. Use o Amazon Route 53 com política de roteamento de failover para direcionar o tráfego à Região secundária.

## Pergunta 9
Um arquiteto de soluções deseja implementar um controle de segurança que garanta que todos os novos usuários da conta AWS atendam a requisitos específicos de complexidade de senha, como comprimento mínimo e uso de caracteres especiais. Considerando que a rotação periódica obrigatória de senhas não é suportada nativamente pelo IAM, qual é a abordagem mais eficiente para garantir esses requisitos em toda a conta AWS?

**A)** Definir uma política de senha global para toda a conta AWS, configurando requisitos de complexidade, comprimento mínimo e uso de caracteres especiais para todas as senhas dos usuários IAM.
**B)** Definir uma política de senha individual para cada usuário IAM na conta AWS, configurando manualmente os requisitos de complexidade para cada um.
**C)** Utilizar um software de fornecedor terceirizado para impor requisitos de senha e gerenciar a complexidade e rotação das senhas dos usuários IAM.
**D)** Criar uma regra no Amazon CloudWatch que monitore o evento de criação de novos usuários (Create_newuser) e automaticamente defina senhas que atendam aos requisitos de complexidade e rotação.

## Pergunta 10
Uma empresa armazena grandes volumes de dados no Amazon S3 Standard, mas percebeu que 75% dos dados são raramente acessados após os primeiros 30 dias. A empresa precisa garantir que todos os dados permaneçam imediatamente acessíveis, com a mesma alta disponibilidade e resiliência, mas deseja reduzir os custos de armazenamento. Qual solução de armazenamento atenderá melhor a esses requisitos?

**A)** Mover os objetos de dados para o S3 One Zone-Infrequent Access (S3 One Zone-IA) após 30 dias.
**B)** Mover os objetos de dados para o S3 Standard-Infrequent Access (S3 Standard-IA) após 30 dias.
**C)** Mover os objetos de dados para o S3 One Zone-Infrequent Access (S3 One Zone-IA) imediatamente.
**D)** Mover os objetos de dados para o S3 Glacier Deep Archive após 30 dias.

## Pergunta 11
Uma empresa está hospedando uma aplicação web estática em um bucket do Amazon S3. A aplicação utiliza o Amazon Cognito como provedor de identidade para autenticar os usuários e retornar um JSON Web Token (JWT) que concede acesso a recursos protegidos armazenados em outro bucket do S3. Após a implantação, os usuários relatam que estão recebendo erros ao tentar acessar o conteúdo protegido, mesmo após a autenticação. O arquiteto de soluções deve garantir que os usuários possam acessar o conteúdo protegido com as permissões adequadas. Qual solução deve ser implementada para resolver esse problema?

**A)** Atualizar o pool do Amazon Cognito para usar mapeamentos de atributos personalizados e conceder permissões adequadas diretamente via atributos.
**B)** Atualizar a ACL (Access Control List) do bucket do S3 para permitir que a aplicação acesse o conteúdo protegido.
**C)** Atualizar o pool de identidades do Amazon Cognito para que ele assuma a função IAM apropriada que possua permissões para acessar o conteúdo protegido no bucket do S3.
**D)** Reimplantar a aplicação no Amazon S3 para evitar problemas relacionados à consistência eventual nas leituras do bucket do S3.

## Pergunta 12
Um arquiteto de soluções precisa migrar uma aplicação web hospedada em servidores Windows Internet Information Services (IIS) para a AWS. A aplicação atualmente depende de um compartilhamento de arquivos que está hospedado em um NAS (Network Attached Storage) na infraestrutura local. O arquiteto de soluções planeja migrar os servidores IIS para instâncias do Amazon EC2 em múltiplas Zonas de Disponibilidade e conectá-los a um Elastic Load Balancer. O arquiteto também precisa garantir uma solução resiliente e durável para substituir o compartilhamento de arquivos. Qual é a solução MAIS adequada para substituir o NAS local?

**A)** Migrar o compartilhamento de arquivos para o AWS Storage Gateway.
**B)** Migrar o compartilhamento de arquivos para o Amazon RDS.
**C)** Migrar o compartilhamento de arquivos para o Amazon Elastic File System (Amazon EFS).
**D)** Migrar o compartilhamento de arquivos para o Amazon FSx for Windows File Server.

## Pergunta 13
Uma empresa de comércio eletrônico está enfrentando um aumento significativo no tráfego de usuários. Sua aplicação web de dois níveis, executada em instâncias Amazon EC2, consiste em uma camada web e uma camada de banco de dados. Com o aumento do tráfego, a empresa está enfrentando atrasos no envio de e-mails de marketing e confirmação de pedidos. A empresa deseja minimizar a complexidade da resolução de problemas e reduzir a sobrecarga operacional relacionada ao envio de e-mails. Qual a melhor solução para atender a esses requisitos?

**A)** Criar uma camada de aplicação separada usando instâncias EC2 dedicadas ao processamento de e-mails. Colocar as instâncias em um grupo de dimensionamento automático.
**B)** Criar uma camada de aplicação separada usando instâncias EC2 dedicadas ao processamento de e-mails.
**C)** Configurar a instância web para enviar e-mails por meio do Amazon Simple Notification Service (Amazon SNS).
**D)** Configurar a instância web para enviar e-mails por meio do Amazon Simple Email Service (Amazon SES).

## Pergunta 14
Uma empresa está executando uma aplicação crítica em instâncias Amazon EC2 atrás de um Application Load Balancer. As instâncias EC2 operam em um grupo de Auto Scaling e acessam uma instância de banco de dados Amazon RDS. O design atual está todo localizado em uma única Zona de Disponibilidade, o que representa um risco para a disponibilidade. Um arquiteto de soluções deve atualizar o design para aumentar a disponibilidade da aplicação, utilizando uma segunda Zona de Disponibilidade. Qual é a melhor solução para tornar a aplicação altamente disponível?

**A)** Provisionar duas sub-redes que se estendem por ambas as Zonas de Disponibilidade. Configurar o grupo de Auto Scaling para distribuir as instâncias EC2 em ambas as Zonas de Disponibilidade. Configurar a instância de banco de dados com conexões para cada rede.
**B)** Provisionar uma sub-rede em cada Zona de Disponibilidade. Configurar o grupo de Auto Scaling para distribuir as instâncias EC2 em ambas as Zonas de Disponibilidade. Configurar a instância de banco de dados com conexões para cada rede.
**C)** Provisionar uma sub-rede que se estende por ambas as Zonas de Disponibilidade. Configurar o grupo de Auto Scaling para distribuir as instâncias EC2 em ambas as Zonas de Disponibilidade. Configurar a instância de banco de dados para implantação em várias Zonas de Disponibilidade (Multi-AZ).
**D)** Provisionar uma sub-rede em cada Zona de Disponibilidade. Configurar o grupo de Auto Scaling para distribuir as instâncias EC2 em ambas as Zonas de Disponibilidade. Configurar a instância de banco de dados para implantação em várias Zonas de Disponibilidade (Multi-AZ).

## Pergunta 15
Uma empresa está desenvolvendo um aplicativo móvel para expandir seu alcance para milhões de usuários. A empresa precisa fornecer acesso seguro ao seu conteúdo multimídia para usuários autorizados em dispositivos móveis. Qual é a melhor solução para garantir que o conteúdo seja transmitido de forma segura e eficiente?

**A)** Usar o Amazon CloudFront. Fornecer URLs assinadas para transmitir conteúdo.
**B)** Publicar conteúdo em um bucket público do Amazon S3. Usar chaves do AWS Key Management Service (AWS KMS) para transmitir conteúdo.
**C)** Configurar o AWS Client VPN entre o aplicativo móvel e o ambiente da AWS para transmitir conteúdo.
**D)** Configurar uma VPN IPsec entre o aplicativo móvel e o ambiente da AWS para transmitir conteúdo.

## Pergunta 16
Uma empresa executa uma aplicação interna baseada em navegador, hospedada em instâncias Amazon EC2 atrás de um Application Load Balancer (ALB). As instâncias estão em um grupo de Auto Scaling que escala automaticamente de 2 para 20 instâncias durante o horário comercial. No entanto, os funcionários reclamam que a aplicação é lenta no início do dia, até que o Auto Scaling atinja 20 instâncias por volta do meio da manhã. O arquiteto de soluções precisa garantir que a aplicação funcione bem desde o início do dia, mantendo os custos sob controle. Qual é a melhor maneira de ajustar a escalabilidade para resolver esse problema?

**A)** Implementar uma ação agendada que define a capacidade mínima e máxima como 20 pouco antes do horário de abertura do escritório.
**B)** Implementar uma ação agendada que define a capacidade desejada como 20 pouco antes do horário de abertura do escritório.
**C)** Implementar uma ação de rastreamento de destino (target tracking) acionada por um limite de CPU mais baixo e diminuir o período de carência (cooldown).
**D)** Implementar uma ação de escalonamento por etapas (step scaling) acionada por um limite de CPU mais baixo e diminuir o período de carência.

## Pergunta 17
Uma empresa migrou recentemente todo o seu ambiente de TI para a AWS Cloud. A equipe de TI identificou que alguns usuários estão provisionando instâncias Amazon EC2 com capacidade excessiva e alterando as regras de grupos de segurança sem seguir os procedimentos de controle de mudanças. O arquiteto de soluções precisa projetar uma estratégia para rastrear e auditar essas alterações no ambiente AWS e garantir conformidade com as políticas da empresa. Quais ações o arquiteto de soluções deve tomar para atender a esses requisitos? (Selecione duas.)

**A)** Restaurar configurações de recursos anteriores com um modelo do AWS CloudFormation.
**B)** Habilitar o AWS Trusted Advisor e consultar o painel de segurança.
**C)** Habilitar o AWS Config e criar regras para auditoria e conformidade.
**D)** Usar políticas de ciclo de vida de dados para as instâncias Amazon EC2.
**E)** Habilitar o AWS CloudTrail e usá-lo para auditoria.

## Pergunta 18
Uma empresa está usando a AWS para projetar uma aplicação web que processará cotações de seguro. Os usuários solicitarão cotações por meio da aplicação. As cotações devem ser separadas por tipo, devem ser respondidas dentro de 24 horas e não devem se perder. A solução deve maximizar a eficiência operacional e minimizar a manutenção. Qual solução atende a esses requisitos?

**A)** Criar vários fluxos de entrega do Amazon Kinesis Data Firehose com base no tipo de cotação para entregar fluxos de dados a um cluster do Amazon Elasticsearch Service (Amazon ES). Configurar a aplicação para enviar mensagens para o fluxo de entrega apropriado. Configurar cada grupo de servidores de aplicação backend para buscar as mensagens do Amazon ES e processá-las conforme necessário.
**B)** Criar vários fluxos de dados do Amazon Kinesis com base no tipo de cotação. Configurar a aplicação web para enviar mensagens para o fluxo de dados apropriado. Configurar cada grupo de servidores de aplicação backend para usar a Kinesis Client Library (KCL) para extrair mensagens de seu próprio fluxo de dados.
**C)** Criar uma função AWS Lambda e um tópico do Amazon Simple Notification Service (Amazon SNS) para cada tipo de cotação. Inscrever a função Lambda em seu tópico SNS associado. Configurar a aplicação para publicar solicitações de cotações no tópico SNS apropriado.
**D)** Criar um único tópico do Amazon Simple Notification Service (Amazon SNS). Inscrever filas do Amazon Simple Queue Service (Amazon SQS) no tópico SNS. Configurar a filtragem de mensagens do SNS para publicar mensagens na fila SQS apropriada com base no tipo de cotação. Configurar cada servidor de aplicação backend para usar sua própria fila SQS.

## Pergunta 19
Uma empresa utiliza a AWS para hospedar uma aplicação que armazena documentos grandes em um bucket do Amazon S3, utilizando a classe de armazenamento S3 Standard-Infrequent Access (S3 Standard-IA). A empresa deseja reduzir os custos gerais, mas ainda garantir que usuários externos autorizados possam acessar os documentos com baixa latência, mantendo o tempo de resposta na ordem de milissegundos. Qual é a solução mais econômica para atender a esses requisitos?

**A)** Alterar a classe de armazenamento para S3 Standard para todos os objetos existentes e futuros, visando melhorar a latência de acesso.
**B)** Ativar a Aceleração de Transferência do S3 (S3 Transfer Acceleration) para o bucket, acelerando uploads e downloads para clientes geograficamente distantes.
**C)** Utilizar o Amazon CloudFront para distribuir todas as solicitações ao bucket do S3, aproveitando a rede global de edge locations para cache e entrega dos documentos.
**D)** Configurar o bucket do S3 como um bucket do tipo Requester Pays, onde quem faz a requisição arca com os custos de transferência de dados.

## Pergunta 20
Uma empresa criou recentemente um site de recuperação de desastres em uma Região AWS diferente. A empresa precisa transferir grandes volumes de dados entre sistemas de arquivos NFS localizados em duas Regiões AWS distintas de forma periódica e eficiente. Qual é a solução mais apropriada para atender a esses requisitos com o mínimo de sobrecarga operacional?

**A)** Utilizar o AWS Database Migration Service (AWS DMS) para replicar os dados entre os sistemas de arquivos NFS.
**B)** Implementar o AWS DataSync para automatizar e otimizar a transferência periódica de dados entre os sistemas de arquivos NFS em diferentes Regiões.
**C)** Usar dispositivos AWS Snowball para transferir os dados fisicamente entre as Regiões.
**D)** Configurar um servidor SFTP em uma instância Amazon EC2 para realizar a transferência dos arquivos entre as Regiões.

## Pergunta 21
Uma empresa de mídia hospeda seu site na AWS. A arquitetura da aplicação inclui uma frota de instâncias Amazon EC2 atrás de um Balanceador de Carga de Aplicativos (ALB) e um banco de dados Amazon Aurora. A equipe de cibersegurança identificou que a aplicação está vulnerável a ataques de injeção de SQL. Qual a melhor abordagem para a empresa mitigar essa vulnerabilidade de segurança?

**A)** Assinar o AWS Shield Advanced para bloquear automaticamente todas as tentativas de injeção de SQL no ambiente.
**B)** Implementar o AWS WAF na frente do ALB e associar as ACLs da web apropriadas para bloquear solicitações maliciosas, como injeção de SQL.
**C)** Configurar o Amazon Inspector para detectar e bloquear automaticamente todas as tentativas de injeção de SQL em tempo real.
**D)** Criar uma regra de listener no ALB para detectar e responder a ataques de injeção de SQL com uma resposta fixa.

## Pergunta 22
Uma empresa está desenvolvendo uma aplicação web que consiste em uma API do Amazon API Gateway na frente de uma função AWS Lambda e de um banco de dados Amazon DynamoDB. A função Lambda lida com a lógica de negócios, enquanto o DynamoDB armazena os dados da aplicação. A empresa utiliza o Amazon Cognito para gerenciar a autenticação dos usuários. Agora, a empresa deseja restringir o acesso a determinados recursos premium da aplicação, permitindo o acesso apenas a usuários com uma assinatura ativa. Qual é a solução mais apropriada para implementar essa funcionalidade? (Selecione duas.)

**A)** Configurar o AWS WAF na API do API Gateway e criar uma regra para filtrar usuários que têm uma assinatura ativa.
**B)** Ativar o cache e a limitação de taxa (throttling) na API do API Gateway para controlar o acesso aos recursos premium.
**C)** Implementar lógica na função Lambda para verificar o status da assinatura do usuário e permitir ou negar acesso aos recursos premium.
**D)** Usar grupos de usuários ou atributos personalizados no Amazon Cognito para controlar a autorização e permitir acesso apenas a usuários com assinatura ativa, implementando a lógica de verificação na função Lambda.
**E)** Aplicar permissões IAM detalhadas diretamente ao conteúdo premium na tabela DynamoDB para controlar o acesso dos usuários.

## Pergunta 23
Uma empresa precisa fornecer aos seus funcionários acesso seguro a arquivos confidenciais e sensíveis. A empresa deseja garantir que os arquivos só possam ser acessados por usuários autorizados. Os arquivos devem ser baixados de forma segura nos dispositivos dos funcionários. Os arquivos são armazenados em um servidor de arquivos Windows local. No entanto, devido ao aumento do uso remoto, o servidor de arquivos está sem capacidade. Qual solução atenderá a esses requisitos?

**A)** Migrar os arquivos para o Amazon S3 e criar um endpoint VPC privado. Criar uma URL assinada para permitir o download.
**B)** Migrar o servidor de arquivos para uma instância Amazon EC2 em uma sub-rede pública. Configurar o grupo de segurança para limitar o tráfego de entrada aos endereços IP dos funcionários.
**C)** Migrar os arquivos para o Amazon S3 e criar um endpoint VPC público. Permitir que os funcionários façam login com o AWS IAM Identity Center (AWS Single Sign-On).
**D)** Migrar os arquivos para um sistema de arquivos Amazon FSx for Windows File Server. Integrar o sistema de arquivos Amazon FSx com o Active Directory local. Configurar o AWS Client VPN para acesso seguro dos funcionários remotos.

## Pergunta 24
Uma empresa implantou uma aplicação web na AWS, hospedando o banco de dados backend no Amazon RDS for MySQL. A empresa utiliza uma instância de banco de dados principal e cinco réplicas de leitura para escalar a leitura. No entanto, as réplicas de leitura apresentam atrasos durante picos de tráfego, e o objetivo é reduzir o atraso de replicação para menos de 1 segundo. O arquiteto de soluções deve resolver esse problema minimizando mudanças no código da aplicação e a sobrecarga operacional contínua. Qual solução melhor atende a esses requisitos?

**A)** Implantar um cluster Amazon ElastiCache para Redis na frente do banco de dados. Modificar a aplicação para verificar o cache antes que a aplicação consulte o banco de dados.
**B)** Migrar o banco de dados para o Amazon DynamoDB. Substituir os procedimentos armazenados por streams do DynamoDB.
**C)** Migrar o banco de dados para o Amazon Aurora MySQL. Substituir as réplicas de leitura por Réplicas Aurora e configurar o escalonamento automático do Aurora.
**D)** Migrar o banco de dados para um banco de dados MySQL em instâncias Amazon EC2. Escolher instâncias EC2 otimizadas para computação para todas as réplicas.

## Pergunta 25
Uma empresa observou um aumento significativo nos custos do Amazon EC2 em sua última fatura. A equipe de faturamento identificou que houve um dimensionamento vertical indesejado para tipos de instância mais caros. O arquiteto de soluções precisa criar um gráfico comparando os custos do EC2 dos últimos dois meses e realizar uma análise detalhada para identificar a causa desse aumento. Qual é a maneira mais eficiente de obter essas informações com o MÍNIMO de sobrecarga operacional?

**A)** Utilizar a funcionalidade de filtragem granular do AWS Cost Explorer para realizar uma análise detalhada dos custos do EC2 com base nos tipos de instância, criando gráficos comparativos dos últimos dois meses.
**B)** Usar o AWS Budgets para criar um relatório de orçamento e comparar os custos do EC2 com base nos tipos de instância.
**C)** Usar os gráficos do painel AWS Billing and Cost Management para comparar os custos do EC2 com base nos tipos de instância nos últimos dois meses.
**D)** Usar os Relatórios de Custo e Uso da AWS para criar um relatório detalhado e enviá-lo para um bucket do Amazon S3. Em seguida, utilizar o Amazon QuickSight com o Amazon S3 como fonte para gerar um gráfico interativo baseado nos tipos de instância.

## Pergunta 26
Uma empresa está migrando um grupo de servidores web Linux para a AWS. Esses servidores precisam acessar arquivos em um sistema de armazenamento compartilhado, e não deve haver nenhuma alteração nas aplicações atuais. Qual solução o arquiteto de soluções deve implementar para atender a esses requisitos?

**A)** Criar um bucket Amazon S3 Standard e configurar os servidores web para acessar os arquivos diretamente do bucket.
**B)** Criar um sistema de arquivos do Amazon Elastic File System (Amazon EFS). Montar o sistema de arquivos do EFS em todos os servidores web para acesso compartilhado aos arquivos.
**C)** Configurar uma distribuição do Amazon CloudFront com um bucket Amazon S3 como origem para distribuir os arquivos aos servidores web.
**D)** Configurar um volume do Amazon Elastic Block Store (Amazon EBS) do tipo General Purpose SSD (gp3). Montar o volume EBS em todos os servidores web simultaneamente.

## Pergunta 27
Uma empresa possui leitores de crachá em todas as entradas de suas instalações. Cada vez que um crachá é escaneado, os leitores enviam uma mensagem via HTTPS contendo os dados do acesso. A empresa deseja implementar uma solução altamente disponível para processar essas mensagens e armazenar os dados para análise posterior pela equipe de segurança. Qual arquitetura de sistema o arquiteto de soluções deve recomendar?

**A)** Criar um endpoint HTTPS no Amazon API Gateway. Configurar o endpoint da API Gateway para invocar uma função AWS Lambda que processará as mensagens e salvará os resultados em uma tabela do Amazon DynamoDB.
**B)** Usar o Amazon Route 53 para direcionar as mensagens HTTPS dos sensores para uma função AWS Lambda. Configurar a função Lambda para processar as mensagens e salvar os resultados em uma tabela do Amazon DynamoDB.
**C)** Iniciar uma instância Amazon EC2 para servir como endpoint HTTPS e processar as mensagens. Configurar a instância EC2 para salvar os resultados em um bucket do Amazon S3.
**D)** Criar um endpoint de VPC (Virtual Private Cloud) para o Amazon S3. Configurar uma conexão VPN site-to-site entre a rede das instalações e a VPC, para que os dados dos sensores possam ser gravados diretamente em um bucket do S3 por meio do endpoint da VPC.

## Pergunta 28
Uma empresa está migrando um aplicativo legado de um data center local para a AWS devido à limitação de capacidade de hardware. O aplicativo deve ser executado continuamente (24/7) e o armazenamento de dados está crescendo ao longo do tempo. Qual é a melhor solução para atender a esses requisitos com eficiência de custo?

**A)** Migrar a camada de aplicativo para instâncias Spot do Amazon EC2. Migrar a camada de armazenamento de dados para o Amazon S3.
**B)** Migrar a camada de aplicativo para instâncias reservadas do Amazon EC2. Migrar a camada de armazenamento de dados para instâncias reservadas do Amazon Aurora.
**C)** Migrar a camada de aplicativo para instâncias reservadas do Amazon EC2. Migrar a camada de armazenamento de dados para instâncias sob demanda do Amazon RDS.
**D)** Migrar a camada de aplicativo para instâncias sob demanda do Amazon EC2. Migrar a camada de armazenamento de dados para instâncias reservadas do Amazon RDS.

## Pergunta 29
Uma empresa de hospedagem de imagens armazena seus objetos em buckets do Amazon S3. A empresa deseja evitar a exposição acidental dos objetos nos buckets do S3 para o público. Todos os objetos do S3 em toda a conta da AWS precisam permanecer privados. Qual solução atenderá a esses requisitos?

**A)** Utilizar o recurso S3 Block Public Access no nível da conta. Utilizar a AWS Organizations para criar uma política de controle de serviço (SCP) que impeça os usuários IAM de alterar essa configuração. Aplicar a SCP à conta.
**B)** Utilizar o Amazon GuardDuty para monitorar as políticas de buckets do S3. Criar uma regra de ação de remediação automática que utiliza uma função AWS Lambda para remediar qualquer alteração que torne os objetos públicos.
**C)** Utilizar o AWS Trusted Advisor para identificar buckets do S3 acessíveis publicamente. Configurar notificações por e-mail no Trusted Advisor quando uma alteração for detectada e, manualmente, alterar a política do bucket do S3 se permitir acesso público.
**D)** Utilizar o AWS Resource Access Manager para identificar buckets do S3 acessíveis publicamente. Utilizar o Amazon Simple Notification Service (SNS) para invocar uma função AWS Lambda quando uma alteração for detectada. Implantar uma função Lambda que remedeia programaticamente a alteração.

## Pergunta 30
Uma empresa está desenvolvendo uma aplicação de monitoramento em tempo real que coleta dados de dispositivos IoT em todo o mundo. A empresa precisa garantir que esses dados sejam processados e analisados com baixa latência e alta disponibilidade. O arquiteto de soluções deve projetar uma arquitetura na AWS que permita processar grandes volumes de dados em tempo real, garantindo alta disponibilidade e escalabilidade. Qual é a melhor solução?

**A)** Usar instâncias Amazon EC2 para processar os dados em tempo real e armazenar os dados no Amazon RDS.
**B)** Usar o AWS Lambda para processar os dados diretamente e o Amazon S3 para armazenar os dados processados.
**C)** Usar o Amazon SQS para coletar dados em lotes e armazená-los no Amazon Redshift para análise posterior.
**D)** Usar o Amazon Kinesis Data Streams para coletar e processar dados em tempo real e o Amazon DynamoDB para armazenar os resultados, garantindo baixa latência, alta escalabilidade e disponibilidade.

## Pergunta 31
Uma empresa está executando uma aplicação web de comércio eletrônico de várias camadas na AWS. A aplicação é executada em instâncias Amazon EC2 e utiliza o Amazon RDS for MySQL em um ambiente Multi-AZ. A instância de banco de dados RDS utiliza um volume de 2.000 GB com Amazon Elastic Block Store (EBS) General Purpose SSD (gp3). Durante períodos de alta demanda, o desempenho da aplicação degrada quando as leituras e gravações no banco de dados ultrapassam 20.000 IOPS. O que um arquiteto de soluções deve fazer para melhorar o desempenho da aplicação? (Selecione duas.)

**A)** Verificar se a instância EC2 e o tipo de instância RDS estão utilizando instâncias otimizadas para EBS com suporte ao throughput necessário.
**B)** Substituir o volume gp3 por um volume magnético padrão para reduzir custos.
**C)** Aumentar o número de IOPS provisionadas no volume gp3 existente para suportar a carga de trabalho durante os picos de demanda.
**D)** Substituir o volume gp3 de 2.000 GB por dois volumes gp3 de 1.000 GB cada, distribuindo a carga entre eles.
**E)** Substituir o volume gp3 por um volume Provisioned IOPS SSD (io2) para obter desempenho superior e maior durabilidade.

## Pergunta 32
Uma empresa está desenvolvendo um aplicativo de gerenciamento de mídia hospedado na AWS Cloud. A empresa precisa configurar um armazenamento compartilhado, que deve ser acessível via clientes SMB para permitir a colaboração entre equipes. A solução precisa ser totalmente gerenciada para minimizar a sobrecarga operacional. Qual solução da AWS deve ser implementada?

**A)** Criar uma instância Windows Amazon EC2. Instalar e configurar uma função de compartilhamento de arquivos do Windows na instância. Conectar o servidor de aplicativos ao compartilhamento de arquivos.
**B)** Usar o Amazon EFS (Elastic File System). Ele oferece um sistema de arquivos escalável e gerenciado, acessível por instâncias do EC2.
**C)** Criar um bucket Amazon S3. Atribuir uma função IAM à aplicação para conceder acesso ao bucket S3. Montar o bucket S3 no servidor de aplicativos.
**D)** Criar um sistema de arquivos Amazon FSx for Windows File Server. Anexar o sistema de arquivos ao servidor de origem. Conectar o servidor de aplicativos ao sistema de arquivos.

## Pergunta 33
Uma empresa opera uma aplicação web suportada por um banco de dados Amazon RDS. Recentemente, um administrador de banco de dados alterou acidentalmente dados em uma tabela, resultando em perda de informações. A empresa deseja implementar um mecanismo para restaurar o banco de dados a qualquer ponto de até 5 minutos antes de uma alteração, nos últimos 30 dias, para evitar futuras perdas de dados. Qual recurso deve ser implementado para atender a esse requisito?

**A)** Backups automáticos
**B)** Implantações Multi-AZ
**C)** Snapshots manuais
**D)** Réplicas de leitura

## Pergunta 34
Uma empresa utiliza instâncias Amazon EC2 para receber dados JSON de várias fontes locais, com taxas de ingestão que podem atingir 1 MB/s. Quando uma instância EC2 é reiniciada, os dados em trânsito são perdidos, o que gera problemas operacionais. A equipe de ciência de dados deseja consultar esses dados em tempo quase real e com mínima perda de dados. Qual solução oferece consultas de dados em tempo quase real, escalabilidade e alta disponibilidade, minimizando a perda de dados?

**A)** Armazenar os dados recebidos localmente em uma instância EC2, publicar os dados no Amazon Kinesis Data Firehose com destino ao Amazon S3 e usar o Amazon Athena para consultas.
**B)** Publicar os dados no Amazon Kinesis Data Streams e utilizar o Kinesis Data Analytics para realizar consultas em tempo quase real.
**C)** Publicar os dados no Amazon Kinesis Data Firehose com destino ao Amazon Redshift e utilizar o Amazon Redshift para consultas.
**D)** Armazenar os dados em um volume Amazon Elastic Block Store (EBS), publicar os dados no Amazon ElastiCache for Redis e consultar os dados via canais Redis.

## Pergunta 35
Uma empresa coleta dados de milhares de dispositivos IoT que enviam informações via um serviço da web RESTful. Atualmente, os dados são processados por uma única instância Amazon EC2 que transforma e armazena todos os dados em um bucket Amazon S3. Com a expansão da empresa, o número de dispositivos aumentará para milhões. A empresa precisa de uma solução altamente escalável e que minimize a sobrecarga operacional. Quais são as melhores opções para atender a esses requisitos? (Selecione duas.)

**A)** Utilizar o AWS Glue para processar os dados brutos no Amazon S3.
**B)** Utilizar o Amazon Route 53 para rotear o tráfego para diferentes instâncias EC2.
**C)** Adicionar mais instâncias EC2 para lidar com o aumento da quantidade de dados recebidos.
**D)** Utilizar o Amazon API Gateway para enviar os dados brutos para um fluxo de dados do Amazon Kinesis. Configurar o Amazon Kinesis Data Firehose para usar o fluxo de dados como origem para entregar os dados ao Amazon S3.
**E)** Enviar os dados brutos para o Amazon Simple Queue Service (Amazon SQS). Utilizar instâncias EC2 para processar os dados.

## Pergunta 36
Uma empresa está operando uma frota de servidores web suportada por uma instância de banco de dados Amazon RDS para PostgreSQL. Após uma verificação de conformidade, a empresa estabeleceu a necessidade de atingir um objetivo de ponto de recuperação (RPO) de menos de 1 segundo para todos os seus bancos de dados de produção. Qual solução melhor atende a esses requisitos?

**A)** Configurar a instância do banco de dados em uma Zona de Disponibilidade e configurar tarefas de Captura de Dados de Mudança (CDC) do AWS Database Migration Service (AWS DMS) para replicação em tempo real.
**B)** Habilitar uma implantação Multi-AZ para a instância do banco de dados Amazon RDS.
**C)** Configurar a instância do banco de dados em uma Zona de Disponibilidade e criar múltiplas réplicas de leitura em Zonas de Disponibilidade separadas.
**D)** Habilitar escalonamento automático (Auto Scaling) para a instância do banco de dados em uma Zona de Disponibilidade.

## Pergunta 37
Uma empresa de processamento de pagamentos grava todas as comunicações de voz com seus clientes e armazena os arquivos de áudio em um bucket do Amazon S3. A empresa precisa extrair o texto desses arquivos de áudio e garantir que qualquer informação pessoal identificável (PII) seja removida automaticamente. Como um arquiteto de soluções deve projetar essa solução?

**A)** Configurar um trabalho de transcrição do Amazon Transcribe com a funcionalidade de redação automática de PII ativada. Quando um arquivo de áudio for carregado no bucket do S3, invocar uma função AWS Lambda para iniciar o trabalho de transcrição e armazenar a saída transcrita em um bucket S3 separado.
**B)** Quando um arquivo de áudio for carregado no bucket do S3, invocar uma função AWS Lambda para iniciar uma tarefa do Amazon Textract para analisar as gravações de chamadas e extrair o texto.
**C)** Processar os arquivos de áudio usando o Amazon Kinesis Video Streams. Utilizar uma função AWS Lambda para procurar por padrões conhecidos de PII e realizar a redação manualmente.
**D)** Criar um fluxo de contato do Amazon Connect que ingere os arquivos de áudio com a transcrição ativada. Incorporar uma função AWS Lambda para identificar e redigir padrões conhecidos de PII. Utilizar o Amazon EventBridge para disparar o fluxo de contato sempre que um arquivo de áudio for carregado no bucket do S3.

## Pergunta 38
Uma empresa está buscando otimizar seu processo de planejamento orçamentário. A gerência solicitou um relatório detalhado das despesas faturadas pela AWS, com a capacidade de segmentar esses dados por usuário. A empresa deseja utilizar essas informações para definir orçamentos departamentais e otimizar custos. Um arquiteto de soluções deve recomendar a maneira mais eficiente de obter essas informações. Qual solução atende a esses requisitos?

**A)** Acessar os detalhes da fatura no painel de execução e fazer o download da fatura detalhada.
**B)** Modificar um orçamento de custos no AWS Budgets para enviar alertas via Amazon Simple Email Service (Amazon SES).
**C)** Executar uma consulta com o Amazon Athena para gerar o relatório a partir dos dados de faturamento armazenados no Amazon S3.
**D)** Criar um relatório no AWS Cost Explorer e fazer o download do relatório detalhado.

## Pergunta 39
Uma empresa hospeda um aplicativo de jogos multiplayer na AWS. A empresa precisa garantir que o aplicativo possa ler dados com latência inferior a um milissegundo para melhorar a experiência do jogador, além de executar consultas em dados históricos de maneira eficiente. Qual solução atenderá a esses requisitos com o mínimo de sobrecarga operacional?

**A)** Utilizar o Amazon DynamoDB para dados frequentemente acessados. Ativar o streaming para o Amazon Kinesis Data Streams. Usar o Amazon Kinesis Data Firehose para ler os dados do Kinesis Data Streams. Armazenar os registros em um bucket do Amazon S3.
**B)** Utilizar o Amazon DynamoDB com DynamoDB Accelerator (DAX) para dados frequentemente acessados. Exportar os dados para um bucket do Amazon S3 usando a exportação nativa de tabela do DynamoDB. Executar consultas únicas nos dados no Amazon S3 usando o Amazon Athena.
**C)** Armazenar os dados diretamente em um bucket do Amazon S3. Implementar uma política de ciclo de vida do S3 para mover dados mais antigos para o S3 Glacier Deep Archive para armazenamento de longo prazo. Executar consultas únicas nos dados no Amazon S3 usando o Amazon Athena.
**D)** Utilizar o Amazon RDS para dados frequentemente acessados. Executar periodicamente um script personalizado para exportar os dados para um bucket do Amazon S3.

## Pergunta 40
Uma empresa possui uma aplicação crítica que utiliza uma tabela Amazon DynamoDB para armazenar dados. Os requisitos de conformidade da empresa exigem que os backups da tabela sejam realizados mensalmente, mantidos por 6 meses no armazenamento principal e, após esse período, movidos para armazenamento de baixo custo por mais 7 anos. O arquiteto de soluções precisa garantir que o processo de backup e retenção seja automatizado com o mínimo esforço operacional. Qual solução atende melhor a esses requisitos?

**A)** Criar um backup sob demanda do DynamoDB no primeiro dia de cada mês. Transferir manualmente o backup para o Amazon S3 Glacier Flexible Retrieval após 6 meses. Criar uma política de ciclo de vida do S3 para excluir backups com mais de 7 anos.
**B)** Usar o SDK da AWS para desenvolver scripts que criem backups sob demanda da tabela DynamoDB. Configurar regras do Amazon EventBridge para executar esses scripts mensalmente, além de scripts adicionais para transferir backups com mais de 6 meses para armazenamento frio e excluir backups com mais de 7 anos.
**C)** Criar um plano de backup no AWS Backup para fazer backup da tabela DynamoDB no primeiro dia de cada mês. Configurar uma política de ciclo de vida no AWS Backup que transfira os backups para armazenamento frio após 6 meses e mantenha a retenção por 7 anos.
**D)** Usar a AWS CLI para criar backups sob demanda da tabela DynamoDB. Configurar uma regra do Amazon EventBridge que execute o comando no primeiro dia de cada mês com uma expressão cron, especificando a transição dos backups para armazenamento frio após 6 meses e a exclusão após 7 anos.

## Pergunta 41
Uma empresa financeira hospeda uma aplicação web na AWS que utiliza um endpoint de API Regional do Amazon API Gateway para fornecer preços de ações em tempo real aos usuários. A equipe de segurança observou um aumento significativo no número de solicitações de API e está preocupada com a possibilidade de um ataque de inundação HTTP comprometer a disponibilidade da aplicação. Como um arquiteto de soluções, qual solução você deve implementar para proteger a aplicação contra esses ataques, minimizando o esforço operacional?

**A)** Criar uma distribuição do Amazon CloudFront com Lambda@Edge na frente do endpoint de API Regional do API Gateway. Criar uma função AWS Lambda para bloquear solicitações de endereços IP que excedam a taxa predefinida.
**B)** Utilizar métricas do Amazon CloudWatch para monitorar a métrica Count e alertar a equipe de segurança quando a taxa predefinida for atingida.
**C)** Criar uma distribuição do Amazon CloudFront na frente do endpoint de API Regional do API Gateway com um TTL máximo de 24 horas.
**D)** Criar um ACL da web AWS WAF Regional com uma regra baseada em taxa. Associar o ACL da web à etapa do API Gateway.

## Pergunta 42
Uma empresa utiliza a AWS Organizations para gerenciar várias contas da AWS de diferentes departamentos. A conta de gerenciamento possui um bucket do Amazon S3 que contém relatórios de projetos importantes. A empresa quer garantir que somente usuários das contas dentro da organização AWS possam acessar esse bucket do S3. O arquiteto de soluções deve implementar uma solução que atenda a esses requisitos com o mínimo de sobrecarga operacional. Qual é a melhor solução?

**A)** Rotular cada usuário que precisa de acesso ao bucket do S3. Adicionar a chave de condição global aws:PrincipalTag na política do bucket do S3.
**B)** Usar o AWS CloudTrail para monitorar os eventos CreateAccount, InviteAccountToOrganization, LeaveOrganization e RemoveAccountFromOrganization. Atualizar a política do bucket do S3 conforme necessário.
**C)** Adicionar a chave de condição global aws:PrincipalOrgID com uma referência ao ID da organização na política do bucket do S3.
**D)** Criar uma unidade organizacional (OU) para cada departamento. Adicionar a chave de condição global aws:PrincipalOrgPaths na política do bucket do S3.

## Pergunta 43
Uma empresa possui um aplicativo personalizado que utiliza credenciais incorporadas para recuperar informações de uma instância de banco de dados Amazon RDS MySQL. A gerência solicitou que a segurança do aplicativo seja aprimorada, mas com o mínimo de esforço de programação. Qual solução atende a esses requisitos?

**A)** Utilizar o IAM Database Authentication para o Amazon RDS MySQL. Configurar o aplicativo para se autenticar no banco de dados usando tokens temporários gerados pelo IAM.
**B)** Criar credenciais no banco de dados RDS para o usuário do aplicativo e armazenar as credenciais no AWS Secrets Manager. Configurar o aplicativo para carregar as credenciais do banco de dados a partir do Secrets Manager. Criar uma função AWS Lambda que faz a rotação das credenciais no Secrets Manager.
**C)** Criar credenciais no banco de dados RDS para o usuário do aplicativo e armazenar as credenciais no AWS Systems Manager Parameter Store. Configurar o aplicativo para carregar as credenciais do banco de dados a partir do Parameter Store. Configurar um cronograma de rotação de credenciais para o usuário do aplicativo no banco de dados RDS MySQL usando o Parameter Store.
**D)** Criar credenciais no banco de dados RDS para o usuário do aplicativo e armazenar as credenciais no AWS Secrets Manager. Configurar o aplicativo para carregar as credenciais do banco de dados a partir do Secrets Manager. Configurar um cronograma de rotação de credenciais para o usuário do aplicativo no banco de dados RDS MySQL usando o Secrets Manager.

## Pergunta 44
Uma empresa possui centenas de instâncias Amazon EC2 baseadas em Linux, e a equipe de segurança exigiu a remoção de todas as chaves SSH compartilhadas usadas para gerenciar essas instâncias. Um arquiteto de soluções precisa projetar uma solução que forneça acesso seguro e escalável às instâncias EC2, minimizando a sobrecarga administrativa. Qual é a melhor solução para atender a esses requisitos?

**A)** Implementar um autorizador personalizado do Amazon Cognito para autenticar usuários e invocar uma função AWS Lambda para gerar chaves SSH temporárias para acesso às instâncias EC2.
**B)** Usar o AWS Security Token Service (AWS STS) para gerar chaves SSH temporárias sob demanda e distribuir essas chaves para os usuários conforme necessário.
**C)** Permitir acesso SSH compartilhado a um conjunto de instâncias bastion e configurar todas as outras instâncias para aceitar conexões SSH somente a partir dessas instâncias bastion.
**D)** Usar o AWS Systems Manager Session Manager para se conectar às instâncias EC2, eliminando a necessidade de chaves SSH e permitindo acesso seguro, auditável e escalável.

## Pergunta 45
Uma empresa coleta dados de dispositivos vestíveis (wearables) usados por milhares de usuários. Esses dados são armazenados em uma tabela do Amazon DynamoDB para posterior análise. A carga de trabalho de dados é estável e previsível, e a empresa deseja otimizar o custo de uso do DynamoDB, mantendo-se dentro de seu orçamento mensal previsto. Qual solução atende melhor a esses requisitos com base no custo?

**A)** Utilizar o modo provisionado. Especificar as unidades de capacidade de leitura (RCUs) e unidades de capacidade de gravação (WCUs) conforme a demanda prevista.
**B)** Utilizar o modo provisionado e o DynamoDB Standard-Infrequent Access (DynamoDB Standard-IA). Reservar capacidade para a carga de trabalho prevista, otimizando custos de armazenamento e throughput.
**C)** Utilizar o modo on-demand. Especificar as unidades de capacidade de leitura (RCUs) e unidades de capacidade de gravação (WCUs) com capacidade reservada para garantir orçamento controlado.
**D)** Utilizar o modo on-demand. Definir as unidades de capacidade de leitura (RCUs) e unidades de capacidade de gravação (WCUs) em um nível suficientemente alto para acomodar variações na carga de trabalho.

## Pergunta 46
Uma empresa está projetando sua estratégia de recuperação de desastres (DR) para um banco de dados MySQL que roda em uma instância Amazon EC2 dentro de uma sub-rede privada. A empresa já possui backups programados do banco de dados e precisa de uma solução que inclua suporte para recuperação em múltiplas Regiões da AWS. O objetivo é garantir uma solução com o mínimo de custo operacional. Qual é a melhor solução para atender a esses requisitos? (Selecione duas.)

**A)** Migrar o banco de dados MySQL para o Amazon RDS e usar uma implantação Multi-AZ para alta disponibilidade dentro da Região. Ativar uma réplica de leitura em uma Região secundária para recuperação de desastres multi-Região.
**B)** Migrar o banco de dados MySQL para um banco de dados global Amazon Aurora e hospedar o cluster primário em uma Região, com o cluster secundário em uma Região de DR.
**C)** Armazenar o backup programado do banco de dados MySQL em um bucket do Amazon S3 com Replicação Cross-Region (CRR) ativada. Restaurar o banco de dados a partir do backup na Região de DR quando necessário.
**D)** Configurar replicação manual do banco de dados MySQL entre instâncias EC2 em diferentes Regiões, gerenciando backups e sincronização manualmente.

## Pergunta 47
Uma empresa deseja executar um banco de dados em memória para uma aplicação sensível à latência, que processa mais de 100.000 transações por minuto. A aplicação precisa de alta taxa de transferência de rede, e o arquiteto de soluções precisa fornecer uma solução de rede que seja custo-efetiva e minimize as cobranças de transferência de dados. Qual é a melhor solução para atender a esses requisitos?

**A)** Implantar um grupo Auto Scaling para lançar instâncias EC2 em diferentes Zonas de Disponibilidade com base em uma meta de utilização de rede.
**B)** Lançar todas as instâncias EC2 em diferentes Zonas de Disponibilidade dentro da mesma Região da AWS, especificando um grupo de colocação com estratégia de partição ao lançar as instâncias.
**C)** Lançar todas as instâncias EC2 na mesma Zona de Disponibilidade dentro da mesma Região da AWS, especificando um grupo de colocação com estratégia de cluster ao lançar as instâncias.
**D)** Implantar um grupo Auto Scaling com uma política de dimensionamento gradual para lançar instâncias EC2 em diferentes Zonas de Disponibilidade.

## Pergunta 48
Uma empresa utiliza instâncias Amazon EC2 e funções AWS Lambda para executar sua aplicação. As instâncias EC2 estão em uma sub-rede privada dentro de uma VPC, e as funções Lambda precisam se comunicar diretamente com essas instâncias. A empresa espera um aumento no uso de funções Lambda e quer otimizar custos e manter a latência de rede baixa entre os serviços. Qual solução atende melhor a esses requisitos?

**A)** Comprar um Savings Plan para instâncias EC2. Otimizar a duração e o uso de memória das funções Lambda, bem como o número de invocações. Conectar as funções Lambda à sub-rede privada que contém as instâncias EC2.
**B)** Comprar um Savings Plan para computação. Otimizar a duração e o uso de memória das funções Lambda, bem como o número de invocações e a quantidade de dados transferidos. Manter as funções Lambda na VPC de serviço do Lambda (sem conexão direta à VPC das instâncias EC2).
**C)** Comprar um Savings Plan para computação. Otimizar a duração e o uso de memória das funções Lambda, bem como o número de invocações e a quantidade de dados transferidos. Conectar a função Lambda à sub-rede privada que contém as instâncias EC2.
**D)** Comprar um Savings Plan para instâncias EC2. Otimizar a duração e o uso de memória das funções Lambda, bem como o número de invocações e a quantidade de dados transferidos. Conectar as funções Lambda a uma sub-rede pública na mesma VPC em que as instâncias EC2 são executadas.

## Pergunta 49
Uma empresa implantou uma aplicação web na AWS. O banco de dados de backend utiliza Amazon RDS para MySQL, com uma instância principal e cinco réplicas de leitura para lidar com o tráfego crescente. As réplicas não devem ter um atraso superior a 1 segundo em relação à instância principal, mas, conforme o tráfego aumenta, as réplicas experimentam atrasos durante picos de carga. Um arquiteto de soluções deve reduzir esses atrasos de replicação, com o mínimo de alterações no código da aplicação e o menor overhead contínuo possível. Qual solução atenderá a esses requisitos?

**A)** Migrar o banco de dados para um MySQL que é executado em instâncias Amazon EC2. Escolher instâncias EC2 otimizadas para computação para todas as réplicas. Manter os procedimentos armazenados nas instâncias EC2.
**B)** Migrar o banco de dados para o Amazon Aurora MySQL. Substituir as réplicas de leitura por Réplicas Aurora e configurar o Dimensionamento Automático do Aurora. Manter os procedimentos armazenados no Aurora MySQL.
**C)** Migrar o banco de dados para o Amazon DynamoDB, provisionar unidades de capacidade de leitura (RCUs) suficientes e configurar o dimensionamento sob demanda. Substituir os procedimentos armazenados por streams do DynamoDB.
**D)** Implantar um cluster Amazon ElastiCache for Redis na frente do banco de dados. Modificar a aplicação para consultar o cache antes de acessar o banco de dados. Substituir os procedimentos armazenados por funções AWS Lambda.

## Pergunta 50
Uma empresa está usando o Amazon CloudFront para distribuir o conteúdo do seu site. A empresa ativou o log de distribuição no CloudFront, e os logs são armazenados em um bucket Amazon S3. Agora, a empresa deseja realizar análises avançadas nesses logs e gerar visualizações para entender melhor os padrões de uso e desempenho. Qual é a solução mais eficaz para realizar essa análise e criar visualizações dos resultados?

**A)** Usar consultas SQL padrão no Amazon DynamoDB para analisar os logs do CloudFront armazenados no bucket S3 e visualizar os resultados com o Amazon QuickSight.
**B)** Usar consultas SQL padrão no Amazon Athena para analisar os logs do CloudFront no bucket S3 e visualizar os resultados com o Amazon QuickSight.
**C)** Usar consultas SQL padrão no Amazon Athena para analisar os logs do CloudFront no bucket S3 e visualizar os resultados com o AWS Glue.
**D)** Usar consultas SQL padrão no Amazon DynamoDB para analisar os logs do CloudFront no bucket S3 e visualizar os resultados com o AWS Glue.

## Pergunta 51
Uma equipe de desenvolvimento realiza testes intensivos uma vez por semana em uma instância de banco de dados Amazon RDS for MySQL de uso geral. Os testes duram 48 horas e, fora desse período, o banco de dados permanece sem uso. A equipe deseja reduzir os custos operacionais do banco de dados durante o tempo em que ele não está sendo utilizado, sem comprometer o desempenho da instância durante os testes. Qual solução é a mais eficaz em termos de custo para atender a esses requisitos?

**A)** Parar a instância do banco de dados quando os testes forem concluídos e reiniciá-la somente quando necessário para os próximos testes.
**B)** Modificar a instância do banco de dados para uma instância de menor capacidade após os testes e, posteriormente, modificar novamente para uma instância maior quando os testes forem reiniciados.
**C)** Utilizar uma política de Auto Scaling para a instância do banco de dados, escalando automaticamente a capacidade quando os testes forem concluídos.
**D)** Criar um snapshot do banco de dados ao final dos testes, encerrar a instância e restaurar o snapshot somente quando os testes forem reiniciados.

## Pergunta 52
Uma empresa utiliza uma instância Amazon RDS Single-AZ para Microsoft SQL Server de 100 GB na região us-east-1 para armazenar transações de clientes. A empresa precisa melhorar a alta disponibilidade e garantir recuperação automatizada para a instância do banco de dados. Além disso, o processamento de relatórios ocasionais no banco de dados aumenta a latência das transações dos clientes. O arquiteto de soluções deve propor uma abordagem que atenda a esses requisitos. Quais soluções o arquiteto de soluções deve implementar? (Selecione duas.)

**A)** Tirar um snapshot da instância atual e restaurá-lo em outra Zona de Disponibilidade.
**B)** Criar uma réplica de leitura da instância do banco de dados em uma Zona de Disponibilidade diferente e redirecionar as consultas de relatórios para a réplica de leitura.
**C)** Migrar o banco de dados para o RDS Custom.
**D)** Modificar a instância de banco de dados de Single-AZ para uma implantação Multi-AZ.
**E)** Usar o RDS Proxy para limitar as consultas de relatório à janela de manutenção.

## Pergunta 53
Uma empresa está desenvolvendo uma aplicação que utiliza uma função AWS Lambda para receber dados através do Amazon API Gateway e armazená-los em um banco de dados Amazon Aurora PostgreSQL. Durante os testes de carga, a empresa percebe que o volume de dados a ser processado excede as cotas de execução da função Lambda, resultando em uma queda no desempenho. O arquiteto de soluções foi encarregado de refatorar a arquitetura para garantir que a aplicação possa lidar com volumes de dados maiores, otimizando a escalabilidade e reduzindo a sobrecarga operacional. Qual abordagem deve ser recomendada? (Selecione duas.)

**A)** Refatorar o código da função Lambda para um código executado em instâncias Amazon EC2 com Apache Tomcat. Usar drivers JDBC nativos para se conectar ao banco de dados Aurora.
**B)** Alterar o banco de dados de Amazon Aurora para Amazon DynamoDB e provisionar um cluster DynamoDB Accelerator (DAX). Usar o SDK do cliente DAX para redirecionar as chamadas para o DynamoDB.
**C)** Configurar duas funções Lambda: uma para receber os dados e outra para carregar as informações no banco de dados, integrando-as com uma fila do Amazon SQS.
**D)** Configurar duas funções Lambda: uma para receber os dados e outra para carregar as informações no banco de dados, integrando-as com o Amazon SNS.

## Pergunta 54
Uma empresa de comércio eletrônico global em rápido crescimento está hospedando sua aplicação web na AWS. A aplicação processa transações online (OLTP) usando um banco de dados Amazon RDS, enquanto o site inclui tanto conteúdo estático quanto dinâmico. Os usuários do site estão relatando lentidão no carregamento das páginas, e a empresa precisa melhorar a performance sem comprometer a escalabilidade. Qual combinação de ações um arquiteto de soluções deve tomar para resolver o problema? (Selecione duas.)

**A)** Configurar uma implantação Multi-AZ para a instância de banco de dados RDS.
**B)** Configurar um cluster Amazon Redshift.
**C)** Criar uma réplica de leitura para a instância de banco de dados RDS.
**D)** Hospedar o conteúdo web dinâmico no Amazon S3.
**E)** Configurar uma distribuição do Amazon CloudFront.

## Pergunta 55
Uma empresa está implantando uma nova aplicação em instâncias Amazon EC2. A aplicação armazena dados em volumes Amazon Elastic Block Store (Amazon EBS). A empresa precisa garantir que todos os dados gravados nos volumes EBS sejam criptografados em repouso. Qual solução atenderá a esse requisito?

**A)** Criar os volumes EBS como volumes criptografados e anexá-los às instâncias EC2.
**B)** Criar uma política de chave no AWS Key Management Service (AWS KMS) que force a criptografia dos volumes EBS na conta e garantir que essa política esteja ativa.
**C)** Criar uma etiqueta (tag) nas instâncias EC2 com a chave Encrypt e valor True para indicar que os volumes EBS devem ser criptografados.
**D)** Criar uma função IAM que especifique a criptografia do EBS e anexá-la às instâncias EC2.

## Pergunta 56
Uma empresa deseja revisar sua infraestrutura na AWS Cloud para garantir que os buckets do Amazon S3 não sofram alterações de configuração não autorizadas. Qual a solução mais adequada para alcançar esse objetivo?

**A)** Ativar o AWS Trusted Advisor com as verificações apropriadas.
**B)** Ativar o log de acesso do servidor do Amazon S3 e configurar o Amazon EventBridge (anteriormente Amazon CloudWatch Events).
**C)** Ativar o Amazon Inspector com o modelo de avaliação apropriado.
**D)** Ativar o AWS Config com as regras apropriadas para monitorar e auditar as configurações dos buckets do Amazon S3.

## Pergunta 57
Uma empresa está implantando uma aplicação web de dois níveis em uma VPC. A camada web utiliza um grupo de Auto Scaling do Amazon EC2 em sub-redes públicas que abrangem várias Zonas de Disponibilidade. A camada de banco de dados é composta por uma instância Amazon RDS para MySQL em sub-redes privadas separadas. A camada web precisa acessar o banco de dados para buscar informações sobre produtos. No entanto, a aplicação web não está conseguindo se conectar ao banco de dados. Foi confirmado que a instância RDS está ativa e funcionando corretamente. Todas as configurações para ACLs de rede, grupos de segurança e tabelas de rotas permanecem em seus estados padrão. O que um arquiteto de soluções deve recomendar para resolver esse problema de conectividade?

**A)** Adicionar uma regra explícita na ACL de rede da sub-rede privada para permitir o tráfego das instâncias EC2 da camada web.
**B)** Adicionar uma regra de entrada no grupo de segurança da instância RDS da camada de banco de dados para permitir o tráfego proveniente do grupo de segurança da camada web.
**C)** Implantar as instâncias EC2 da camada web e a instância RDS da camada de banco de dados em duas VPCs separadas e configurar o VPC peering entre elas.
**D)** Adicionar uma rota na tabela de rotas da VPC para permitir o tráfego entre as instâncias EC2 da camada web e a camada de banco de dados.

## Pergunta 58
Uma empresa vende grandes conjuntos de dados para clientes que trabalham com inteligência artificial e aprendizado de máquina (IA/ML). Esses conjuntos de dados são armazenados em um bucket Amazon S3 na região us-east-1. Os clientes, localizados principalmente na América do Norte e Europa, acessam a aplicação web da empresa, que está implantada em instâncias EC2 atrás de um Balanceador de Carga de Aplicativos. Após a compra, os clientes recebem uma URL assinada do S3 para baixar os arquivos. A empresa deseja reduzir os custos de transferência de dados e manter ou melhorar o desempenho para os clientes. Qual é a solução mais apropriada para atender a esses requisitos?

**A)** Implantar uma distribuição do Amazon CloudFront com o bucket S3 existente como origem. Direcionar as solicitações dos clientes para a URL do CloudFront. Mudar para URLs assinadas do CloudFront para controle de acesso.
**B)** Modificar a aplicação web para habilitar o streaming dos conjuntos de dados para os usuários finais. Configurar a aplicação web para ler os dados do bucket S3 existente. Implementar controle de acesso diretamente na aplicação.
**C)** Configurar o S3 Transfer Acceleration no bucket S3 existente. Direcionar as solicitações dos clientes para o endpoint de S3 Transfer Acceleration. Continuar a usar URLs assinadas do S3 para controle de acesso.
**D)** Configurar um segundo bucket S3 na região eu-central-1 com Replicação entre Regiões do S3 entre os buckets. Direcionar as solicitações dos clientes para a região mais próxima. Continuar a usar URLs assinadas do S3 para controle de acesso.

## Pergunta 59
Uma empresa está migrando seus aplicativos para a AWS e utiliza múltiplas contas, todas centralmente gerenciadas via AWS Organizations. A equipe de segurança precisa implementar uma solução de logon único (SSO) que funcione em todas as contas da empresa, mantendo o Microsoft Active Directory local autogerenciado como fonte de identidade principal. Qual solução deve ser implementada para atender a esses requisitos?

**A)** Habilitar o AWS SSO (AWS IAM Identity Center) no console do AWS SSO. Criar uma confiança bidirecional (two-way trust) entre o Microsoft Active Directory local autogerenciado e o AWS Managed Microsoft AD usando o AWS Directory Service.
**B)** Configurar o AWS SSO para usar o AWS IAM como fonte de identidade principal, sincronizando usuários manualmente do Active Directory local.
**C)** Utilizar o AWS Directory Service. Criar um relacionamento de confiança unidirecional (one-way trust) do AWS Managed Microsoft AD para o Microsoft Active Directory local da empresa.
**D)** Habilitar o AWS SSO no console do AWS SSO. Criar uma confiança de floresta bidirecional (two-way forest trust) para conectar o Microsoft Active Directory ao AWS SSO usando o AWS Directory Service.
**E)** Implementar um provedor de identidade (IdP) localmente. Habilitar o AWS SSO no console do AWS SSO.

## Pergunta 60
Uma empresa hospeda uma aplicação web de vários níveis que utiliza um cluster de banco de dados Amazon Aurora MySQL para armazenamento. A camada de aplicação está hospedada em instâncias Amazon EC2. As diretrizes de segurança de TI da empresa exigem que as credenciais do banco de dados sejam criptografadas e rotacionadas a cada 14 dias. O que um arquiteto de soluções deve fazer para atender a esse requisito com o MÍNIMO esforço operacional?

**A)** Armazenar um arquivo que contenha as credenciais em um bucket do Amazon S3 criptografado pelo AWS Key Management Service (AWS KMS), que a aplicação utiliza para carregar as credenciais. Baixar regularmente o arquivo para a aplicação para garantir que as credenciais corretas sejam usadas. Implementar uma função AWS Lambda que rotaciona as credenciais do Aurora a cada 14 dias e faz upload dessas credenciais no arquivo no bucket do S3.
**B)** Criar dois parâmetros no AWS Systems Manager Parameter Store, um para o nome de usuário como um parâmetro de string e outro que usa o tipo SecureString para a senha. Selecionar a criptografia do AWS Key Management Service (AWS KMS) para o parâmetro de senha e carregar esses parâmetros na camada de aplicação. Implementar uma função AWS Lambda que rotaciona a senha a cada 14 dias.
**C)** Armazenar um arquivo que contenha as credenciais em um sistema de arquivos Amazon Elastic File System (Amazon EFS) criptografado pelo AWS Key Management Service (AWS KMS). Montar o sistema de arquivos EFS em todas as instâncias EC2 da camada de aplicação. Restringir o acesso ao arquivo no sistema de arquivos para que a aplicação possa lê-lo e apenas superusuários possam modificá-lo. Implementar uma função AWS Lambda que rotaciona a chave no Aurora a cada 14 dias e escreve novas credenciais no arquivo.
**D)** Criar uma nova chave de criptografia do AWS Key Management Service (AWS KMS). Usar o AWS Secrets Manager para criar um novo segredo que utiliza a chave KMS com as credenciais apropriadas. Associar o segredo ao cluster Aurora DB. Configurar um período de rotação personalizado de 14 dias.

## Pergunta 61
Uma empresa deseja desenvolver uma aplicação para armazenar dados de funcionários em uma estrutura hierárquica. A empresa precisa garantir respostas com baixa latência para consultas de alto tráfego, proteger dados sensíveis e receber notificações mensais por e-mail caso sejam detectadas informações financeiras nos dados dos funcionários. Qual combinação de etapas um arquiteto de soluções deve seguir para atender a esses requisitos? (Selecione duas.)

**A)** Configurar o Amazon Macie para a conta AWS e integrar o Macie ao Amazon EventBridge para enviar eventos mensais ao AWS Lambda para processamento e notificações.
**B)** Usar o Amazon Redshift para armazenar os dados dos funcionários em hierarquias e descarregar os dados para o Amazon S3 mensalmente para arquivamento.
**C)** Usar o Amazon DynamoDB para armazenar os dados dos funcionários em hierarquias, garantindo baixa latência para consultas de alto tráfego.
**D)** Configurar o Amazon Macie para a conta AWS e integrar o Macie ao Amazon EventBridge para enviar notificações mensais por meio de uma assinatura do Amazon Simple Notification Service (Amazon SNS).
**E)** Usar o Amazon Athena para analisar os dados dos funcionários armazenados no Amazon S3 e integrar o Athena ao Amazon QuickSight para criar e compartilhar painéis analíticos.

## Pergunta 62
Uma empresa está construindo uma plataforma de análise de dados na AWS usando o AWS Lake Formation. A plataforma deve ingerir dados de várias fontes, incluindo Amazon S3 e Amazon RDS. A empresa precisa garantir que informações sensíveis não sejam acessíveis por usuários não autorizados e deseja implementar uma solução eficiente e segura para gerenciar o acesso aos dados sensíveis. Qual das alternativas a seguir representa a melhor abordagem para atender a esses requisitos?

**A)** Criar uma função IAM que inclui permissões para acessar tabelas do Lake Formation.
**B)** Criar uma função AWS Lambda que consulta e remove periodicamente informações sensíveis das tabelas do Lake Formation.
**C)** Criar uma função AWS Lambda que remove informações sensíveis antes que o Lake Formation ingira os dados.
**D)** Criar filtros de dados para implementar segurança em nível de linha e segurança em nível de célula no Lake Formation.

## Pergunta 63
Uma empresa está desenvolvendo uma aplicação de vários níveis para usuários que fazem upload de imagens a partir de seus dispositivos móveis. A aplicação precisa gerar miniaturas de cada imagem e notificar o usuário que a imagem foi recebida. A geração da miniatura pode levar até 60 segundos, mas o tempo de resposta ao usuário deve ser rápido, confirmando imediatamente o recebimento da imagem. Como o arquiteto de soluções deve projetar a aplicação para garantir tempos de resposta rápidos e a geração de miniaturas de maneira assíncrona?

**A)** Criar um fluxo de trabalho do AWS Step Functions. Configurar o Step Functions para orquestrar os processos entre os níveis da aplicação e alertar o usuário quando a geração da miniatura estiver completa.
**B)** Escrever uma função personalizada do AWS Lambda para gerar a miniatura e alertar o usuário. Usar o processo de upload de imagem como uma origem de evento para invocar a função Lambda.
**C)** Criar tópicos de notificação do Amazon Simple Notification Service (Amazon SNS) e assinaturas. Usar uma assinatura com a aplicação para gerar a miniatura após o upload da imagem ser concluído. Usar uma segunda assinatura para enviar uma mensagem ao aplicativo móvel do usuário por meio de uma notificação push após a geração da miniatura estar completa.
**D)** Criar uma fila de mensagens do Amazon Simple Queue Service (Amazon SQS). Conforme as imagens são carregadas, colocar uma mensagem na fila do SQS para a geração de miniaturas. Alertar o usuário por meio de uma mensagem de aplicação que confirme imediatamente o recebimento da imagem, enquanto o processamento da miniatura ocorre de forma assíncrona em segundo plano.

## Pergunta 64
Uma empresa está migrando sua infraestrutura para a AWS e hospedando uma aplicação em instâncias Amazon EC2 dentro de uma VPC. A aplicação precisa acessar arquivos armazenados em um bucket Amazon S3, mas o tráfego de rede não pode passar pela internet por razões de segurança e conformidade. Como um arquiteto de soluções pode configurar esse acesso de maneira eficiente e segura?

**A)** Criar uma zona hospedada privada usando o Amazon Route 53 para gerenciar o DNS dentro da VPC.
**B)** Estabelecer uma conexão VPN Site-to-Site da AWS entre a VPC e o bucket S3 para garantir um canal seguro e privado.
**C)** Configurar as instâncias EC2 para usar um gateway NAT para acessar o bucket S3, permitindo que o tráfego saia para a internet de forma controlada.
**D)** Configurar um endpoint VPC do tipo Gateway para o Amazon S3 na VPC, permitindo que o tráfego entre as instâncias EC2 e o bucket S3 permaneça dentro da rede privada da AWS.

## Pergunta 65
Uma empresa está hospedando um aplicativo de comércio eletrônico de três camadas na AWS Cloud. O site é hospedado na Amazon S3 e integrado a uma API que lida com solicitações de vendas. A API é executada em três instâncias Amazon EC2 atrás de um Application Load Balancer (ALB). A aplicação inclui conteúdo estático e dinâmico, e trabalhadores de backend que processam as solicitações de vendas de forma assíncrona. A empresa espera um aumento significativo no tráfego durante lançamentos de novos produtos e deseja garantir que todas as solicitações de vendas sejam processadas com sucesso. O que um arquiteto de soluções deve recomendar para lidar com essa demanda crescente? (Selecione duas.)

**A)** Adicionar uma distribuição Amazon CloudFront para o conteúdo estático. Adicionar uma fila do Amazon SQS para receber solicitações e processá-las posteriormente, além de configurar Auto Scaling para as instâncias EC2 que executam a API.
**B)** Adicionar uma distribuição Amazon CloudFront para o conteúdo dinâmico. Aumentar manualmente o número de instâncias EC2 para lidar com o aumento no tráfego.
**C)** Adicionar uma distribuição Amazon CloudFront para o conteúdo estático e colocar as instâncias EC2 em um grupo de Auto Scaling para iniciar novas instâncias conforme necessário, com base no tráfego de rede.
**D)** Implementar um balanceador de carga adicional para distribuir o tráfego entre as instâncias EC2 e usar Amazon RDS para armazenar as solicitações de vendas.
**E)** Adicionar uma distribuição Amazon CloudFront para o conteúdo dinâmico. Adicionar uma instância Amazon ElastiCache na frente do ALB para reduzir o tráfego da API.
