## Pergunta 1
Uma empresa de jogos está projetando uma arquitetura altamente disponível para sua aplicação. A aplicação opera em um kernel Linux modificado e processa tráfego exclusivamente via protocolo UDP. A empresa precisa garantir que a camada frontal forneça a menor latência possível, roteie o tráfego para o ponto de presença mais próximo do usuário e utilize endereços IP estáticos para as conexões com a aplicação. Qual é a melhor solução para atender a esses requisitos?

**A)** Configurar o Amazon CloudFront para encaminhar solicitações para um Balanceador de Carga de Rede (NLB). Utilizar AWS Lambda para executar a aplicação em um grupo de dimensionamento automático do AWS Application Auto Scaling.
**B)** Configurar o Amazon API Gateway para encaminhar solicitações para um Balanceador de Carga de Aplicativos (ALB). Utilizar instâncias Amazon EC2 para executar a aplicação em um grupo de dimensionamento automático do EC2.
**C)** Configurar o Amazon Route 53 para encaminhar solicitações para um Balanceador de Carga de Aplicativos (ALB). Utilizar AWS Lambda para executar a aplicação no AWS Application Auto Scaling.
**D)** Configurar o AWS Global Accelerator para encaminhar solicitações para um Balanceador de Carga de Rede (NLB). Utilizar instâncias Amazon EC2 para executar a aplicação em um grupo de dimensionamento automático do EC2.

## Pergunta 2
Uma empresa hospeda uma aplicação de análise de website em uma única instância Amazon EC2 On-Demand. O software de análise é escrito em PHP e utiliza um banco de dados MySQL. A aplicação está apresentando sinais de degradação de desempenho durante os horários de maior tráfego e gerando erros 5xx. A empresa precisa de uma solução escalável e econômica para atender à demanda variável de forma transparente. Qual solução atenderá a esses requisitos de maneira mais eficaz em termos de custo?

**A)** Migrar o banco de dados para uma instância de banco de dados Amazon Aurora para MySQL. Criar uma AMI da aplicação web. Aplicar a AMI a um modelo de lançamento. Criar um grupo de dimensionamento automático com o modelo de lançamento. Configurar o modelo de lançamento para usar um Spot Fleet. Anexar um Balanceador de Carga de Aplicativos ao grupo de dimensionamento automático.
**B)** Migrar o banco de dados para uma instância de banco de dados Amazon RDS para MySQL. Criar uma AMI da aplicação web. Usar a AMI para lançar uma segunda instância EC2 On-Demand. Utilizar um Balanceador de Carga de Aplicativos para distribuir a carga para cada instância EC2.
**C)** Migrar o banco de dados para uma instância de banco de dados Amazon RDS para MySQL. Criar uma AMI da aplicação web. Usar a AMI para lançar uma segunda instância EC2 On-Demand. Utilizar o roteamento ponderado do Amazon Route 53 para distribuir a carga entre as duas instâncias EC2.
**D)** Migrar o banco de dados para uma instância de banco de dados Amazon Aurora para MySQL. Criar uma função AWS Lambda para parar a instância EC2 e alterar o tipo de instância. Criar um alarme Amazon CloudWatch para invocar a função Lambda quando a utilização da CPU ultrapassar 75%.

## Pergunta 3
Uma empresa precisa armazenar os resultados de um ensaio médico em um repositório Amazon S3. O repositório deve permitir que alguns cientistas adicionem novos arquivos, enquanto todos os outros usuários devem ter acesso restrito apenas à leitura. Nenhum usuário pode modificar ou excluir qualquer arquivo no repositório. Além disso, a empresa deve garantir que cada arquivo seja mantido no repositório por pelo menos 1 ano após sua criação. Qual solução atenderá a esses requisitos?

**A)** Usar o S3 Object Lock no modo de governança (Governance Mode) com uma retenção legal de 1 ano.
**B)** Criar uma função IAM para restringir todos os usuários de excluir ou alterar objetos no bucket do S3 e usar uma política de bucket para permitir acesso apenas por essa função IAM.
**C)** Usar o S3 Object Lock no modo de conformidade (Compliance Mode) com um período de retenção de 365 dias.
**D)** Configurar o bucket do S3 para invocar uma função AWS Lambda sempre que um objeto for adicionado, e a função rastrear o hash do objeto para detectar alterações e marcar objetos modificados.

## Pergunta 4
Uma empresa hospeda uma aplicação web conteinerizada em servidores locais que processam solicitações. Com o rápido aumento do número de solicitações, os servidores não conseguem mais lidar com a demanda. A empresa deseja migrar a aplicação para a AWS com o mínimo de alterações no código e o menor esforço de desenvolvimento possível. Qual solução atenderá a esses requisitos com o menor esforço operacional?

**A)** Utilize o AWS Fargate com o Amazon Elastic Container Service (Amazon ECS) para executar a aplicação web conteinerizada com Service Auto Scaling. Configure um Application Load Balancer para distribuir as solicitações recebidas.
**B)** Reescreva a aplicação para usar o AWS Lambda com uma das linguagens suportadas. Crie múltiplas funções Lambda para suportar a carga e utilize o Amazon API Gateway como ponto de entrada.
**C)** Implemente uma solução de computação de alto desempenho (HPC), como o AWS ParallelCluster, para criar um cluster que processe as solicitações na escala necessária.
**D)** Use duas instâncias do Amazon EC2 para hospedar a aplicação web conteinerizada. Configure um Application Load Balancer para distribuir as solicitações recebidas entre as instâncias.

## Pergunta 5
Uma empresa global está utilizando o Amazon API Gateway para projetar APIs REST para seus usuários do programa de fidelidade nas regiões us-east-1 e ap-southeast-2. O arquiteto de soluções precisa proteger essas APIs contra ataques de injeção de SQL e scripting entre sites (XSS), garantindo o mínimo esforço administrativo. Qual solução deve ser implementada?

**A)** Configurar o AWS Shield Advanced em ambas as regiões e associar ACLs web regionais a um estágio da API.
**B)** Configurar o AWS WAF em ambas as regiões e associar ACLs web regionais a um estágio da API.
**C)** Configurar o AWS Firewall Manager em ambas as regiões e gerenciar centralmente as regras do AWS WAF.
**D)** Configurar o AWS Shield em ambas as regiões e associar ACLs web regionais a um estágio da API.

## Pergunta 6
Uma empresa deseja migrar uma aplicação existente para a AWS, tornando-a altamente disponível e resiliente. A aplicação, atualmente no data center da empresa, recentemente sofreu perda de dados após uma falha no servidor de banco de dados devido a uma queda de energia. A empresa quer evitar pontos únicos de falha e precisa de uma solução que permita escalar a aplicação conforme a demanda. Qual solução atenderá a esses requisitos?

**A)** Implante os servidores de aplicação usando instâncias do Amazon EC2 em um grupo de Auto Scaling em uma única Zona de Disponibilidade. Implante o banco de dados em uma instância EC2 dedicada e ative a Recuperação Automática do EC2 para o banco de dados.
**B)** Implante os servidores de aplicação usando instâncias do Amazon EC2 em um grupo de Auto Scaling distribuído em várias Zonas de Disponibilidade. Utilize uma instância de banco de dados Amazon RDS com uma réplica de leitura localizada em uma única Zona de Disponibilidade e promova essa réplica para principal em caso de falha.
**C)** Implante os servidores de aplicação usando instâncias do Amazon EC2 em um grupo de Auto Scaling distribuído em várias Zonas de Disponibilidade. Implante servidores de banco de dados primário e secundário em instâncias EC2 em diferentes Zonas de Disponibilidade e utilize o Amazon Elastic Block Store (Amazon EBS) Multi-Attach para criar um armazenamento compartilhado entre as instâncias.
**D)** Implante os servidores de aplicação usando instâncias do Amazon EC2 em um grupo de Auto Scaling distribuído em várias Zonas de Disponibilidade. Utilize uma instância de banco de dados Amazon RDS configurada em Multi-AZ para replicação síncrona entre zonas, garantindo alta disponibilidade e continuidade dos dados.

## Pergunta 7
Uma empresa armazena todos os seus dados na classe de armazenamento Amazon S3 Standard e deseja reduzir os custos de armazenamento. Os dados devem ser mantidos por pelo menos 25 anos. A empresa precisa que os dados dos últimos 2 anos estejam altamente disponíveis e possam ser recuperados rapidamente. Qual solução atenderá a esses requisitos?

**A)** Configurar uma política de ciclo de vida do S3 para transferir objetos imediatamente para o S3 One Zone-Infrequent Access (S3 One Zone-IA) e, após 2 anos, mover para o S3 Glacier Deep Archive.
**B)** Utilizar o S3 Intelligent-Tiering com a opção de arquivamento ativada para mover automaticamente os dados para o S3 Glacier Deep Archive conforme o acesso diminui.
**C)** Configurar uma política de ciclo de vida do S3 para manter os dados na classe Standard por 2 anos e, após esse período, transferi-los para o S3 Glacier Deep Archive para armazenamento de longo prazo.
**D)** Configurar uma política de ciclo de vida do S3 para transferir objetos imediatamente para o S3 Glacier Deep Archive.

## Pergunta 8
Uma empresa utiliza uma organização no AWS Organizations para gerenciar múltiplas contas da AWS, cada uma contendo diferentes aplicações. A empresa configurou uma conta dedicada para monitoramento e deseja visualizar dados de observabilidade, como métricas e logs do Amazon CloudWatch, de todas as contas da organização de maneira centralizada. Qual solução atenderá a esses requisitos de forma mais eficiente e alinhada às melhores práticas da AWS?

**A)** Ativar a funcionalidade de observabilidade intercontas do Amazon CloudWatch para a conta de monitoramento. Em seguida, implantar um modelo AWS CloudFormation fornecido pela conta de monitoramento em cada uma das contas da organização, permitindo o compartilhamento seguro e centralizado dos dados de métricas e logs com a conta de monitoramento.
**B)** Criar um novo usuário IAM na conta de monitoramento e, em cada conta da AWS, criar e anexar uma política IAM que permita esse usuário consultar e visualizar os dados do CloudWatch localmente em cada conta.
**C)** Criar um novo usuário IAM na conta de monitoramento e configurar políticas IAM intercontas em cada conta da organização, anexando essas políticas ao usuário para permitir acesso aos dados do CloudWatch.
**D)** Configurar políticas de controle de serviço (SCPs) na unidade organizacional (OU) raiz do AWS Organizations para permitir que a conta de monitoramento tenha acesso ao CloudWatch em todas as contas da organização.

## Pergunta 9
Uma empresa de jogos possui uma aplicação web que exibe pontuações. A aplicação é executada em instâncias Amazon EC2 atrás de um Balanceador de Carga de Aplicativo (ALB). A aplicação armazena dados em um banco de dados Amazon RDS para MySQL. Os usuários começaram a enfrentar longos atrasos e interrupções causados pelo desempenho de leitura do banco de dados. A empresa deseja melhorar a experiência do usuário minimizando as alterações na arquitetura da aplicação. O que um arquiteto de soluções deve fazer para atender a esses requisitos?

**A)** Utilizar o RDS Proxy entre a aplicação e o banco de dados.
**B)** Utilizar o Amazon ElastiCache na frente do banco de dados.
**C)** Migrar o banco de dados do Amazon RDS para MySQL para o Amazon DynamoDB.
**D)** Migrar a aplicação das instâncias EC2 para o AWS Lambda.

## Pergunta 10
Uma empresa está desenvolvendo um aplicativo voltado para o cliente que terá um banco de dados NoSQL com variação significativa nas operações de leitura e gravação durante diferentes épocas do ano. O arquiteto de soluções precisa projetar uma solução que permita escalabilidade automática, retenção dos registros de auditoria por 7 dias e que garanta um RPO (Objetivo de Ponto de Recuperação) inferior a 5 horas. Qual das soluções abaixo atende a esses requisitos de forma mais adequada?

**A)** Usar o Amazon Aurora MySQL com escalonamento automático. Ativar o parâmetro de auditoria do banco de dados.
**B)** Usar o Amazon RDS com Provisioned IOPS. Ativar o parâmetro de auditoria do banco de dados. Realizar snapshots do banco de dados a cada 5 horas.
**C)** Usar o Amazon Redshift. Configurar escalonamento de concorrência. Ativar o registro de auditoria. Realizar snapshots do banco de dados a cada 4 horas.
**D)** Usar o Amazon DynamoDB com escalonamento automático. Utilizar backups sob demanda e o Amazon DynamoDB Streams para auditoria e recuperação.
**E)** Usar o Amazon DynamoDB com escalonamento automático. Ativar o Point-in-Time Recovery (PITR) para garantir RPO inferior a 5 horas e utilizar o Amazon DynamoDB Streams para auditoria e recuperação.

## Pergunta 11
Uma empresa deseja construir uma infraestrutura escalável de gerenciamento de chaves para permitir que os desenvolvedores criptografem dados em suas aplicações. O arquiteto de soluções deve garantir que a solução minimize a carga operacional. O que ele deve fazer?

**A)** Utilizar autenticação multifatorial (MFA) para proteger as chaves de criptografia.
**B)** Utilizar o AWS Certificate Manager (ACM) para criar, armazenar e atribuir as chaves de criptografia.
**C)** Utilizar o AWS Key Management Service (AWS KMS) para proteger as chaves de criptografia.
**D)** Utilizar uma política do IAM para limitar o escopo de usuários que têm permissões de acesso para proteger as chaves de criptografia.

## Pergunta 12
Uma empresa está desenvolvendo uma aplicação de compartilhamento de arquivos que utilizará o Amazon S3 como armazenamento. A empresa deseja que os arquivos sejam distribuídos por meio de uma distribuição Amazon CloudFront, mas não quer que os arquivos sejam acessíveis diretamente via URL do S3. O que um arquiteto de soluções deve fazer para atender a esses requisitos?

**A)** Criar uma identidade de acesso de origem (Origin Access Identity - OAI). Atribuir a OAI à distribuição CloudFront. Configurar as permissões do bucket S3 para que apenas a OAI tenha permissão de leitura.
**B)** Criar um usuário IAM. Conceder permissão de leitura ao usuário para objetos no bucket S3. Atribuir o usuário ao CloudFront.
**C)** Escrever uma política de bucket S3 que atribui o ID da distribuição CloudFront como Principal e atribui o bucket S3 de destino como o Amazon Resource Name (ARN).
**D)** Escrever políticas individuais para cada bucket S3 para conceder permissão de leitura apenas para acesso via CloudFront.

## Pergunta 13
Uma empresa possui 700 TB de dados de backup armazenados em um NAS no data center local. Esses dados devem ser preservados por sete anos e estarão disponíveis para consultas regulatórias ocasionais. A empresa decidiu transferir os dados para a AWS e deseja concluir a migração em um mês. A conexão de internet pública disponível tem capacidade de 500 Mbps. O arquiteto de soluções deve garantir a migração com o custo mais baixo possível. O que o arquiteto de soluções deve fazer?

**A)** Utilizar o AWS DataSync para transferir os dados e implantar um agente DataSync no local. Utilizar a tarefa DataSync para copiar arquivos do armazenamento NAS no local para o Amazon S3 Glacier.
**B)** Encomendar dispositivos AWS Snowball para transferir os dados. Utilizar uma política de ciclo de vida para transição dos arquivos para o Amazon S3 Glacier Deep Archive.
**C)** Provisionar uma conexão AWS Direct Connect de 500 Mbps e transferir os dados para o Amazon S3. Utilizar uma política de ciclo de vida para transição dos arquivos para o Amazon S3 Glacier Deep Archive.
**D)** Implementar uma conexão VPN entre o data center e a Amazon VPC. Utilizar a AWS CLI para copiar os dados do local para o Amazon S3 Glacier.

## Pergunta 14
Uma empresa global executa seus aplicativos em várias contas da AWS dentro de uma estrutura do AWS Organizations. Esses aplicativos utilizam uploads multipartes para transferir dados para vários buckets do Amazon S3, distribuídos em diferentes regiões da AWS. A empresa precisa gerar relatórios sobre uploads multipartes incompletos para fins de conformidade e otimização de custos. Qual solução atenderá a esses requisitos com o mínimo de sobrecarga operacional?

**A)** Criar um S3 Multi-Region Access Point para consolidar o acesso aos buckets e relatar a contagem de uploads multipartes incompletos em múltiplas regiões.
**B)** Configurar o AWS Config com uma regra personalizada para detectar e relatar uploads multipartes incompletos em buckets do S3.
**C)** Implementar uma política de controle de serviço (SCP) no AWS Organizations para monitorar e relatar a contagem de uploads multipartes incompletos em todas as contas.
**D)** Configurar o S3 Storage Lens para gerar relatórios detalhados sobre a contagem de uploads multipartes incompletos em todos os buckets, incluindo dados agregados por conta e região.

## Pergunta 15
Uma empresa utiliza um sistema de gerenciamento de conteúdo (CMS) popular para seu site corporativo, mas a aplicação de patches e manutenção são onerosas. A empresa deseja redesenhar o site com uma solução que ofereça alta escalabilidade, segurança aprimorada e baixo esforço operacional. O site será atualizado quatro vezes por ano e não precisa de conteúdo dinâmico. Qual combinação de alterações atenderá a esses requisitos com o menor esforço operacional?

**A)** Criar e implementar uma função AWS Lambda para gerenciar e fornecer o conteúdo do site.
**B)** Implementar um AWS WAF (Web Application Firewall) ACL na frente do site para fornecer funcionalidade HTTPS.
**C)** Criar o novo site e implementá-lo usando um grupo de dimensionamento automático de instâncias Amazon EC2 atrás de um Application Load Balancer.
**D)** Criar o novo site e armazená-lo em um bucket do Amazon S3 com hospedagem de site estático habilitada.

## Pergunta 16
Uma empresa possui uma solução de DNS rodando em três instâncias Amazon EC2 atrás de um Network Load Balancer (NLB) na região us-east-1. Recentemente, a empresa expandiu suas operações para a Europa e lançou três novas instâncias EC2 na região eu-west-1, também utilizando um NLB. Agora, a empresa deseja melhorar a distribuição de tráfego global e otimizar a latência para os usuários em ambas as regiões. Qual solução o arquiteto de soluções deve implementar para alcançar esse objetivo?

**A)** Substituir os dois NLBs por Application Load Balancers (ALBs) e usar uma política de roteamento de latência no Amazon Route 53 para direcionar o tráfego para um dos dois ALBs.
**B)** Implementar o AWS Global Accelerator, criando grupos de extremidades (endpoints) nas regiões us-east-1 e eu-west-1, e adicionar os NLBs como extremidades para esses grupos.
**C)** Anexar endereços IP elásticos diretamente às instâncias EC2 e configurar uma política de roteamento geográfico no Amazon Route 53 para direcionar as solicitações diretamente para as instâncias EC2 em cada região.
**D)** Criar uma política de roteamento de geolocalização no Amazon Route 53 para direcionar o tráfego para um dos dois NLBs e, em seguida, usar o Route 53 como origem para uma distribuição do Amazon CloudFront.

## Pergunta 17
Uma empresa precisa armazenar dados no Amazon S3 e deseja garantir que os dados não sejam alterados após serem enviados. A empresa quer que os objetos fiquem inalteráveis até que uma decisão seja tomada para modificá-los, e apenas usuários específicos devem ter permissão para excluí-los. Qual solução o arquiteto de soluções deve implementar para atender a esses requisitos?

**A)** Criar um bucket S3 com S3 Object Lock ativado. Ativar versionamento. Adicionar uma retenção legal (Legal Hold) aos objetos. Configurar permissões específicas nas políticas IAM para que apenas usuários autorizados possam excluir os objetos.
**B)** Criar um bucket S3. Usar o AWS CloudTrail para rastrear eventos de API S3 que modificam os objetos. Após a notificação, restaurar os objetos modificados a partir de versões de backup.
**C)** Criar um cofre S3 Glacier. Aplicar uma política de trava de cofre write-once, read-many (WORM) aos objetos.
**D)** Criar um bucket S3 com S3 Object Lock ativado. Ativar versionamento. Definir um período de retenção de 100 anos. Usar o modo de governança como modo de retenção padrão do bucket S3 para novos objetos.

## Pergunta 18
Uma empresa está executando uma aplicação na AWS composta por três camadas: a camada de ingestão de dados que roda em instâncias Amazon EC2, a interface de usuário que roda no AWS Fargate, e uma API baseada em AWS Lambda. O uso das instâncias EC2 é esporádico e as cargas podem ser interrompidas sem impacto crítico. A demanda para a interface e a camada de API é previsível e consistente ao longo do próximo ano. O arquiteto de soluções precisa propor uma estratégia para otimizar o custo dessa aplicação na AWS. Qual combinação de opções de compra forneceria a solução mais econômica para hospedar essa aplicação? (Selecione duas.)

**A)** Adquirir um Plano de Economia de Instâncias EC2 de 1 ano para a interface e camada de API.
**B)** Utilizar Instâncias On-Demand para a camada de ingestão de dados.
**C)** Adquirir um Plano de Economia de Computação de 1 ano para a interface e camada de API.
**D)** Utilizar Instâncias Spot para a camada de ingestão de dados.
**E)** Adquirir instâncias reservadas All Upfront de 1 ano para a camada de ingestão de dados.

## Pergunta 19
Uma empresa de e-commerce possui um fluxo de finalização de compra que grava o pedido em um banco de dados e chama um serviço de pagamento para processar a transação. No entanto, os usuários estão enfrentando problemas de timeouts durante a finalização da compra, o que os leva a reenviar o formulário, gerando múltiplos pedidos para a mesma transação. Como um arquiteto de soluções deve refatorar o fluxo de trabalho para evitar a duplicação de pedidos?

**A)** Configurar a aplicação para enviar os pedidos ao Amazon Kinesis Data Firehose. O serviço de pagamento deve então recuperar a mensagem do Kinesis Data Firehose e processar o pedido.
**B)** Criar uma regra no AWS CloudTrail para invocar uma função AWS Lambda baseada nos eventos do aplicativo. Usar o Lambda para consultar o banco de dados, chamar o serviço de pagamento e enviar os detalhes do pedido.
**C)** Armazenar o pedido no banco de dados e enviar uma mensagem contendo o número do pedido para uma fila FIFO do Amazon Simple Queue Service (SQS). O serviço de pagamento recupera a mensagem da fila, processa o pedido e exclui a mensagem da fila.
**D)** Armazenar o pedido no banco de dados e enviar uma mensagem ao Amazon Simple Notification Service (SNS), que o serviço de pagamento consultará para processar o pedido.

## Pergunta 20
Uma empresa executa uma aplicação de comércio eletrônico em instâncias Amazon EC2, localizadas atrás de um Balanceador de Carga de Aplicativos (ALB). As instâncias fazem parte de um grupo de Auto Scaling, que ajusta a escala com base na utilização da CPU, operando em várias Zonas de Disponibilidade. O banco de dados da aplicação, MySQL 8.0, está hospedado em uma única instância grande do Amazon EC2. À medida que a carga aumenta, o desempenho do banco de dados degrada rapidamente, com a maioria das solicitações sendo leituras e não transações de gravação. A empresa precisa de uma solução que escale automaticamente o banco de dados para atender a cargas de leitura imprevisíveis, mantendo alta disponibilidade. Qual solução atenderá a esses requisitos?

**A)** Utilizar o Amazon RDS com uma implantação em uma Zona de Disponibilidade única. Configurar o Amazon RDS para adicionar instâncias leitoras em uma Zona de Disponibilidade diferente.
**B)** Utilizar o Amazon Aurora com uma implantação em várias Zonas de Disponibilidade. Configurar o Dimensionamento Automático do Aurora com Réplicas do Aurora.
**C)** Utilizar o Amazon ElastiCache para Memcached com instâncias EC2 Spot.
**D)** Utilizar o Amazon Redshift com um nó único para liderança e funcionalidade de computação.

## Pergunta 21
Uma empresa utiliza o AWS Organizations para criar contas AWS separadas para cada unidade de negócios. Recentemente, o destinatário do email associado à conta raiz perdeu uma notificação importante. Agora, a empresa deseja garantir que todas as notificações futuras enviadas ao email raiz sejam acessíveis para os administradores da conta, sem sobrecarregar outros usuários da organização. Qual é a melhor solução para garantir que todas as notificações futuras sejam recebidas e limitadas aos administradores de conta?

**A)** Configurar todos os endereços de email do usuário raiz da conta AWS como listas de distribuição que vão para alguns administradores que podem responder a alertas. Configurar contatos alternativos da conta AWS no console da AWS Organizations ou programaticamente.
**B)** Configurar o servidor de email da empresa para encaminhar mensagens de email de notificação enviadas para o endereço de email do usuário raiz da conta AWS para todos os usuários na organização.
**C)** Configurar todas as contas AWS existentes e recém-criadas para usar o mesmo endereço de email do usuário raiz. Configurar contatos alternativos da conta AWS no console da AWS Organizations ou programaticamente.
**D)** Configurar todas as mensagens de email do usuário raiz da conta AWS para serem enviadas a um administrador responsável por monitorar alertas e encaminhar esses alertas para os grupos apropriados.

## Pergunta 22
Uma empresa está planejando armazenar dados confidenciais no Amazon S3. Por motivos de conformidade, os dados devem ser criptografados em repouso. Além disso, o uso das chaves de criptografia precisa ser registrado para auditoria e as chaves devem ser rotacionadas anualmente. Qual solução atende a esses requisitos de forma mais eficiente operacionalmente?

**A)** Criptografia do lado do servidor com chaves mestras do cliente (CMKs) do AWS KMS (SSE-KMS) com rotação automática.
**B)** Criptografia do lado do servidor com chaves fornecidas pelo cliente (SSE-C).
**C)** Criptografia do lado do servidor com chaves gerenciadas pelo Amazon S3 (SSE-S3).
**D)** Criptografia do lado do servidor com chaves mestras do cliente (CMKs) do AWS KMS (SSE-KMS) com rotação manual.

## Pergunta 23
Uma empresa possui um trabalho de processamento em lote altamente dinâmico e stateless, que utiliza várias instâncias Amazon EC2 e pode ser interrompido a qualquer momento sem impacto negativo. O trabalho costuma levar mais de 60 minutos para ser concluído. A empresa precisa de uma solução escalável e econômica. O que o arquiteto de soluções deve recomendar?

**A)** Implementar instâncias EC2 On-Demand para garantir disponibilidade contínua e flexibilidade na execução do trabalho.
**B)** Implementar o processamento no AWS Lambda para aproveitar a escalabilidade automática e o modelo serverless.
**C)** Comprar instâncias EC2 Reserved para reduzir custos em cargas de trabalho previsíveis e de longo prazo.
**D)** Implementar instâncias EC2 Spot para aproveitar a economia significativa em cargas de trabalho tolerantes a interrupções.

## Pergunta 24
Uma empresa está executando uma aplicação em instâncias Amazon EC2 distribuídas por várias Zonas de Disponibilidade. As instâncias estão configuradas em um grupo de Auto Scaling e balanceadas por um Application Load Balancer (ALB). A aplicação tem o melhor desempenho quando a utilização da CPU está próxima de 40%. O arquiteto de soluções precisa garantir que o desempenho desejado seja mantido dinamicamente em todas as instâncias. Qual abordagem ele deve adotar?

**A)** Utilizar ações de dimensionamento agendadas para aumentar e diminuir o grupo de Auto Scaling conforme horários pré-definidos.
**B)** Utilizar uma política de dimensionamento simples (simple scaling policy) para ajustar dinamicamente a capacidade do grupo de Auto Scaling com base em alarmes de CPU.
**C)** Utilizar uma função AWS Lambda para monitorar e atualizar manualmente a capacidade desejada do grupo de Auto Scaling com base na utilização da CPU.
**D)** Utilizar uma política de rastreamento de destino (target tracking scaling policy) para dimensionar dinamicamente o grupo de Auto Scaling com base na utilização da CPU em 40%.

## Pergunta 25
Uma empresa deseja executar seus aplicativos sem estado em contêineres na AWS Cloud. Esses aplicativos podem tolerar interrupções na infraestrutura e a empresa busca uma solução que minimize tanto os custos quanto a sobrecarga operacional. Qual solução um arquiteto de soluções deve escolher?

**A)** Utilizar Instâncias On-Demand em um grupo de nós gerenciados pelo Amazon Elastic Kubernetes Service (Amazon EKS).
**B)** Utilizar Instâncias On-Demand em um grupo de Auto Scaling do Amazon EC2 para executar os contêineres de aplicativos.
**C)** Utilizar Instâncias Spot em um grupo de Auto Scaling do Amazon EC2 para executar os contêineres de aplicativos.
**D)** Utilizar Instâncias Spot em um grupo de nós gerenciados pelo Amazon Elastic Kubernetes Service (Amazon EKS).

## Pergunta 26
Uma empresa está migrando seu banco de dados PostgreSQL local para o Amazon Aurora PostgreSQL. O banco de dados local deve permanecer online e sincronizado durante a migração, garantindo que não haja tempo de inatividade significativo. Qual é a melhor estratégia para atender a esses requisitos? (Selecione duas.)

**A)** Criar um servidor de replicação do AWS Database Migration Service (AWS DMS).
**B)** Criar um backup do banco de dados local.
**C)** Converter o esquema do banco de dados usando a AWS Schema Conversion Tool (AWS SCT).
**D)** Criar uma tarefa de replicação contínua no AWS DMS.
**E)** Criar uma regra do Amazon EventBridge (Amazon CloudWatch Events) para monitorar o banco de dados.

## Pergunta 27
Uma equipe de relatórios recebe arquivos diários em um bucket do Amazon S3. Eles desejam mover automaticamente os arquivos para um bucket de análise assim que chegarem no bucket inicial e usar funções Lambda para processar os dados copiados. Além disso, os arquivos de dados devem ser enviados para um pipeline no Amazon SageMaker Pipelines. Qual é a solução com o mínimo overhead operacional?

**A)** Configurar replicação S3 entre os buckets. Criar uma notificação de evento S3 para o bucket de análise do S3. Configurar Lambda e SageMaker Pipelines como destinos da notificação de evento.
**B)** Criar uma função Lambda para copiar os arquivos para o bucket de análise do S3. Criar uma notificação de evento S3 para o bucket de análise. Configurar Lambda e SageMaker Pipelines como destinos da notificação de evento.
**C)** Criar uma função Lambda para copiar os arquivos para o bucket de análise do S3. Configurar o bucket de análise do S3 para enviar notificações de eventos para o Amazon EventBridge (CloudWatch Events). Configurar uma regra ObjectCreated no EventBridge.
**D)** Configurar replicação S3 entre os buckets. Configurar o bucket de análise do S3 para enviar notificações de eventos para o Amazon EventBridge (CloudWatch Events). Configurar uma regra ObjectCreated no EventBridge e configurar Lambda e SageMaker Pipelines como destinos.

## Pergunta 28
Uma empresa está desenvolvendo uma aplicação web que será executada em instâncias Amazon EC2 distribuídas por várias Zonas de Disponibilidade. A aplicação permitirá acesso a um repositório de 800TB de documentos de texto. O arquiteto de soluções deve garantir que o componente de armazenamento possa escalar automaticamente para lidar com picos de demanda, além de atender aos requisitos de custo eficiente. Qual é a melhor solução de armazenamento?

**A)** Amazon Elastic File System (Amazon EFS)
**B)** Amazon Elastic Block Store (Amazon EBS)
**C)** Amazon S3
**D)** Amazon Elasticsearch Service (Amazon ES)

## Pergunta 29
Uma empresa precisa processar grandes volumes de dados com uma carga de trabalho de análise de logs. Esses dados são enviados para um bucket do Amazon S3 e precisam ser processados por uma função Lambda para gerar relatórios diários. A empresa quer garantir alta disponibilidade, baixo custo e escala automática, com o menor esforço operacional possível. Qual solução o arquiteto de soluções deve recomendar?

**A)** Criar instâncias EC2 reservadas para garantir processamento contínuo e custo previsível.
**B)** Criar instâncias EC2 para processar os dados e utilizar o Auto Scaling para garantir escala.
**C)** Utilizar AWS Fargate para executar contêineres de processamento de dados sempre que novos logs forem enviados ao S3.
**D)** Utilizar funções Lambda e configurar o bucket S3 para acionar o Lambda automaticamente quando novos arquivos forem enviados.

## Pergunta 30
Uma empresa executa uma carga de trabalho de computação de alto desempenho (HPC) na AWS. A carga de trabalho exige baixa latência e alto throughput de rede, além de comunicação entre nós fortemente acoplada. As instâncias do Amazon EC2 estão dimensionadas adequadamente para capacidade de computação e armazenamento e são iniciadas usando opções padrão. O que um arquiteto de soluções deveria propor para melhorar o desempenho da carga de trabalho?

**A)** Escolher a reserva de capacidade necessária ao lançar instâncias do Amazon EC2.
**B)** Escolher alocação de instância dedicada ao lançar instâncias do Amazon EC2.
**C)** Escolher um grupo de colocação de cluster ao lançar instâncias do Amazon EC2.
**D)** Escolher um acelerador Elastic Inference ao lançar instâncias do Amazon EC2.

## Pergunta 31
Uma empresa armazena os registros de seus aplicativos em um grupo de logs do Amazon CloudWatch Logs. A nova política exige que todos os registros sejam enviados para o Amazon OpenSearch Service (anteriormente Amazon Elasticsearch Service) em tempo quase real, com o menor esforço operacional possível. Qual solução atende melhor a esse requisito? (Selecione duas.)

**A)** Criar um fluxo de entrega do Amazon Kinesis Data Firehose, configurando o grupo de logs do CloudWatch Logs como origem e o Amazon OpenSearch Service como destino para entrega em tempo quase real.
**B)** Configurar uma assinatura (subscription filter) do CloudWatch Logs para transmitir diretamente os logs para o Amazon OpenSearch Service.
**C)** Criar uma função AWS Lambda acionada pelo grupo de logs do CloudWatch Logs para processar e gravar os registros diretamente no Amazon OpenSearch Service.
**D)** Instalar e configurar o Amazon Kinesis Agent em cada servidor de aplicativos para enviar logs ao Amazon Kinesis Data Streams, que então encaminha os dados para o Amazon OpenSearch Service.

## Pergunta 32
Uma empresa deseja migrar seu data center local para a AWS. Para atender aos requisitos de conformidade, ela só pode utilizar a Região ap-northeast-3. Além disso, os administradores da empresa não têm permissão para criar gateways de internet nas VPCs. Quais soluções atenderão a esses requisitos? (Selecione três.)

**A)** Usar regras no AWS WAF para evitar acesso à internet. Negar acesso a todas as Regiões da AWS, exceto ap-northeast-3, nas configurações da conta AWS.
**B)** Configurar as VPCs sem gateways de internet e usar grupos de segurança e listas de controle de acesso (NACLs) para bloquear tráfego de saída para a internet. Aplicar SCPs para restringir o uso de regiões diferentes de ap-northeast-3.
**C)** Usar o AWS Control Tower para implementar diretrizes de residência de dados que neguem acesso à internet e restrinjam o uso a todas as Regiões da AWS, exceto ap-northeast-3.
**D)** Usar a AWS Organizations para configurar políticas de controle de serviço (SCPs) que impeçam a criação de gateways de internet e neguem acesso a todas as Regiões da AWS, exceto ap-northeast-3.
**E)** Usar o Amazon Route 53 para bloquear o tráfego DNS destinado à internet e restringir o acesso apenas à região ap-northeast-3.
**F)** Usar o AWS Config para ativar regras gerenciadas que detectem e alertem sobre gateways de internet e novos recursos implantados fora da região ap-northeast-3.

## Pergunta 33
Uma aplicação conteinerizada de uma empresa está executando em uma instância Amazon EC2 e precisa baixar certificados de segurança antes de se comunicar com outras aplicações de negócios. A empresa busca uma solução altamente segura para criptografar e descriptografar esses certificados quase em tempo real, além de armazenar os dados criptografados em um armazenamento altamente disponível. Qual solução atende a esses requisitos com o mínimo esforço operacional?

**A)** Criar uma função AWS Lambda que utilize uma biblioteca de criptografia em Python para realizar as operações de criptografia e descriptografia dos certificados. Armazenar a função Lambda em um bucket do Amazon S3.
**B)** Criar uma chave gerenciada pelo cliente no AWS Key Management Service (AWS KMS). Permitir que a função da instância EC2 utilize essa chave KMS para operações de criptografia e descriptografia. Armazenar os dados criptografados no Amazon S3.
**C)** Criar segredos no AWS Secrets Manager para armazenar os certificados criptografados. Atualizar manualmente os certificados conforme necessário e controlar o acesso usando políticas detalhadas do IAM.
**D)** Criar uma chave gerenciada pelo cliente no AWS Key Management Service (AWS KMS). Conceder permissão para que a função da instância EC2 utilize essa chave KMS para operações de criptografia e descriptografia. Armazenar os dados criptografados em volumes do Amazon Elastic Block Store (Amazon EBS).

## Pergunta 34
Uma empresa deseja executar aplicativos sem estado em contêineres na AWS, tolerando interrupções na infraestrutura e com foco em minimizar custos e sobrecarga operacional. O que um arquiteto de soluções deve recomendar?

**A)** Utilizar Amazon ECS com instâncias Spot em um grupo de Auto Scaling do Amazon EC2 para executar os contêineres de aplicativos.
**B)** Utilizar Instâncias Spot em um grupo de nós gerenciados pelo Amazon Elastic Kubernetes Service (Amazon EKS).
**C)** Utilizar Instâncias On-Demand em um grupo de Auto Scaling do Amazon EC2 para executar os contêineres de aplicativos.
**D)** Utilizar Instâncias On-Demand em um grupo de nós gerenciados pelo Amazon Elastic Kubernetes Service (Amazon EKS).

## Pergunta 35
Uma empresa utiliza o Amazon Aurora como banco de dados para sua aplicação global de comércio eletrônico. Durante a execução de relatórios mensais, a aplicação experimenta degradação de desempenho. Ao revisar as métricas no Amazon CloudWatch, o arquiteto de soluções identifica picos significativos nas métricas de ReadIOPS e CPUUtilization. Qual é a solução mais eficaz em termos de custo para resolver esse problema?

**A)** Aumentar os IOPS provisionados na instância do Aurora.
**B)** Migrar o banco de dados Aurora para uma classe de instância maior.
**C)** Migrar os relatórios mensais para uma Réplica do Aurora.
**D)** Migrar os relatórios mensais para o Amazon Redshift.

## Pergunta 36
Uma empresa hospeda um aplicativo de duas camadas em instâncias Amazon EC2 e no Amazon RDS. A demanda do aplicativo varia ao longo do dia, sendo mínima fora do horário comercial e nos fins de semana. Atualmente, as instâncias EC2 estão configuradas em um grupo de Auto Scaling com um mínimo de duas instâncias e um máximo de cinco. O aplicativo precisa estar disponível o tempo todo, mas a empresa deseja reduzir os custos operacionais. Qual solução atende aos requisitos de disponibilidade da forma MAIS eficiente em termos de custos?

**A)** Comprar Planos de Economia de Instâncias EC2 para cobrir cinco instâncias EC2. Comprar uma Instância de Banco de Dados Reservada (Reserved DB Instance) do RDS.
**B)** Comprar duas Instâncias EC2 Reservadas para cobrir a demanda mínima. Usar até três instâncias Spot EC2 adicionais conforme a necessidade para lidar com picos de demanda. Manter o banco de dados RDS em execução com uma Instância de Banco de Dados Reservada (Reserved DB Instance).
**C)** Comprar Planos de Economia de Instâncias EC2 para cobrir duas instâncias EC2. Usar até três instâncias adicionais do EC2 On-Demand conforme necessário. Comprar uma Instância de Banco de Dados Reservada (Reserved DB Instance) do RDS.
**D)** Usar exclusivamente instâncias Spot do EC2 para todas as cinco instâncias. Manter o banco de dados RDS em execução com uma Instância de Banco de Dados Reservada (Reserved DB Instance).

## Pergunta 37
Um arquiteto de soluções está projetando uma VPC com sub-redes públicas e privadas, utilizando blocos CIDR IPv4. Há uma sub-rede pública e uma sub-rede privada em cada uma das três Zonas de Disponibilidade (AZs) para garantir alta disponibilidade. Um gateway de internet é usado para fornecer acesso à internet para as sub-redes públicas, mas as sub-redes privadas precisam de acesso à internet para permitir que as instâncias Amazon EC2 baixem atualizações de software. O que o arquiteto de soluções deve fazer para habilitar o acesso à internet para as sub-redes privadas? (Selecione duas.)

**A)** Criar um gateway de internet apenas de saída em uma das sub-redes públicas. Atualizar a tabela de roteamento das sub-redes privadas para encaminhar o tráfego destinado à internet para esse gateway de internet apenas de saída.
**B)** Criar um segundo gateway de internet em uma das sub-redes privadas. Atualizar a tabela de roteamento das sub-redes privadas para encaminhar o tráfego destinado à internet para esse gateway de internet privado.
**C)** Criar três gateways NAT, um para cada sub-rede pública em cada AZ. Criar uma tabela de roteamento privada para cada AZ que encaminhe o tráfego destinado à internet para o gateway NAT em sua respectiva AZ.
**D)** Criar três instâncias NAT, uma para cada sub-rede privada em cada AZ. Criar uma tabela de roteamento privada para cada AZ que encaminhe o tráfego destinado à internet para a instância NAT correspondente em sua AZ.

## Pergunta 38
Uma empresa está migrando sua infraestrutura local para a AWS e precisa garantir que sua aplicação de mídia entregue conteúdo rapidamente para usuários globais, independentemente da localização geográfica das solicitações. O conteúdo será armazenado em buckets do Amazon S3 e precisa ser armazenado em cache para aumentar a velocidade de acesso dos usuários. Qual solução atende a esses requisitos?

**A)** Implementar o AWS Global Accelerator para conectar os buckets do S3 à aplicação web.
**B)** Usar o AWS DataSync para conectar os buckets do S3 à aplicação web.
**C)** Implementar o Amazon CloudFront para conectar os buckets do S3 aos servidores de borda do CloudFront.
**D)** Usar o Amazon Simple Queue Service (Amazon SQS) para conectar os buckets do S3 à aplicação web.

## Pergunta 39
Uma empresa possui um fluxo de trabalho de ingestão de dados que inclui os seguintes componentes: - Um tópico do Amazon SNS que recebe notificações sobre novas entregas de dados. - Uma função AWS Lambda que processa e armazena esses dados. O fluxo de trabalho de ingestão falha ocasionalmente devido a problemas de conectividade de rede. Quando a falha ocorre, os dados correspondentes não são ingeridos, a menos que a empresa execute manualmente o trabalho novamente. O que um arquiteto de soluções deve fazer para garantir que todas as notificações sejam processadas eventualmente?

**A)** Configurar a função Lambda para implantação em múltiplas Zonas de Disponibilidade (AZs), garantindo alta disponibilidade da função.
**B)** Modificar a configuração da função Lambda para aumentar a alocação de CPU e memória, melhorando o desempenho do processamento.
**C)** Configurar uma fila do Amazon SQS como destino de fallback para o tópico SNS e modificar a função Lambda para consumir mensagens dessa fila, garantindo o processamento eventual das notificações.
**D)** Configurar a política de retry do tópico SNS para aumentar o número de tentativas e o intervalo entre elas, tentando entregar as notificações por mais tempo.

## Pergunta 40
Uma empresa possui um serviço que gera dados de eventos em tempo real. A empresa deseja processar esses dados na AWS conforme são recebidos, mantendo a ordem exata em que os eventos foram gerados. Além disso, a solução deve minimizar a sobrecarga operacional. Como um arquiteto de soluções deve implementar isso?

**A)** Criar uma fila FIFO (First-In-First-Out) do Amazon SQS para armazenar mensagens. Configurar uma função do AWS Lambda para processar mensagens da fila.
**B)** Criar uma fila padrão do Amazon SQS para armazenar mensagens. Configurar uma função do AWS Lambda para processar mensagens da fila de forma independente.
**C)** Criar um tópico do Amazon SNS para entregar notificações contendo payloads para processar. Configurar uma função do AWS Lambda como assinante.
**D)** Criar um tópico do Amazon SNS para entregar notificações contendo payloads para processar. Configurar uma fila do Amazon SQS como assinante.

## Pergunta 41
Uma empresa deseja executar um aplicativo de jogos em instâncias do Amazon EC2 que fazem parte de um grupo de Auto Scaling na AWS. O aplicativo precisa transmitir dados usando pacotes UDP, e a empresa quer garantir que o aplicativo possa escalar automaticamente de acordo com o tráfego. O que um arquiteto de soluções deve fazer para atender a esses requisitos?

**A)** Anexar um Application Load Balancer (ALB) ao grupo de Auto Scaling para gerenciar o tráfego do aplicativo.
**B)** Implantar uma instância NAT configurada com encaminhamento de porta para as instâncias EC2 no grupo de Auto Scaling.
**C)** Implantar um conjunto de registros do Amazon Route 53 com uma política ponderada para direcionar o tráfego entre as instâncias EC2.
**D)** Anexar um Network Load Balancer (NLB) ao grupo de Auto Scaling para distribuir o tráfego UDP entre as instâncias EC2.

## Pergunta 42
Uma empresa de mídia social permite que os usuários façam upload de imagens para seu site, que é executado em instâncias Amazon EC2. Durante as solicitações de upload, o site redimensiona as imagens para um tamanho padrão e as armazena no Amazon S3. No entanto, os usuários estão enfrentando lentidão nas solicitações de upload. A empresa deseja reduzir o acoplamento dentro da aplicação e melhorar o desempenho. Um arquiteto de soluções deve projetar o processo mais eficiente em termos operacionais para uploads de imagens. Quais combinações de ações o arquiteto deve tomar para atender a esses requisitos? (Selecione duas.)

**A)** Configurar a aplicação para fazer upload de imagens no S3 Glacier.
**B)** Criar uma regra do Amazon EventBridge (Eventos do Amazon CloudWatch) que invoque uma função AWS Lambda em um cronograma para redimensionar as imagens enviadas.
**C)** Configurar a aplicação para fazer upload de imagens diretamente do navegador de cada usuário para o Amazon S3 por meio de uma URL de pré-autorização.
**D)** Configurar Notificações de Eventos S3 para invocar uma função AWS Lambda quando uma imagem for carregada. Usar a função para redimensionar a imagem.
**E)** Configurar o servidor web para fazer upload das imagens originais no Amazon S3.

## Pergunta 43
Uma empresa possui um trabalho de extração, transformação e carga (ETL) no AWS Glue que é executado diariamente no mesmo horário. O trabalho processa dados XML armazenados em um bucket do Amazon S3, e novos dados são adicionados ao bucket diariamente. No entanto, o arquiteto de soluções percebe que o AWS Glue está processando todos os dados a cada execução, incluindo dados antigos. O que o arquiteto de soluções deve fazer para evitar que o AWS Glue reprocesse dados antigos?

**A)** Editar o trabalho para excluir os dados do bucket do S3 após o processamento.
**B)** Editar o trabalho configurando o campo NumberOfWorkers para 1.
**C)** Usar uma transformação de aprendizado de máquina (ML) FindMatches no trabalho do AWS Glue.
**D)** Editar o trabalho para usar bookmarks de trabalho (Job Bookmarks) do AWS Glue.

## Pergunta 44
Uma empresa possui um site de vendas de automóveis que armazena suas listagens em um banco de dados no Amazon RDS. Quando um automóvel é vendido, a listagem precisa ser removida do site e as informações devem ser enviadas para vários sistemas de destino. Qual design um arquiteto de soluções deve recomendar para garantir uma arquitetura escalável, resiliente e eficiente na distribuição dessas informações?

**A)** Assinar uma notificação de evento do RDS e enviar para um tópico do Amazon Simple Notification Service (Amazon SNS), que distribui as mensagens para várias filas do Amazon Simple Queue Service (Amazon SQS). Utilizar funções AWS Lambda para consumir as filas e atualizar os sistemas de destino.
**B)** Criar uma função AWS Lambda acionada por atualizações no banco de dados Amazon RDS para enviar as informações para uma fila FIFO do Amazon Simple Queue Service (Amazon SQS), que será consumida pelos sistemas de destino.
**C)** Assinar uma notificação de evento do RDS e enviar para uma fila do Amazon Simple Queue Service (Amazon SQS), que então distribui as mensagens para vários tópicos do Amazon Simple Notification Service (Amazon SNS). Utilizar funções AWS Lambda para atualizar os destinos.
**D)** Criar uma função AWS Lambda acionada por atualizações no banco de dados Amazon RDS para enviar as informações para uma fila padrão do Amazon Simple Queue Service (Amazon SQS), que será consumida pelos sistemas de destino.

## Pergunta 45
Uma empresa possui uma aplicação que é executada em instâncias Amazon EC2 e utiliza um banco de dados Amazon Aurora. As instâncias EC2 atualmente armazenam credenciais de conexão em arquivos locais. A empresa deseja automatizar o gerenciamento de credenciais, reduzindo a sobrecarga operacional e aumentando a segurança. Qual solução deve ser implementada para atender a esses requisitos?

**A)** Utilizar o AWS Systems Manager Parameter Store para armazenar as credenciais e ativar a rotação automática.
**B)** Utilizar o AWS Secrets Manager para armazenar as credenciais e ativar a rotação automática dos segredos.
**C)** Criar um bucket do Amazon S3 para armazenar arquivos criptografados com uma chave do AWS Key Management Service (AWS KMS) e migrar o arquivo de credenciais para esse bucket.
**D)** Criar um volume do Amazon Elastic Block Store (Amazon EBS) criptografado para cada instância EC2 e armazenar as credenciais nesse volume.

## Pergunta 46
Uma empresa deseja migrar sua aplicação para uma arquitetura sem servidor. A aplicação processa grandes volumes de dados armazenados em um bucket do Amazon S3. Esses dados devem ser criptografados e replicados automaticamente para outra região AWS usando a mesma chave mestre. Além disso, a empresa precisa consultar os dados de maneira eficiente com o mínimo de sobrecarga operacional. Qual solução atenderá a esses requisitos?

**A)** Criar um novo bucket S3. Carregar os dados no novo bucket. Usar a Replicação Cross-Region do S3 (CRR) para replicar objetos criptografados para outra região, utilizando criptografia do lado do servidor com chaves multi-região do AWS KMS (SSE-KMS). Utilizar o Amazon Athena para consultar os dados.
**B)** Criar um novo bucket S3. Carregar os dados no novo bucket. Usar a Replicação Cross-Region do S3 (CRR) para replicar objetos criptografados para outra região, utilizando criptografia SSE-KMS multi-região. Utilizar o Amazon RDS para consultar os dados.
**C)** Carregar os dados no bucket S3 existente. Usar a Replicação Cross-Region do S3 (CRR) para replicar objetos criptografados para outra região, utilizando criptografia do lado do servidor com chaves gerenciadas pelo S3 (SSE-S3). Utilizar o Amazon RDS para consultar os dados.
**D)** Carregar os dados no bucket S3 existente. Usar a Replicação Cross-Region do S3 (CRR) para replicar objetos criptografados para outra região, utilizando criptografia SSE-S3. Utilizar o Amazon Athena para consultar os dados.

## Pergunta 47
Uma empresa realiza manutenção mensal em sua infraestrutura AWS e precisa rotacionar regularmente as credenciais de seus bancos de dados Amazon RDS for MySQL, que estão espalhados por várias Regiões da AWS. Qual solução atenderá a esses requisitos com o mínimo de sobrecarga operacional?

**A)** Criptografar as credenciais como segredos usando chaves gerenciadas pelo cliente multi-Região do AWS Key Management Service (AWS KMS). Armazenar os segredos em uma tabela global do Amazon DynamoDB. Utilizar uma função AWS Lambda para recuperar os segredos do DynamoDB e usar a API do RDS para rotacionar as credenciais.
**B)** Armazenar as credenciais como segredos no AWS Systems Manager Parameter Store, criando parâmetros do tipo string segura. Utilizar replicação multi-Região para distribuir os parâmetros e configurar a rotação automática dos segredos em um cronograma.
**C)** Armazenar as credenciais como segredos no AWS Secrets Manager. Utilizar a replicação de segredos multi-Região para distribuir os segredos nas Regiões necessárias. Configurar o AWS Secrets Manager para realizar a rotação automática dos segredos em um cronograma definido.
**D)** Armazenar as credenciais em um bucket do Amazon S3 com criptografia do lado do servidor (SSE) ativada. Utilizar o Amazon EventBridge para disparar uma função AWS Lambda que realize a rotação das credenciais manualmente.

## Pergunta 48
Uma empresa está executando uma aplicação que utiliza uma instância de banco de dados Amazon RDS MySQL. O banco de dados está próximo de atingir o limite de espaço em disco, e o arquiteto de soluções precisa aumentar o espaço de armazenamento sem causar interrupções na aplicação. Qual é a melhor abordagem com o menor esforço operacional para atender a esse requisito?

**A)** Alterar o tipo de armazenamento da instância do banco de dados RDS para Provisioned IOPS (io1/io2) para melhorar a performance de I/O.
**B)** Fazer backup do banco de dados RDS, aumentar manualmente a capacidade de armazenamento, restaurar o banco de dados em uma nova instância e interromper a instância antiga.
**C)** Ativar o dimensionamento automático de armazenamento (storage autoscaling) no Amazon RDS para que o espaço em disco seja expandido automaticamente conforme a necessidade.
**D)** Aumentar o tamanho da instância do banco de dados RDS para uma classe maior, visando melhorar desempenho e capacidade.

## Pergunta 49
Uma empresa está prestes a implantar uma nova carga de trabalho sem servidor utilizando o AWS Lambda. O arquiteto de soluções deve garantir que a função Lambda tenha as permissões corretas, seguindo o princípio do menor privilégio. Uma regra do Amazon EventBridge será responsável por invocar a função. Qual solução atende a esses requisitos?

**A)** Adicionar uma política baseada em recursos à função Lambda com a ação lambda:InvokeFunction e o principal Service:amazonaws.com.
**B)** Adicionar uma política baseada em recursos à função Lambda com a ação lambda:InvokeFunction e o principal '*'.
**C)** Adicionar uma política baseada em recursos à função Lambda com a ação lambda:InvokeFunction e o principal Service:events.amazonaws.com.
**D)** Adicionar uma política baseada em recursos à função Lambda com a ação lambda:* e o principal Service:events.amazonaws.com.

## Pergunta 50
Uma empresa opera um banco de dados Oracle localmente e deseja migrá-lo para a AWS. A migração precisa incluir a atualização para a versão mais recente do Oracle e a configuração de um plano de recuperação de desastres (DR). A solução deve minimizar a sobrecarga operacional, mas ainda permitir acesso ao sistema operacional subjacente para manutenção e personalizações específicas do banco de dados. Qual solução atenderá a esses requisitos?

**A)** Migrar o banco de dados Oracle para o Amazon RDS for Oracle. Criar um banco de dados de espera em outra Zona de Disponibilidade.
**B)** Migrar o banco de dados Oracle para uma instância Amazon EC2. Configurar replicação do banco de dados para uma região AWS diferente.
**C)** Migrar o banco de dados Oracle para o Amazon RDS Custom for Oracle. Criar uma réplica de leitura para o banco de dados em outra região da AWS.
**D)** Migrar o banco de dados Oracle para o Amazon RDS for Oracle. Ativar backups automatizados entre regiões para replicar os snapshots para outra região da AWS.

## Pergunta 51
Uma empresa está migrando uma aplicação de servidores locais para instâncias Amazon EC2. Durante essa migração, o arquiteto de soluções precisa implementar alarmes para métricas de infraestrutura. A empresa não se preocupa com picos curtos de utilização da CPU, desde que sejam breves, mas precisa agir rapidamente se a utilização da CPU ultrapassar 50% enquanto a taxa de leitura em disco (IOPS) também estiver alta. Além disso, a solução deve minimizar falsos alarmes. Qual abordagem o arquiteto de soluções deve seguir para atender a esses requisitos?

**A)** Criar painéis no Amazon CloudWatch para visualizar as métricas e reagir rapidamente a problemas.
**B)** Criar alarmes de métricas únicas no Amazon CloudWatch com múltiplos limites de métricas sempre que possível.
**C)** Criar canários de síntese no Amazon CloudWatch Synthetics para monitorar a aplicação e acionar um alarme.
**D)** Criar alarmes compostos no Amazon CloudWatch sempre que possível.

## Pergunta 52
Uma empresa de mídia está migrando seus sistemas para a AWS Cloud. Ela precisa de 10 TB de armazenamento com alto desempenho de I/O para processamento de vídeo, 300 TB de armazenamento durável para conteúdo de mídia acessado com frequência e 900 TB de armazenamento para arquivos de mídia que raramente são acessados. Qual conjunto de serviços da AWS atenderá melhor a esses requisitos?

**A)** Armazenamento de instância do Amazon EC2 para desempenho máximo, Amazon S3 para armazenamento durável de dados, e Amazon S3 Glacier para armazenamento de arquivo.
**B)** Armazenamento de instância do Amazon EC2 para desempenho máximo, Amazon EFS para armazenamento durável de dados e Amazon S3 para armazenamento de arquivo.
**C)** Amazon EBS para desempenho máximo, Amazon EFS para armazenamento durável de dados, e Amazon S3 Glacier para armazenamento de arquivo.
**D)** Amazon EBS para desempenho máximo, Amazon S3 para armazenamento durável de dados, e Amazon S3 Glacier para armazenamento de arquivo.

## Pergunta 53
Uma empresa recentemente migrou um sistema de processamento de mensagens para a AWS. O sistema recebe mensagens em uma fila Amazon MQ executada em uma instância Amazon EC2. As mensagens são processadas por uma aplicação consumidora em execução em uma instância Amazon EC2, que grava os resultados em um banco de dados MySQL também em execução em uma instância EC2. A empresa deseja garantir alta disponibilidade com baixa complexidade operacional. Qual arquitetura oferece a maior disponibilidade?

**A)** Utilize o Amazon MQ com brokers ativo/standby configurados em duas Zonas de Disponibilidade. Adicione um grupo de Auto Scaling para as instâncias EC2 consumidoras em duas Zonas de Disponibilidade. Utilize o Amazon RDS para MySQL com Multi-AZ ativado.
**B)** Utilize o Amazon MQ com brokers ativo/standby configurados em duas Zonas de Disponibilidade. Adicione uma instância EC2 consumidora adicional em outra Zona de Disponibilidade. Utilize o Amazon RDS para MySQL com Multi-AZ ativado.
**C)** Utilize o Amazon MQ com brokers ativo/standby configurados em duas Zonas de Disponibilidade. Adicione uma instância EC2 consumidora adicional em outra Zona de Disponibilidade. Replicar o banco de dados MySQL para outra Zona de Disponibilidade.
**D)** Adicione um segundo servidor Amazon MQ a outra Zona de Disponibilidade. Adicione uma instância EC2 consumidora adicional em outra Zona de Disponibilidade. Replicar o banco de dados MySQL para outra Zona de Disponibilidade.

## Pergunta 54
Uma empresa está executando uma aplicação web de várias camadas em seu próprio data center. A aplicação é containerizada e roda em múltiplos hosts Linux, conectados a um banco de dados PostgreSQL que contém registros de usuários. A sobrecarga de gerenciamento da infraestrutura está limitando o crescimento da empresa. O arquiteto de soluções foi designado para melhorar essa infraestrutura, aproveitando os serviços da AWS. Quais combinações de ações ele deve tomar para alcançar esse objetivo? (Selecione duas.)

**A)** Migrar o banco de dados PostgreSQL para o Amazon Aurora.
**B)** Configurar uma distribuição Amazon CloudFront para o conteúdo da aplicação web.
**C)** Migrar a aplicação web para ser hospedada no AWS Fargate com o Amazon Elastic Container Service (Amazon ECS).
**D)** Migrar a aplicação web para ser hospedada em instâncias Amazon EC2.
**E)** Configurar o Amazon ElastiCache entre a aplicação web e o banco de dados PostgreSQL.

## Pergunta 55
Uma empresa de registros médicos está executando uma aplicação em instâncias Amazon EC2. A aplicação processa arquivos de dados do cliente armazenados no Amazon S3. Atualmente, as instâncias EC2 estão em sub-redes públicas e acessam o S3 pela internet. Um novo requisito exige que todo o tráfego de rede para transferências de arquivos siga uma rota privada e não passe pela internet. Qual alteração de arquitetura de rede o arquiteto de soluções deve recomendar para atender a esse requisito?

**A)** Configurar o grupo de segurança das instâncias EC2 para restringir o tráfego de saída, permitindo apenas tráfego para a lista de prefixos do S3.
**B)** Criar um gateway NAT. Configurar a tabela de roteamento para as sub-redes públicas para enviar o tráfego para o Amazon S3 por meio do gateway NAT.
**C)** Remover o gateway da internet da VPC. Configurar uma conexão AWS Direct Connect e rotear o tráfego para o Amazon S3 pela conexão Direct Connect.
**D)** Mover as instâncias EC2 para sub-redes privadas. Criar um endpoint VPC para o Amazon S3 e vincular o endpoint à tabela de roteamento das sub-redes privadas.

## Pergunta 56
Um arquiteto de soluções deve projetar uma infraestrutura altamente disponível para um site que utiliza servidores web Windows executados em instâncias Amazon EC2. O site precisa ser protegido contra um ataque DDoS em grande escala, originado de milhares de endereços IP. Qualquer interrupção do serviço é inaceitável. Quais medidas o arquiteto de soluções deve implementar para proteger o site contra esse ataque? (Selecione duas.)

**A)** Usar o AWS Shield Advanced para interromper o ataque DDoS.
**B)** Utilizar uma função AWS Lambda para adicionar automaticamente os endereços IP dos atacantes às ACLs de rede da VPC.
**C)** Usar instâncias EC2 Spot em um grupo de Auto Scaling com uma política de dimensionamento de rastreamento de destino configurada para 80% de utilização de CPU.
**D)** Configurar o Amazon GuardDuty para bloquear automaticamente os atacantes.
**E)** Configurar o site para usar o Amazon CloudFront tanto para conteúdo estático quanto dinâmico.

## Pergunta 57
Uma empresa deseja migrar um data center local para a AWS. O data center hospeda um servidor SFTP que armazena seus dados em um sistema de arquivos baseado em NFS. O servidor contém 200 GB de dados que precisam ser transferidos. O servidor deve ser hospedado em uma instância Amazon EC2 utilizando o Amazon Elastic File System (EFS). Quais etapas combinadas o arquiteto de soluções deve seguir para automatizar essa tarefa? (Selecione duas.)

**A)** Usar o AWS DataSync para criar uma configuração de local (location) adequada para o servidor SFTP local.
**B)** Iniciar a instância EC2 na mesma Zona de Disponibilidade que o sistema de arquivos EFS.
**C)** Criar um volume secundário Amazon Elastic Block Store (Amazon EBS) na instância EC2 para os dados.
**D)** Usar manualmente um comando de cópia do sistema operacional para enviar os dados para a instância EC2.
**E)** Instalar um agente AWS DataSync no data center local.

## Pergunta 58
Uma empresa oferece relatórios de desempenho histórico para download em seu site e deseja uma solução que escale para atender à demanda global de maneira eficiente em termos de custos. A empresa precisa de uma solução que minimize a necessidade de provisionamento de recursos de infraestrutura e forneça tempos de resposta rápidos. Qual combinação de serviços deve ser utilizada para atender a esses requisitos?

**A)** Amazon CloudFront e Amazon S3
**B)** Amazon Route 53 com Balanceadores de Carga de Aplicação internos
**C)** Balanceador de Carga de Aplicação com Amazon EC2 Auto Scaling
**D)** AWS Lambda e Amazon DynamoDB

## Pergunta 59
Uma empresa criou um aplicativo de análise de imagens onde os usuários podem fazer upload de fotos e adicionar molduras às suas imagens. O aplicativo atualmente utiliza uma única instância Amazon EC2 e o Amazon DynamoDB para armazenar os metadados. Com o aumento da popularidade, a empresa espera um crescimento significativo no número de usuários simultâneos, com variações ao longo do dia e da semana. Qual solução atende melhor a esses requisitos, garantindo que o aplicativo possa escalar automaticamente para suportar o aumento na demanda?

**A)** Utilizar o Amazon Kinesis Data Firehose para processar as fotos e armazenar as fotos e metadados.
**B)** Aumentar o número de instâncias EC2 para três. Utilizar volumes do Amazon Elastic Block Store (Amazon EBS) Provisioned IOPS SSD (io2) para armazenar as fotos e metadados.
**C)** Utilizar o AWS Lambda para processar as fotos. Armazenar as fotos no Amazon S3. Manter o Amazon DynamoDB para armazenar os metadados.
**D)** Utilizar o AWS Lambda para processar as fotos. Armazenar as fotos e metadados no Amazon DynamoDB.

## Pergunta 60
Uma empresa deseja garantir que seus usuários sejam direcionados para uma página de erro estática caso o site principal esteja indisponível. O domínio do site principal é gerenciado pelo Amazon Route 53 e aponta para um Application Load Balancer (ALB). A empresa precisa de uma solução simples que minimize alterações na infraestrutura e a sobrecarga operacional. Qual solução atenderá a esses requisitos?

**A)** Atualizar os registros do Route 53 para usar uma política de roteamento de resposta multivalor. Criar um check de integridade. Direcionar o tráfego para o site se o check de integridade for bem-sucedido e para uma página de erro estática hospedada no Amazon S3 se o check falhar.
**B)** Configurar uma configuração de failover ativo-passivo no Route 53. Direcionar o tráfego para uma página de erro estática hospedada em um bucket do Amazon S3 quando os checks de integridade do Route 53 indicarem que o ponto de extremidade do ALB está indisponível.
**C)** Atualizar os registros do Route 53 para usar uma política de roteamento de latência. Adicionar uma página de erro estática hospedada em um bucket do Amazon S3 aos registros para que o tráfego seja enviado para os pontos de extremidade com menor latência.
**D)** Configurar uma configuração ativo-ativo no Route 53 com o ALB e uma instância Amazon EC2 que hospeda uma página de erro estática como pontos de extremidade. Configurar o Route 53 para enviar solicitações para a instância apenas se os checks de integridade falharem para o ALB.

## Pergunta 61
Uma empresa está migrando sua aplicação monolítica hospedada em suas instalações para a AWS. A empresa deseja manter o máximo possível do código frontend e backend, mas quer dividir a aplicação em microserviços para que diferentes equipes possam gerenciá-los de forma independente. Além disso, a solução precisa ser altamente escalável e minimizar a sobrecarga operacional. Qual é a melhor solução para atender a esses requisitos?

**A)** Hospedar a aplicação com o AWS Amplify. Conectar a aplicação a uma API do Amazon API Gateway integrada ao AWS Lambda.
**B)** Hospedar a aplicação no AWS Lambda. Integrar a aplicação com o Amazon API Gateway.
**C)** Hospedar a aplicação no Amazon Elastic Container Service (Amazon ECS). Configurar um Application Load Balancer (ALB) com o Amazon ECS como alvo.
**D)** Hospedar a aplicação em instâncias Amazon EC2. Configurar um Application Load Balancer (ALB) com instâncias EC2 em um grupo de Auto Scaling como alvos.

## Pergunta 62
Uma empresa precisa armazenar arquivos de logs de uma aplicação crítica por 10 anos. A equipe da aplicação acessa frequentemente os logs do último mês para solução de problemas, mas os logs com mais de 1 mês são raramente acessados. A aplicação gera mais de 10 TB de logs mensalmente. Qual solução de armazenamento é a mais eficaz em termos de custo para atender a esses requisitos?

**A)** Armazenar os logs no Amazon CloudWatch Logs. Utilizar políticas de ciclo de vida do Amazon S3 para mover logs com mais de 1 mês para o S3 Glacier Deep Archive.
**B)** Armazenar os logs no Amazon CloudWatch Logs. Utilizar o AWS Backup para mover logs com mais de 1 mês para o S3 Glacier Deep Archive.
**C)** Armazenar os logs no Amazon S3. Utilizar políticas de ciclo de vida do S3 para mover logs com mais de 1 mês para o S3 Glacier Deep Archive.
**D)** Armazenar os logs no Amazon S3. Utilizar o AWS Backup para mover logs com mais de 1 mês para o S3 Glacier Deep Archive.

## Pergunta 63
Uma empresa global hospeda sua aplicação web em instâncias Amazon EC2 atrás de um Application Load Balancer (ALB). A aplicação contém tanto dados estáticos quanto dinâmicos. Os dados estáticos estão armazenados em um bucket Amazon S3. A empresa deseja melhorar o desempenho e reduzir a latência para ambos os tipos de dados (estáticos e dinâmicos) e está usando seu próprio domínio registrado no Amazon Route 53. O que o arquiteto de soluções deve implementar para atingir esses objetivos?

**A)** Criar uma distribuição do Amazon CloudFront que tenha o ALB como origem. Criar um AWS Global Accelerator com o bucket S3 como ponto de extremidade. Usar dois nomes de domínio: um para o CloudFront para conteúdo dinâmico e outro para o Global Accelerator para conteúdo estático.
**B)** Criar uma distribuição do Amazon CloudFront que tenha o bucket S3 e o ALB como origens. Configurar o Route 53 para direcionar o tráfego para a distribuição do CloudFront.
**C)** Criar uma distribuição do Amazon CloudFront que tenha o bucket S3 como origem. Criar um AWS Global Accelerator que tenha o ALB e a distribuição do CloudFront como pontos de extremidade. Usar um nome de domínio personalizado para apontar para o nome DNS do Global Accelerator.
**D)** Criar uma distribuição do Amazon CloudFront que tenha o ALB como origem. Criar um AWS Global Accelerator que tenha o bucket S3 como ponto de extremidade. Configurar o Route 53 para direcionar o tráfego para a distribuição do CloudFront.

## Pergunta 64
Uma empresa executa um site de comércio eletrônico com duas camadas na AWS. A camada web utiliza um balanceador de carga para direcionar o tráfego para instâncias Amazon EC2, e a camada de banco de dados usa uma instância de banco de dados Amazon RDS. As instâncias EC2 e a instância de banco de dados RDS não devem ser expostas à internet pública, mas as instâncias EC2 precisam de acesso à internet para processar pagamentos por meio de um serviço web de terceiros. A aplicação também deve ter alta disponibilidade. Quais configurações atenderão a esses requisitos? (Selecione duas.)

**A)** Configurar uma VPC com duas sub-redes públicas, duas sub-redes privadas e dois gateways NAT em duas Zonas de Disponibilidade. Implementar um Balanceador de Carga de Aplicações (Application Load Balancer) nas sub-redes públicas.
**B)** Usar um grupo de Auto Scaling para iniciar as instâncias EC2 em sub-redes públicas em duas Zonas de Disponibilidade. Implementar uma instância de banco de dados RDS Multi-AZ em sub-redes privadas.
**C)** Usar um grupo de Auto Scaling para iniciar as instâncias EC2 em sub-redes privadas. Implementar uma instância de banco de dados RDS Multi-AZ em sub-redes privadas.
**D)** Configurar uma VPC com uma sub-rede pública, uma sub-rede privada e dois gateways NAT em duas Zonas de Disponibilidade. Implementar um Balanceador de Carga de Aplicações (Application Load Balancer) na sub-rede pública.
**E)** Configurar uma VPC com duas sub-redes privadas e dois gateways NAT em duas Zonas de Disponibilidade. Implementar um Balanceador de Carga de Aplicações (Application Load Balancer) nas sub-redes privadas.

## Pergunta 65
Uma empresa executa uma aplicação de comércio eletrônico na AWS. A cada novo pedido, uma mensagem é publicada em uma fila RabbitMQ, que está em execução em uma instância Amazon EC2 em uma única Zona de Disponibilidade (AZ). Essas mensagens são processadas por outra aplicação em uma segunda instância EC2, que armazena os detalhes do pedido em um banco de dados PostgreSQL em uma terceira instância EC2. Todas as instâncias EC2 estão na mesma AZ. A empresa deseja redesenhar essa arquitetura para garantir maior disponibilidade com o menor overhead operacional. O que o arquiteto de soluções deve fazer para atender a esses requisitos?

**A)** Migrar a fila para um par redundante (ativo/standby) de instâncias RabbitMQ no Amazon MQ. Criar um grupo de dimensionamento automático Multi-AZ para as instâncias EC2 que hospedam a aplicação. Criar outro grupo de dimensionamento automático Multi-AZ para as instâncias EC2 que hospedam o banco de dados PostgreSQL.
**B)** Migrar a fila para um par redundante (ativo/standby) de instâncias RabbitMQ no Amazon MQ. Criar um grupo de dimensionamento automático Multi-AZ para as instâncias EC2 que hospedam a aplicação. Migrar o banco de dados para ser executado em uma implantação Multi-AZ do Amazon RDS para PostgreSQL.
**C)** Criar um grupo de dimensionamento automático Multi-AZ para as instâncias EC2 que hospedam a fila RabbitMQ. Criar outro grupo de dimensionamento automático Multi-AZ para as instâncias EC2 que hospedam a aplicação. Criar um terceiro grupo de dimensionamento automático Multi-AZ para as instâncias EC2 que hospedam o banco de dados PostgreSQL.
**D)** Criar um grupo de dimensionamento automático Multi-AZ para as instâncias EC2 que hospedam a fila RabbitMQ. Criar outro grupo de dimensionamento automático Multi-AZ para as instâncias EC2 que hospedam a aplicação. Migrar o banco de dados para ser executado em uma implantação Multi-AZ do Amazon RDS para PostgreSQL.
