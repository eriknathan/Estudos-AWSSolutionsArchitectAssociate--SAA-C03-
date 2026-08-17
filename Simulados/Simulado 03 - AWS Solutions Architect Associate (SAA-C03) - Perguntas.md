## Pergunta 1
Um administrador da AWS implementou uma política de controle de acesso no IAM para um grupo de usuários que precisam gerenciar instâncias do Amazon EC2. A política especifica que os usuários podem encerrar instâncias EC2, exceto na região us-west-2, se o endereço IP de origem for 192.168.1.100. Qual é o efeito dessa política? (Selecione duas.)

**A)** Os usuários não podem encerrar instâncias EC2 na região us-west-2 quando o IP de origem do usuário for 192.168.1.100.
**B)** Os usuários não podem encerrar instâncias EC2 em nenhuma região se estiverem usando o IP 192.168.1.100.
**C)** Os usuários podem encerrar instâncias EC2 com o endereço IP 192.168.1.101 na região us-west-2.
**D)** Os usuários podem encerrar instâncias EC2 em qualquer região, independentemente do endereço IP de origem.
**E)** Os usuários podem encerrar instâncias EC2 em todas as regiões, exceto na us-west-2 quando o IP de origem for 192.168.1.100.

## Pergunta 2
Um hospital implantou recentemente uma API RESTful usando Amazon API Gateway e AWS Lambda. Essa API permite o upload de relatórios médicos em formato PDF e JPEG. O hospital precisa identificar informações de saúde protegidas (PHI) nesses relatórios e implementar essa solução com o menor esforço operacional possível. Qual solução atenderá melhor a esses requisitos?

**A)** Use bibliotecas Python existentes para extrair o texto dos relatórios e identificar as PHI a partir do texto extraído.
**B)** Use o Amazon Rekognition para extrair o texto dos relatórios. Use o Amazon Comprehend Medical para identificar as PHI a partir do texto extraído.
**C)** Use o Amazon Textract para extrair o texto dos relatórios. Use o Amazon Comprehend Medical para identificar as PHI a partir do texto extraído.
**D)** Use o Amazon Textract para extrair o texto dos relatórios. Use o Amazon SageMaker para identificar as PHI a partir do texto extraído.

## Pergunta 3
Uma empresa possui um aplicativo que permite que usuários em sua sede acessem dados de produtos armazenados em uma instância Amazon RDS MySQL. A equipe de operações identificou que a lentidão no desempenho do aplicativo se deve ao alto volume de consultas de leitura. Para otimizar rapidamente o desempenho do aplicativo, um arquiteto de soluções deve separar o tráfego de leitura do tráfego de gravação. O que o arquiteto de soluções deve recomendar?

**A)** Altere o banco de dados existente para uma implantação Multi-AZ. Atenda às solicitações de leitura da zona de disponibilidade primária.
**B)** Crie réplicas de leitura para o banco de dados. Configure as réplicas de leitura com metade dos recursos de computação e armazenamento do banco de dados de origem.
**C)** Crie réplicas de leitura para o banco de dados. Configure as réplicas de leitura com os mesmos recursos de computação e armazenamento do banco de dados de origem.
**D)** Altere o banco de dados existente para uma implantação Multi-AZ. Atenda às solicitações de leitura da zona de disponibilidade secundária.

## Pergunta 4
Uma empresa executa um aplicativo HTTP por trás de um Network Load Balancer (NLB). O grupo de destino do NLB está configurado para usar um grupo de Auto Scaling com várias instâncias EC2 que executam o serviço web. A empresa notou que o NLB não está detectando erros HTTP no aplicativo e, atualmente, as instâncias EC2 precisam ser reiniciadas manualmente em caso de falhas. A empresa deseja melhorar a disponibilidade do aplicativo sem escrever scripts ou código personalizados. O que um arquiteto de soluções deve recomendar para atender a esses requisitos?

**A)** Substitua o Network Load Balancer (NLB) por um Application Load Balancer (ALB). Habilite verificações de integridade HTTP configurando a URL do endpoint do aplicativo para monitoramento. Em seguida, configure políticas de Auto Scaling para substituir automaticamente instâncias EC2 que falharem nas verificações de integridade, garantindo alta disponibilidade sem necessidade de scripts personalizados.
**B)** Adicione um cron job nas instâncias EC2 para verificar periodicamente os logs do aplicativo localmente e reiniciar o serviço automaticamente caso sejam detectados erros HTTP.
**C)** Habilite verificações de integridade HTTP diretamente no Network Load Balancer (NLB) fornecendo a URL do aplicativo para monitoramento.
**D)** Crie um alarme no Amazon CloudWatch que monitore a métrica UnhealthyHostCount do NLB e configure uma ação de Auto Scaling para substituir instâncias EC2 quando o alarme for acionado.

## Pergunta 5
Uma empresa de processamento de imagens possui um aplicativo web onde os usuários fazem upload de imagens para um bucket Amazon S3. As notificações de eventos do S3 estão configuradas para publicar eventos de criação de objetos em uma fila padrão do Amazon Simple Queue Service (Amazon SQS). Essa fila serve como fonte de eventos para uma função AWS Lambda que processa as imagens e envia os resultados por e-mail aos usuários. Recentemente, os usuários relataram receber várias mensagens de e-mail para cada imagem enviada. Um arquiteto de soluções identificou que a função Lambda está sendo invocada mais de uma vez devido a mensagens SQS duplicadas. O que o arquiteto de soluções deve fazer para resolver esse problema com o menor esforço operacional?

**A)** Altere a fila padrão do SQS para uma fila FIFO do SQS. Use o ID de desduplicação de mensagens para descartar mensagens duplicadas.
**B)** Aumente o tempo de visibilidade (visibility timeout) na fila SQS para um valor maior que o tempo total de execução da função Lambda e o tempo limite da janela de lote.
**C)** Modifique a função Lambda para excluir cada mensagem da fila SQS imediatamente após a mensagem ser lida, antes de processá-la.
**D)** Configure long polling na fila SQS aumentando o tempo de espera do ReceiveMessage para 30 segundos.

## Pergunta 6
Uma empresa possui 50 TB de dados para relatórios armazenados on-premises. A empresa deseja mover esses dados para a AWS e pausará temporariamente seu aplicativo de transformação de dados até que a transferência esteja concluída. O data center não possui largura de banda de rede disponível para suportar cargas de trabalho adicionais, e o processo de transferência precisa começar rapidamente. O arquiteto de soluções deve transferir os dados e garantir que a tarefa de transformação continue rodando na AWS. Qual solução atenderá a esses requisitos com o MENOR esforço operacional?

**A)** Solicite um dispositivo AWS Snowball Edge Storage Optimized para mover os dados.
**B)** Use o AWS DataSync para mover os dados.
**C)** Solicite um dispositivo AWS Snowcone para mover os dados.
**D)** Solicite um dispositivo AWS Snowball Edge Storage Optimized com capacidade de computação EC2 integrada para executar a transformação de dados localmente durante a transferência.

## Pergunta 7
Uma empresa está planejando expandir sua infraestrutura local para a AWS usando uma arquitetura híbrida. A empresa precisa de uma conexão confiável e de baixa latência com a AWS para processar cargas de trabalho críticas. No entanto, para reduzir custos, a empresa está disposta a aceitar uma conexão de backup com maior latência caso a conexão principal falhe. Qual é a melhor solução para garantir a alta disponibilidade da conexão, minimizando os custos?

**A)** Provisione uma conexão de túnel VPN para uma região para conectividade privada. Provisione um segundo túnel VPN como backup caso a conexão VPN primária falhe.
**B)** Provisione uma conexão AWS Direct Connect para uma região. Provisione uma conexão VPN como backup caso a conexão primária do Direct Connect falhe.
**C)** Provisione uma conexão AWS Direct Connect para uma região. Use o atributo de failover do Direct Connect da AWS CLI para criar automaticamente uma conexão de backup caso a conexão Direct Connect primária falhe.
**D)** Provisione uma conexão AWS Direct Connect para uma região. Provisione uma segunda conexão Direct Connect para a mesma região como backup, caso a conexão Direct Connect primária falhe.

## Pergunta 8
Uma empresa possui um aplicativo que gera um grande volume de arquivos, cada um com aproximadamente 5 MB. Esses arquivos são armazenados no Amazon S3 e a política da empresa exige que sejam mantidos por 4 anos antes de serem excluídos. Os dados são críticos para o negócio e devem estar imediatamente acessíveis. Os arquivos são frequentemente acessados nos primeiros 30 dias após a criação, mas raramente depois desse período. Qual é a solução de armazenamento mais econômica que atende a esses requisitos?

**A)** Criar uma política de ciclo de vida no bucket S3 para mover os arquivos do S3 Standard para o S3 Glacier 30 dias após a criação do objeto e excluí-los 4 anos após a criação.
**B)** Criar uma política de ciclo de vida no bucket S3 para mover os arquivos do S3 Standard para o S3 Standard-Infrequent Access (S3 Standard-IA) 30 dias após a criação do objeto e, após 4 anos, movê-los para o S3 Glacier.
**C)** Criar uma política de ciclo de vida no bucket S3 para mover os arquivos do S3 Standard para o S3 Standard-Infrequent Access (S3 Standard-IA) 30 dias após a criação do objeto e excluí-los 4 anos após a criação.
**D)** Criar uma política de ciclo de vida no bucket S3 para mover os arquivos do S3 Standard para o S3 One Zone-Infrequent Access (S3 One Zone-IA) 30 dias após a criação do objeto e excluí-los 4 anos após a criação.

## Pergunta 9
Uma empresa possui mais de 5 TB de dados armazenados em servidores de arquivos Windows locais. Usuários e aplicativos acessam esses dados diariamente. À medida que a empresa move suas cargas de trabalho para a AWS, ela precisa de uma solução que ofereça acesso ao armazenamento de arquivos, tanto na AWS quanto localmente, com latência mínima. Além disso, a solução deve minimizar o esforço operacional e não exigir mudanças significativas nos padrões de acesso aos arquivos existentes. A empresa utiliza uma conexão VPN site-to-site para conectividade com a AWS. O que um arquiteto de soluções deve recomendar para atender a esses requisitos?

**A)** Implante e configure o Amazon FSx for Windows File Server na AWS. Implante e configure um Amazon FSx File Gateway on-premises. Mova os dados dos arquivos locais para o FSx File Gateway. Configure as cargas de trabalho na nuvem para usar o FSx for Windows File Server e as cargas locais para usar o FSx File Gateway.
**B)** Implemente e configure o Amazon FSx for Windows File Server na AWS. Mova os dados dos arquivos locais para o FSx for Windows File Server. Reconfigure as cargas de trabalho para usar o FSx for Windows File Server na AWS.
**C)** Implemente e configure um Amazon S3 File Gateway on-premises. Mova os dados dos arquivos locais para o S3 File Gateway. Reconfigure as cargas de trabalho on-premises e na nuvem para usar o S3 File Gateway.
**D)** Implemente e configure um Amazon S3 File Gateway on-premises. Mova os dados dos arquivos locais para o Amazon S3. Reconfigure as cargas de trabalho para acessar diretamente o Amazon S3 ou o S3 File Gateway, conforme a localização da carga de trabalho.

## Pergunta 10
Uma empresa está desenvolvendo um aplicativo web de dois níveis na AWS. O aplicativo está implantado em uma instância Amazon EC2, que se conecta a um banco de dados Amazon RDS. A empresa deseja evitar a codificação das credenciais do banco de dados no código do aplicativo e implementar uma solução que permita a rotação automática das credenciais do banco de dados a cada 30 dias. Qual solução atende a esses requisitos com o menor esforço operacional?

**A)** Armazene as credenciais do banco de dados em um bucket Amazon S3 criptografado. Utilize uma função AWS Lambda para verificar e atualizar as credenciais mensalmente.
**B)** Armazene as credenciais do banco de dados no AWS Secrets Manager. Ative a rotação automática para o segredo e anexe a permissão necessária ao papel da instância EC2 para acessar o segredo.
**C)** Armazene as credenciais do banco de dados como parâmetros criptografados no AWS Systems Manager Parameter Store. Programe uma função AWS Lambda para atualizar as credenciais mensalmente.
**D)** Armazene as credenciais do banco de dados em um arquivo de configuração dentro da instância EC2. Use um script cron para atualizar manualmente as credenciais a cada 30 dias.

## Pergunta 11
Uma empresa possui diversos servidores web que precisam acessar frequentemente uma instância Amazon RDS PostgreSQL em configuração Multi-AZ. Para garantir a segurança das conexões, a empresa deseja um método eficiente para que os servidores web se conectem ao banco de dados, além de atender ao requisito de segurança de rotacionar as credenciais de usuário com regularidade. Qual solução atende a esses requisitos?

**A)** Armazene as credenciais do usuário do banco de dados no AWS Secrets Manager. Conceda as permissões necessárias do IAM para permitir que os servidores web acessem o AWS Secrets Manager de forma segura e automatizada.
**B)** Armazene as credenciais do usuário do banco de dados no AWS Systems Manager OpsCenter. Conceda as permissões necessárias do IAM para que os servidores web acessem o OpsCenter e recuperem as credenciais.
**C)** Armazene as credenciais do usuário do banco de dados em um bucket Amazon S3 seguro. Conceda as permissões IAM necessárias para que os servidores web recuperem as credenciais e acessem o banco de dados.
**D)** Armazene as credenciais do usuário do banco de dados em arquivos criptografados com o AWS Key Management Service (AWS KMS) no sistema de arquivos local dos servidores web. Os servidores web devem descriptografar os arquivos para acessar o banco de dados.

## Pergunta 12
Uma empresa está utilizando um banco de dados Amazon RDS em Single-AZ para armazenar dados públicos de filmes. Diariamente, um script automatizado executa consultas para calcular o número de novos filmes adicionados, e os resultados devem ser reportados durante o horário comercial. Entretanto, a equipe de desenvolvimento enfrenta problemas de desempenho no banco de dados enquanto o script está em execução. Qual solução o arquiteto de soluções deve propor para resolver esse problema com o menor esforço operacional possível?

**A)** Modificar a instância do banco de dados para uma implantação Multi-AZ para aumentar a disponibilidade.
**B)** Orientar a equipe de desenvolvimento a exportar manualmente os dados do banco ao final de cada dia para análise posterior.
**C)** Criar uma réplica de leitura do banco de dados e configurar o script para executar suas consultas exclusivamente nessa réplica.
**D)** Utilizar o Amazon ElastiCache para armazenar em cache as consultas frequentes realizadas pelo script no banco de dados.

## Pergunta 13
Uma empresa de registros médicos está hospedando um aplicativo em instâncias Amazon EC2. O aplicativo processa arquivos de dados de clientes que são armazenados no Amazon S3. As instâncias EC2 estão em sub-redes públicas e acessam o Amazon S3 pela internet. Um novo requisito exige que todo o tráfego de rede para o S3 siga uma rota privada, sem passar pela internet. Qual arquitetura de rede um arquiteto de soluções deve implementar para atender a esse requisito?

**A)** Criar um gateway NAT e configurar a tabela de rotas das sub-redes públicas para enviar o tráfego destinado ao Amazon S3 através do gateway NAT.
**B)** Mover as instâncias EC2 para sub-redes privadas. Criar um endpoint VPC para o Amazon S3 e associar esse endpoint à tabela de rotas das sub-redes privadas, garantindo que todo o tráfego para o S3 seja roteado internamente pela rede da AWS, sem passar pela internet.
**C)** Configurar o grupo de segurança das instâncias EC2 para restringir o tráfego de saída, permitindo somente conexões para os prefixos de rede do Amazon S3, mantendo as instâncias em sub-redes públicas.
**D)** Remover o gateway de internet do VPC. Configurar uma conexão AWS Direct Connect e rotear o tráfego para o Amazon S3 através dessa conexão privada.

## Pergunta 14
Uma empresa está implementando uma solução de armazenamento compartilhado para um aplicativo de análise de dados em grande escala, que será hospedado em um data center on-premises. A empresa precisa da capacidade de usar clientes Lustre para acessar os dados e deseja que a solução seja totalmente gerenciada. Qual solução atende a esses requisitos?

**A)** Crie um sistema de arquivos Amazon Elastic File System (Amazon EFS) e configure-o para suportar Lustre. Anexe o sistema de arquivos ao servidor de origem e conecte o servidor de aplicação ao sistema de arquivos.
**B)** Crie um sistema de arquivos Amazon FSx for Lustre. Anexe o sistema de arquivos ao servidor de origem e conecte o servidor de aplicação ao sistema de arquivos.
**C)** Crie uma instância Amazon EC2 Windows. Instale e configure uma função de compartilhamento de arquivos Windows na instância. Conecte o servidor de aplicativos ao compartilhamento de arquivos.
**D)** Crie um gateway de arquivo AWS Storage Gateway. Crie um compartilhamento de arquivos que use o protocolo de cliente necessário e conecte o servidor de aplicativos ao compartilhamento de arquivos.

## Pergunta 15
Uma empresa executa sua infraestrutura na AWS e possui uma base de 700.000 usuários registrados em seu aplicativo de gerenciamento de documentos. A empresa deseja lançar um novo produto que converte grandes arquivos .pdf (com tamanho médio de 5 MB) em arquivos de imagem .jpg. O arquiteto de soluções deve projetar uma solução escalável e econômica para armazenar tanto os arquivos originais .pdf quanto os arquivos convertidos .jpg, considerando o rápido crescimento da demanda. Qual solução atende a esses requisitos de forma mais econômica?

**A)** Salve os arquivos .pdf no Amazon DynamoDB. Use o recurso DynamoDB Streams para invocar uma função AWS Lambda para converter os arquivos para o formato .jpg e armazená-los de volta no DynamoDB.
**B)** Carregue os arquivos .pdf em uma aplicação AWS Elastic Beanstalk que inclui instâncias Amazon EC2, armazenamento Amazon Elastic Block Store (Amazon EBS) e um grupo de Auto Scaling. Use um programa nas instâncias EC2 para converter os arquivos para o formato .jpg. Salve os arquivos .pdf e os arquivos .jpg no armazenamento EBS.
**C)** Carregue os arquivos .pdf em uma aplicação AWS Elastic Beanstalk que inclui instâncias Amazon EC2, armazenamento Amazon Elastic File System (Amazon EFS) e um grupo de Auto Scaling. Use um programa nas instâncias EC2 para converter os arquivos para o formato .jpg. Salve os arquivos .pdf e os arquivos .jpg no armazenamento EFS.
**D)** Salve os arquivos .pdf no Amazon S3. Configure um evento S3 PUT para invocar uma função AWS Lambda para converter os arquivos para o formato .jpg e armazená-los de volta no Amazon S3.

## Pergunta 16
Uma empresa está executando um aplicativo web crítico em instâncias Amazon EC2 atrás de um Application Load Balancer. As instâncias EC2 estão em um grupo de Auto Scaling. O aplicativo usa um banco de dados Amazon Aurora PostgreSQL implantado em uma única zona de disponibilidade. A empresa deseja garantir alta disponibilidade para o aplicativo, minimizando o tempo de inatividade e a perda de dados. Qual é a solução mais apropriada com o menor esforço operacional?

**A)** Distribua as instâncias EC2 em diferentes regiões da AWS. Use verificações de integridade do Amazon Route 53 para redirecionar o tráfego. Configure replicação cross-region do Aurora PostgreSQL.
**B)** Configure o grupo de Auto Scaling para usar múltiplas zonas de disponibilidade. Configure o banco de dados Aurora PostgreSQL em modo Multi-AZ com failover automático. Utilize o Amazon RDS Proxy para gerenciar conexões ao banco de dados.
**C)** Configure o grupo de Auto Scaling para usar uma única zona de disponibilidade. Gere snapshots horários do banco de dados Aurora. Recupere o banco de dados a partir dos snapshots em caso de falha.
**D)** Configure o grupo de Auto Scaling para usar múltiplas regiões da AWS. Armazene os dados do aplicativo no Amazon S3. Use notificações de eventos do S3 para disparar funções AWS Lambda que escrevem os dados no banco de dados.

## Pergunta 17
Uma empresa está desenvolvendo um aplicativo que permite aos usuários fazer upload de pequenos arquivos no Amazon S3. Após o upload, cada arquivo deve passar por um processamento simples que converte os dados em formato JSON para análises futuras. O processamento precisa ser feito rapidamente após o upload. A demanda de uploads varia, com alguns dias apresentando um alto volume de arquivos e outros com poucos ou nenhum arquivo. Qual solução atende a esses requisitos com o menor esforço operacional?

**A)** Configure o Amazon S3 para enviar uma notificação de evento para uma fila Amazon Simple Queue Service (Amazon SQS). Use instâncias Amazon EC2 para ler da fila e processar os dados. Armazene o arquivo JSON resultante no Amazon DynamoDB.
**B)** Configure o Amazon EMR para ler arquivos de texto do Amazon S3. Execute scripts de processamento para transformar os dados. Armazene o arquivo JSON resultante em um cluster de banco de dados Amazon Aurora.
**C)** Configure o Amazon EventBridge (Amazon CloudWatch Events) para enviar um evento para o Amazon Kinesis Data Streams quando um novo arquivo for carregado. Use uma função AWS Lambda para consumir o evento do stream e processar os dados. Armazene o arquivo JSON resultante em um cluster Amazon Aurora.
**D)** Configure o Amazon S3 para enviar uma notificação de evento para uma fila Amazon Simple Queue Service (Amazon SQS). Use uma função AWS Lambda para ler da fila e processar os dados. Armazene o arquivo JSON resultante no Amazon DynamoDB.

## Pergunta 18
Uma empresa está utilizando funções AWS Lambda invocadas por uma API Amazon API Gateway para processar e salvar dados de clientes em um banco de dados Amazon Aurora MySQL. Durante as atualizações do banco de dados, as funções Lambda não conseguem estabelecer conexão, o que resulta na perda temporária de dados dos clientes. Um arquiteto de soluções precisa projetar uma solução que armazene temporariamente os dados dos clientes durante as atualizações do banco de dados. Qual solução atende melhor a esses requisitos?

**A)** Persista os dados do cliente no armazenamento local efêmero da função Lambda e configure funções Lambda adicionais para escanear esse armazenamento local e salvar os dados no banco de dados posteriormente.
**B)** Aumente o tempo de execução das funções Lambda ao máximo e implemente um mecanismo de retry no código para tentar armazenar os dados do cliente no banco de dados repetidamente até o sucesso.
**C)** Provisione um proxy Amazon RDS para atuar como intermediário entre as funções Lambda e o banco de dados Aurora. Configure as funções Lambda para se conectar ao proxy RDS para gerenciar conexões de forma eficiente.
**D)** Armazene os dados do cliente em uma fila Amazon Simple Queue Service (Amazon SQS) FIFO. Crie uma nova função Lambda que consome a fila e grava os dados no banco de dados assim que ele estiver disponível.

## Pergunta 19
Uma empresa gera 15 TB de dados diariamente de sensores IoT instalados em várias fábricas ao redor do país. Os dados são armazenados em um sistema de arquivos local e a empresa deseja transferir essas informações para o Amazon S3 para análise em tempo real. A segurança na transferência é fundamental, pois os dados incluem informações confidenciais. Qual solução oferece a transferência de dados mais segura e confiável?

**A)** AWS DataSync sobre AWS Direct Connect
**B)** AWS Database Migration Service (AWS DMS) sobre internet pública
**C)** AWS DataSync pela internet pública
**D)** AWS Database Migration Service (AWS DMS) sobre AWS Direct Connect

## Pergunta 20
Uma empresa precisa armazenar dados no Amazon S3 e deve garantir que esses dados não possam ser alterados ou excluídos durante um período específico. A empresa deseja que novos objetos carregados no Amazon S3 permaneçam imutáveis por um tempo indefinido até que a empresa decida modificá-los. Além disso, somente usuários designados na conta AWS da empresa devem ter a permissão para excluir esses objetos. Qual solução um arquiteto de soluções deve implementar para atender a esses requisitos?

**A)** Crie um bucket S3 com S3 Object Lock habilitado. Habilite o versionamento. Defina o modo de retenção Compliance para garantir imutabilidade. Adicione uma retenção legal (Legal Hold) aos objetos. Conceda permissões IAM específicas, incluindo s3:GetObjectLegalHold e s3:DeleteObject, somente aos usuários designados para que possam remover o Legal Hold e excluir os objetos.
**B)** Crie um bucket S3 com o S3 Object Lock ativado. Habilite o versionamento. Defina um período de retenção de 100 anos. Use o modo de governança como o modo de retenção padrão do bucket S3 para novos objetos.
**C)** Configure o AWS CloudTrail para monitorar todas as ações de API realizadas no bucket S3. Em seguida, crie uma política de bucket para restringir ações de exclusão ou modificação.
**D)** Configure políticas IAM para restringir a permissão s3:DeleteObject apenas aos usuários designados, garantindo que somente eles possam excluir objetos, mesmo com retenção legal aplicada.
**E)** Crie um cofre S3 Glacier. Aplique uma política de bloqueio de cofre WORM (Write Once, Read Many) aos objetos.

## Pergunta 21
Uma empresa de e-commerce está implementando um sistema de análise de sentimentos para processar avaliações de clientes sobre seus produtos. A empresa planeja usar o Amazon Comprehend para analisar automaticamente o sentimento (positivo, negativo ou neutro) de cada avaliação. As avaliações variam em volume ao longo do tempo, com picos durante eventos de vendas e feriados. O arquiteto de soluções deve garantir que a solução seja escalável e custo-eficiente, mantendo o desempenho adequado. Qual solução atenderá melhor a esses requisitos?

**A)** Processar as avaliações usando um cluster Amazon EMR e armazenar os resultados no Amazon S3.
**B)** Usar o Amazon Comprehend integrado ao Amazon S3 para processar as avaliações sob demanda. Configurar uma função AWS Lambda para acionar o processamento sempre que novas avaliações forem carregadas no S3.
**C)** Executar uma instância Amazon EC2 em tempo integral para processar as avaliações utilizando o SDK do Amazon Comprehend.
**D)** Utilizar o Amazon EC2 Auto Scaling para dimensionar automaticamente as instâncias conforme o volume de avaliações aumente.

## Pergunta 22
Uma empresa está armazenando informações sensíveis de usuários em um bucket Amazon S3. Para garantir a segurança, a empresa deseja fornecer acesso a esse bucket a partir de uma camada de aplicação que está rodando em instâncias Amazon EC2 dentro de uma VPC. Qual combinação de etapas um arquiteto de soluções deve seguir para implementar essa solução de forma segura? (Selecione duas.)

**A)** Crie uma política de bucket para tornar os objetos no bucket S3 públicos.
**B)** Crie uma instância NAT e configure as instâncias EC2 para usarem a instância NAT para acessar o bucket S3.
**C)** Configure um endpoint de gateway VPC para o Amazon S3 dentro do VPC.
**D)** Crie uma política de bucket que limite o acesso apenas ao tier de aplicação executando na VPC.
**E)** Crie um usuário IAM com uma política de acesso ao S3 e copie as credenciais IAM para a instância EC2.

## Pergunta 23
Uma empresa de pesquisa tem coletado dados de diversas regiões nos Estados Unidos ao longo de vários anos, armazenando essas informações em um bucket do Amazon S3, que atualmente possui 3 TB e continua a crescer. Recentemente, a empresa começou a compartilhar esses dados com um parceiro de marketing na Europa, que também utiliza buckets do S3. A empresa deseja garantir que os custos de transferência de dados permaneçam tão baixos quanto possível. Qual solução atende a esses requisitos?

**A)** Configure a replicação entre regiões do S3 do bucket S3 da empresa para um dos buckets S3 da empresa de marketing.
**B)** Configure o acesso entre contas para a empresa de marketing, de modo que ela tenha acesso ao bucket S3 da empresa.
**C)** Configure o bucket S3 da empresa para usar o S3 Intelligent-Tiering. Sincronize o bucket S3 com um dos buckets S3 da empresa de marketing.
**D)** Configure o recurso Requester Pays no bucket S3 da empresa.

## Pergunta 24
Uma empresa executa um aplicativo de compras que utiliza o Amazon DynamoDB para armazenar informações dos clientes. Em caso de corrupção de dados, o arquiteto de soluções deve projetar uma solução que atenda a um objetivo de ponto de recuperação (RPO) de 15 minutos e um objetivo de tempo de recuperação (RTO) de 1 hora. Qual solução atenderá a esses requisitos?

**A)** Exporte os dados do DynamoDB para o Amazon S3 Glacier diariamente.
**B)** Configure tabelas globais do DynamoDB para replicação entre múltiplas regiões.
**C)** Agende snapshots do Amazon Elastic Block Store (Amazon EBS) para a tabela DynamoDB a cada 15 minutos.
**D)** Configure a recuperação point-in-time (PITR) do DynamoDB para restaurar dados a qualquer momento específico nos últimos 35 dias.

## Pergunta 25
Uma empresa está desenvolvendo uma aplicação que analisa um grande volume de imagens enviadas por usuários para categorizar automaticamente o conteúdo. A empresa deseja utilizar o Amazon Rekognition para identificar objetos e cenas nas imagens. O volume de dados processados varia ao longo do tempo, com picos durante lançamentos de produtos e campanhas de marketing. O arquiteto de soluções precisa garantir que a solução seja escalável e custo-eficiente. Qual estratégia de implementação deve ser usada?

**A)** Utilizar o Amazon EC2 Auto Scaling para iniciar instâncias de processamento sempre que uma nova imagem for carregada.
**B)** Utilizar o Amazon Rekognition integrado ao AWS Lambda, com o armazenamento de imagens no Amazon S3. Processar as imagens sob demanda quando elas forem carregadas no S3.
**C)** Criar um cluster Amazon EMR para processar as imagens em lote diariamente, enviando os resultados para o Amazon S3.
**D)** Executar instâncias EC2 dedicadas para o processamento contínuo das imagens utilizando o SDK do Amazon Rekognition.

## Pergunta 26
Uma empresa possui um aplicativo de produção no qual os usuários fazem upload de documentos por meio de uma interface web ou de um aplicativo móvel. De acordo com um novo requisito regulatório, os documentos não podem ser modificados nem excluídos após o upload. O arquiteto de soluções deve garantir que a solução seja resistente a modificações e exclusões. Qual é a melhor abordagem para atender a esse requisito?

**A)** Armazene os documentos carregados em um volume Amazon Elastic File System (Amazon EFS) e acesse os dados montando o volume no modo somente leitura.
**B)** Armazene os documentos carregados em um bucket Amazon S3 com versionamento habilitado e configure uma ACL para restringir todo acesso a apenas leitura.
**C)** Armazene os documentos carregados em um bucket Amazon S3 com versionamento habilitado e ative o Bloqueio de Objetos S3 (S3 Object Lock) para aplicar políticas WORM (Write Once, Read Many).
**D)** Armazene os documentos carregados em um bucket Amazon S3 e configure uma política de ciclo de vida para arquivar os documentos periodicamente para o Amazon S3 Glacier.

## Pergunta 27
Uma empresa que hospeda um site dinâmico nos Estados Unidos deseja otimizar os tempos de carregamento para usuários que acessam o site na Europa, pois está lançando seu produto na região. O backend do site continuará hospedado nos servidores locais nos Estados Unidos. O lançamento do produto está programado para daqui a alguns dias, e a empresa precisa de uma solução imediata. Qual abordagem um arquiteto de soluções deve recomendar?

**A)** Use uma política de roteamento de geoproximidade do Amazon Route 53 apontando para os servidores on-premises.
**B)** Mova o site para o Amazon S3 e use replicação entre regiões (Cross-Region Replication) entre regiões.
**C)** Lance uma instância Amazon EC2 em us-east-1 e migre o site para ela.
**D)** Use o Amazon CloudFront com uma origem personalizada apontando para os servidores on-premises.

## Pergunta 28
Uma empresa de e-commerce está expandindo suas operações e agora depende completamente de seu site para gerar receitas. O site é hospedado em instâncias Amazon EC2 rodando servidores web Windows. Devido ao aumento do tráfego, a empresa está preocupada com possíveis ataques DDoS que possam derrubar o site e causar perdas financeiras significativas. O arquiteto de soluções deve projetar uma infraestrutura altamente disponível que proteja o site contra ataques DDoS em larga escala originados de milhares de endereços IP. O tempo de inatividade não é aceitável. Quais são as melhores soluções para proteger o site contra esse tipo de ataque? (Selecione duas.)

**A)** Usar uma função AWS Lambda para adicionar automaticamente endereços IP de atacantes às ACLs de rede da VPC.
**B)** Usar o AWS Shield Advanced para proteção contra ataques DDoS.
**C)** Usar o Amazon CloudFront para distribuir tanto o conteúdo estático quanto o dinâmico.
**D)** Configurar o Amazon GuardDuty para bloquear automaticamente os atacantes.

## Pergunta 29
Uma empresa está migrando um data center local para a AWS. O data center possui um servidor SFTP que armazena dados em um sistema de arquivos baseado em NFS. Este servidor contém 200 GB de dados que precisam ser transferidos para a nuvem. O servidor deve ser hospedado em uma instância Amazon EC2 que utiliza o Amazon Elastic File System (Amazon EFS). Qual combinação de etapas um arquiteto de soluções deve seguir para automatizar essa tarefa? (Selecione duas.)

**A)** Instale um agente AWS DataSync no data center local.
**B)** Lance a instância EC2 na mesma zona de disponibilidade que o sistema de arquivos EFS.
**C)** Crie um volume Amazon Elastic Block Store (Amazon EBS) secundário na instância EC2 para os dados.
**D)** Use o AWS DataSync para criar uma configuração de localização adequada para o servidor SFTP local.

## Pergunta 30
Uma empresa hospeda um site de marketing em um data center local, composto por documentos estáticos. O site é atualizado com pouca frequência por um administrador usando um cliente SFTP. A empresa decide migrar o site para a AWS e usar o Amazon CloudFront para distribuição global de conteúdo. O arquiteto de soluções deve projetar uma solução resiliente e custo-eficiente para hospedar o site, que também deve servir como origem para o CloudFront. Qual solução atende a esses requisitos?

**A)** Criar um bucket Amazon S3 privado. Usar uma política de bucket S3 para permitir acesso de uma identidade de acesso à origem do CloudFront (OAI). Enviar o conteúdo do site usando o AWS CLI.
**B)** Criar um servidor virtual usando o Amazon Lightsail. Configurar o servidor web na instância Lightsail. Enviar o conteúdo do site usando um cliente SFTP.
**C)** Criar um grupo de dimensionamento automático (Auto Scaling) para instâncias Amazon EC2. Usar um Balanceador de Carga de Aplicações (ALB). Enviar o conteúdo do site usando um cliente SFTP.
**D)** Criar um bucket Amazon S3 público. Configurar o AWS Transfer para SFTP. Configurar o bucket S3 para hospedagem de site. Enviar o conteúdo do site usando o cliente SFTP.

## Pergunta 31
Uma empresa está lançando um novo aplicativo web público na AWS, que será executado atrás de um Application Load Balancer (ALB). O aplicativo deve ser protegido com um certificado SSL/TLS, que é emitido por uma autoridade certificadora (CA) externa. Este certificado precisa ser renovado anualmente antes de expirar. O que um arquiteto de soluções deve fazer para garantir que todos os requisitos de segurança e manutenção sejam atendidos?

**A)** Use o AWS Certificate Manager (ACM) para importar um certificado SSL/TLS. Aplique o certificado ao ALB. Use o Amazon EventBridge para enviar uma notificação quando o certificado estiver próximo da expiração. Faça a rotação manual do certificado.
**B)** Use o AWS Certificate Manager (ACM) Private Certificate Authority para emitir um certificado SSL/TLS da CA raiz. Aplique o certificado ao ALB. Use o recurso de renovação gerenciada para girar automaticamente o certificado.
**C)** Use o AWS Certificate Manager (ACM) para emitir um certificado SSL/TLS. Aplique o certificado ao ALB. Use o recurso de renovação gerenciada para girar automaticamente o certificado.
**D)** Use o AWS Certificate Manager (ACM) para emitir um certificado SSL/TLS. Importe o material da chave do certificado. Aplique o certificado ao ALB. Use o recurso de renovação gerenciada para girar automaticamente o certificado.

## Pergunta 32
Uma empresa possui aplicativos rodando em instâncias Amazon EC2 dentro de uma VPC. Um dos aplicativos precisa interagir com a API do Amazon S3 para armazenar e recuperar objetos. De acordo com as diretrizes de segurança da empresa, o tráfego da aplicação não pode trafegar pela internet. Qual solução atenderá a esses requisitos de forma eficaz?

**A)** Crie um bucket S3 na mesma região AWS onde as instâncias EC2 estão hospedadas para garantir que o tráfego não saia da região.
**B)** Configure um endpoint de gateway S3 na VPC para rotear o tráfego diretamente entre as instâncias EC2 e o Amazon S3, sem passar pela internet.
**C)** Crie um bucket S3 em uma sub-rede privada dentro da VPC.
**D)** Configure um NAT gateway na mesma sub-rede das instâncias EC2 para permitir que o tráfego da VPC acesse o Amazon S3 pela internet.

## Pergunta 33
Uma empresa implementou uma solução de DNS autogerenciada em três instâncias Amazon EC2 atrás de um Network Load Balancer (NLB) na região us-west-2. A maioria dos usuários da empresa está localizada nos Estados Unidos e na Europa. A empresa deseja melhorar o desempenho e a disponibilidade da solução. Para isso, a empresa lançou e configurou três instâncias EC2 na região eu-west-1 e adicionou as instâncias como destinos para um novo NLB. Qual é a solução mais adequada para rotear o tráfego de forma eficiente para todas as instâncias EC2?

**A)** Substitua os NLBs por Application Load Balancers (ALBs) e crie uma política de roteamento de latência do Amazon Route 53.
**B)** Anexe endereços IP elásticos às seis instâncias EC2 e crie uma política de roteamento de geolocalização do Amazon Route 53.
**C)** Crie uma política de roteamento de geolocalização do Amazon Route 53 para rotear solicitações para um dos dois NLBs.
**D)** Crie um acelerador padrão no AWS Global Accelerator.

## Pergunta 34
Uma empresa está executando um aplicativo em várias instâncias Amazon EC2 que processam mensagens de uma fila Amazon SQS. As mensagens são registradas em uma tabela do Amazon RDS e, em seguida, as mensagens são removidas da fila. No entanto, a equipe de desenvolvimento percebe que registros duplicados estão sendo inseridos na tabela RDS, embora a fila SQS não contenha mensagens duplicadas. O que um arquiteto de soluções deve fazer para garantir que cada mensagem seja processada apenas uma vez?

**A)** Use a chamada da API CreateQueue para criar uma nova fila Amazon SQS.
**B)** Use a chamada da API ChangeMessageVisibility para aumentar o tempo de visibilidade das mensagens na fila.
**C)** Use a chamada da API ReceiveMessage para definir um tempo de espera apropriado (WaitTimeSeconds).
**D)** Use a chamada da API AddPermission para adicionar permissões apropriadas para as instâncias EC2 acessarem a fila.

## Pergunta 35
Uma empresa executa um aplicativo de processamento de fotos que realiza uploads e downloads frequentes de arquivos para buckets Amazon S3, todos localizados na mesma região AWS. O arquiteto de soluções da empresa identificou um aumento significativo nos custos relacionados às taxas de transferência de dados e precisa otimizar a arquitetura para reduzir esses custos. Qual é a melhor solução para atender a essa exigência?

**A)** Implantar o Amazon API Gateway em uma sub-rede pública e configurar a tabela de rotas para rotear as chamadas ao S3 através dele.
**B)** Implantar um Gateway NAT em uma sub-rede pública e anexar uma política de endpoint que permita acesso aos buckets S3.
**C)** Implantar um endpoint de gateway VPC para S3 no VPC e anexar uma política de endpoint que permita acesso aos buckets S3.
**D)** Implantar o aplicativo em uma sub-rede pública e permitir que ele roteie o tráfego através de um Internet Gateway para acessar os buckets S3.

## Pergunta 36
Uma empresa está migrando um aplicativo multinível de seu data center local para a AWS Cloud para melhorar o desempenho e a escalabilidade. O aplicativo consiste em várias camadas que se comunicam por meio de APIs RESTful. No entanto, as transações são perdidas quando uma camada fica sobrecarregada. Um arquiteto de soluções deve projetar uma solução que aborde esses problemas e modernize o aplicativo. Qual solução atende a esses requisitos e proporciona a maior eficiência operacional?

**A)** Use métricas do Amazon CloudWatch para analisar o histórico de desempenho do aplicativo e determinar a utilização máxima dos servidores durante falhas de desempenho. Aumente o tamanho das instâncias Amazon EC2 do servidor de aplicativos para atender aos requisitos de pico.
**B)** Use o Amazon Simple Notification Service (Amazon SNS) para gerenciar a comunicação entre servidores de aplicação em instâncias Amazon EC2 em um grupo de Auto Scaling. Use o Amazon CloudWatch para monitorar o comprimento da fila do SNS e escalar conforme necessário.
**C)** Use o Amazon API Gateway para direcionar transações para funções AWS Lambda como a camada de aplicação. Utilize o Amazon Simple Queue Service (Amazon SQS) como a camada de comunicação entre os serviços de aplicação.
**D)** Use o Amazon Simple Queue Service (Amazon SQS) para gerenciar a comunicação entre servidores de aplicação em instâncias Amazon EC2 em um grupo de Auto Scaling. Use o Amazon CloudWatch para monitorar o comprimento da fila SQS e escalar para cima quando falhas de comunicação forem detectadas.

## Pergunta 37
Uma empresa hospeda um aplicativo conteinerizado em uma frota de servidores on-premises que processam solicitações de entrada. O número de solicitações está crescendo rapidamente, e os servidores on-premises não conseguem lidar com a demanda crescente. A empresa deseja mover o aplicativo para a AWS com o mínimo de alterações no código e esforço de desenvolvimento. Qual é a melhor solução para atender a esses requisitos com o menor esforço operacional?

**A)** Use uma solução de computação de alto desempenho (HPC) como o AWS ParallelCluster para estabelecer um cluster HPC que possa processar as solicitações recebidas na escala apropriada.
**B)** Use o AWS Lambda com um novo código que utilize uma das linguagens suportadas. Crie múltiplas funções Lambda para suportar a carga. Use o Amazon API Gateway como ponto de entrada para as funções Lambda.
**C)** Use duas instâncias Amazon EC2 para hospedar o aplicativo web conteinerizado. Use um Application Load Balancer para distribuir as solicitações de entrada.
**D)** Use o AWS Fargate no Amazon Elastic Container Service (Amazon ECS) para executar o aplicativo web conteinerizado com Auto Scaling de Serviço. Use um Application Load Balancer para distribuir as solicitações de entrada.

## Pergunta 38
Uma empresa está desenvolvendo um aplicativo web que será executado em instâncias Amazon EC2 em várias Zonas de Disponibilidade. O aplicativo fornecerá acesso a um repositório de documentos de texto totalizando cerca de 900 TB. A empresa antecipa picos de demanda. Qual solução de armazenamento atende a esses requisitos de forma mais econômica, garantindo escalabilidade para atender à demanda em todos os momentos?

**A)** Amazon OpenSearch Service (Amazon Elasticsearch Service)
**B)** Amazon S3 (Simple Storage Service)
**C)** Amazon Elastic Block Store (Amazon EBS)
**D)** Amazon Elastic File System (Amazon EFS)

## Pergunta 39
Uma empresa recentemente migrou um sistema de processamento de mensagens para a AWS. O sistema recebe mensagens em uma fila do Amazon MQ, que opera em brokers configurados em múltiplas zonas de disponibilidade (AZs). As mensagens são processadas por aplicativos consumidores rodando em instâncias Amazon EC2. O aplicativo consumidor processa as mensagens e grava os resultados em um banco de dados Amazon RDS MySQL com configuração Multi-AZ. A empresa deseja garantir a máxima disponibilidade e baixa complexidade operacional para todo o sistema. Qual arquitetura atende melhor a esses requisitos? (Selecione duas.)

**A)** Use o Amazon MQ com brokers ativos/standby configurados em duas zonas de disponibilidade. Adicione um grupo de Auto Scaling para as instâncias consumidoras EC2 distribuídas em múltiplas zonas de disponibilidade. Utilize o Amazon RDS para MySQL com Multi-AZ habilitado.
**B)** Use o Amazon MQ com brokers ativos/standby configurados em duas zonas de disponibilidade. Utilize AWS Lambda para processar as mensagens diretamente da fila do Amazon MQ. Utilize o Amazon RDS para MySQL com Multi-AZ habilitado.
**C)** Use o Amazon MQ com brokers ativos/standby configurados em duas zonas de disponibilidade. Adicione uma instância de consumidor EC2 adicional em outra zona de disponibilidade. Utilize o Amazon RDS para MySQL com Multi-AZ habilitado.
**D)** Adicione um segundo broker do ActiveMQ em outra zona de disponibilidade. Adicione uma instância de consumidor EC2 adicional em outra zona de disponibilidade. Configure replicação manual do banco de dados MySQL para outra zona de disponibilidade.
**E)** Use o Amazon MQ com brokers ativos/standby configurados em duas zonas de disponibilidade. Adicione uma instância de consumidor EC2 adicional em outra zona de disponibilidade. Configure replicação manual do banco de dados MySQL para outra zona de disponibilidade.

## Pergunta 40
Uma empresa utiliza um sistema de gerenciamento de conteúdo (CMS) para seu site corporativo. Porém, o processo de aplicar patches e realizar a manutenção do sistema está se tornando muito oneroso. A empresa decidiu redesenhar o site e busca uma nova solução. O site será atualizado apenas quatro vezes por ano e não há necessidade de conteúdo dinâmico. A solução precisa oferecer alta escalabilidade e segurança aprimorada, além de minimizar o esforço operacional. Quais mudanças atendem a esses requisitos com o menor esforço operacional? (Selecione duas.)

**A)** Criar o novo site e um bucket Amazon S3. Implementar o site no bucket S3 com a hospedagem de site estático habilitada, aproveitando a alta durabilidade, escalabilidade automática e baixa manutenção do serviço.
**B)** Implantar uma ACL web AWS WAF na frente do site para fornecer funcionalidade HTTPS e proteção contra ataques comuns na web.
**C)** Criar e implantar uma função AWS Lambda para gerenciar e servir o conteúdo do site, possibilitando lógica dinâmica e processamento sob demanda.
**D)** Criar o novo site. Implementar o site usando um grupo de Auto Scaling de instâncias Amazon EC2 atrás de um Application Load Balancer (ALB), garantindo alta disponibilidade e escalabilidade automática.
**E)** Configurar o Amazon CloudFront na frente do site para usar a funcionalidade HTTPS, distribuindo o conteúdo globalmente com baixa latência e segurança aprimorada.

## Pergunta 41
Uma empresa está desenvolvendo um aplicativo web de dois níveis. A camada web está hospedada em instâncias Amazon EC2 em sub-redes públicas, enquanto a camada de banco de dados utiliza Microsoft SQL Server rodando em instâncias Amazon EC2 em sub-redes privadas. A segurança é uma prioridade alta, o tráfego entre as camadas deve ser rigorosamente controlado e o aplicativo precisa acessar serviços externos via HTTPS. Quais configurações de grupos de segurança devem ser implementadas? (Selecione duas.)

**A)** Configure o grupo de segurança da camada web para permitir tráfego de saída na porta 443 para 0.0.0.0/0.
**B)** Configure o grupo de segurança da camada web para permitir tráfego de entrada na porta 443 de 0.0.0.0/0.
**C)** Configure o grupo de segurança da camada de banco de dados para permitir tráfego de saída nas portas 443 e 1433 para o grupo de segurança da camada web.
**D)** Configure o grupo de segurança da camada de banco de dados para permitir tráfego de saída apenas para serviços gerenciados da AWS por meio de endpoints VPC.
**E)** Configure o grupo de segurança da camada web para permitir tráfego de entrada na porta 1433 proveniente da camada de banco de dados.
**F)** Configure o grupo de segurança da camada de banco de dados para permitir tráfego de entrada na porta 1433 proveniente do grupo de segurança da camada web.

## Pergunta 42
Uma empresa armazena seus logs de transações financeiras em um grupo de logs do Amazon CloudWatch Logs. A nova política da empresa exige que todos os logs sejam armazenados no Amazon OpenSearch Service em tempo real para facilitar a análise. Qual solução atende a esse requisito com o menor esforço operacional?

**A)** Crie um stream de entrega do Amazon Kinesis Data Firehose. Configure o grupo de logs do CloudWatch Logs como a fonte do stream de entrega e o Amazon OpenSearch Service como destino.
**B)** Instale e configure o Amazon Kinesis Agent em cada servidor de aplicação para enviar os logs para o Amazon Kinesis Data Streams. Configure o Kinesis Data Streams para entregar os logs ao Amazon OpenSearch Service.
**C)** Crie uma função AWS Lambda que seja invocada pelo grupo de logs do CloudWatch Logs para gravar os logs no Amazon OpenSearch Service.
**D)** Configure uma assinatura de logs do Amazon CloudWatch Logs para transmitir os logs diretamente ao Amazon OpenSearch Service.

## Pergunta 43
Uma empresa de compartilhamento de bicicletas está desenvolvendo uma arquitetura em várias camadas para rastrear a localização de suas bicicletas em tempo real durante as horas de operação de pico. A empresa deseja utilizar esses pontos de dados para análises posteriores, integrando-os à sua plataforma analítica existente. O arquiteto de soluções precisa definir uma solução escalável que permita o armazenamento e a recuperação de dados de localização via uma API REST, com a capacidade de lidar com grandes volumes de dados e garantir eficiência de custos. Qual solução é a mais adequada para esses requisitos?

**A)** Usar o Amazon QuickSight com o Amazon Redshift.
**B)** Usar o Amazon Athena com o Amazon S3.
**C)** Usar o Amazon API Gateway com AWS Lambda.
**D)** Usar o Amazon API Gateway com o Amazon Kinesis Data Analytics.

## Pergunta 44
Um arquiteto de soluções está projetando a arquitetura em nuvem para um novo aplicativo que será implantado na AWS. O aplicativo precisa processar trabalhos em paralelo e deve ser capaz de adicionar e remover nós dinamicamente, conforme o volume de trabalho. Além disso, o aplicativo é sem estado e requer que os itens de trabalho sejam armazenados de forma durável. Qual design o arquiteto de soluções deve usar para atender a esses requisitos?

**A)** Crie um tópico Amazon SNS para enviar os trabalhos que precisam ser processados. Crie uma Amazon Machine Image (AMI) que contenha o aplicativo processador. Crie uma configuração de lançamento que utilize essa AMI. Crie um grupo de Auto Scaling usando a configuração de lançamento. Defina a política de escalonamento para o grupo de Auto Scaling para adicionar e remover nós com base no uso da CPU.
**B)** Crie um tópico Amazon SNS para enviar os trabalhos que precisam ser processados. Crie uma Amazon Machine Image (AMI) que contenha o aplicativo processador. Crie um template de lançamento que utilize essa AMI. Crie um grupo de Auto Scaling usando o template de lançamento. Defina a política de escalonamento para o grupo de Auto Scaling para adicionar e remover nós com base no número de mensagens publicadas no tópico SNS.
**C)** Crie uma fila Amazon SQS para armazenar os trabalhos que precisam ser processados. Crie uma Amazon Machine Image (AMI) que contenha o aplicativo processador. Crie um template de lançamento que utilize essa AMI. Crie um grupo de Auto Scaling usando o template de lançamento. Defina a política de escalonamento para o grupo de Auto Scaling para adicionar e remover nós com base no número de itens na fila SQS.
**D)** Crie uma fila Amazon SQS para armazenar os trabalhos que precisam ser processados. Crie uma Amazon Machine Image (AMI) que contenha o aplicativo processador. Crie uma configuração de lançamento que utilize essa AMI. Crie um grupo de Auto Scaling usando a configuração de lançamento. Defina a política de escalonamento para o grupo de Auto Scaling para adicionar e remover nós com base no uso da rede.

## Pergunta 45
Uma empresa precisa implementar uma arquitetura de ingestão de dados em tempo real para seu aplicativo. Os requisitos incluem uma API para coleta de dados, um processo que transforma os dados durante a transmissão e uma solução de armazenamento para os dados. Qual solução atende a esses requisitos com o menor esforço operacional?

**A)** Implante uma instância Amazon EC2 para hospedar uma API que envia dados para o AWS Glue. Pare a verificação de origem/destino na instância EC2. Use o AWS Glue para transformar os dados e enviá-los para o Amazon S3.
**B)** Configure uma API do Amazon API Gateway para enviar dados para o AWS Glue. Use funções AWS Lambda para transformar os dados. Use o AWS Glue para enviar os dados para o Amazon S3.
**C)** Configure uma API do Amazon API Gateway para enviar dados para um stream de dados do Amazon Kinesis. Crie um fluxo de entrega do Amazon Kinesis Data Firehose que usa o stream de dados do Kinesis como fonte. Use funções AWS Lambda para transformar os dados. Use o stream de entrega do Kinesis Data Firehose para enviar os dados para o Amazon S3.
**D)** Implante uma instância Amazon EC2 para hospedar uma API que envia dados para um fluxo de dados Amazon Kinesis. Crie um fluxo de entrega Amazon Kinesis Data Firehose que use o fluxo de dados Kinesis como fonte. Use funções AWS Lambda para transformar os dados. Use o fluxo de entrega Kinesis Data Firehose para enviar os dados para o Amazon S3.

## Pergunta 46
Uma empresa está planejando armazenar dados sensíveis no Amazon S3. Devido a regulamentos de conformidade, todos os dados devem ser criptografados em repouso. Além disso, é necessário registrar o uso das chaves de criptografia para fins de auditoria, e as chaves devem ser rotacionadas anualmente. Qual solução atende a esses requisitos e é a MAIS eficiente operacionalmente?

**A)** Criptografia do lado do servidor com chaves do AWS KMS (SSE-KMS) com rotação manual.
**B)** Criptografia do lado do servidor com chaves gerenciadas pelo Amazon S3 (SSE-S3).
**C)** Criptografia do lado do servidor com chaves fornecidas pelo cliente (SSE-C).
**D)** Criptografia do lado do servidor com chaves do AWS KMS (SSE-KMS) com rotação automática.

## Pergunta 47
Uma empresa possui um aplicativo conteinerizado que está sendo executado em instâncias Amazon EC2. O aplicativo requer a descarga de certificados de segurança antes de se comunicar com outros sistemas de negócios. Para garantir a segurança, a empresa deseja uma solução que permita a criptografia e descriptografia dos certificados em tempo real. Além disso, os dados criptografados devem ser armazenados em um local altamente disponível. Qual solução atenderá a esses requisitos com o menor esforço operacional?

**A)** Crie uma função AWS Lambda que utilize a biblioteca de criptografia Python para realizar operações de criptografia e descriptografia. Armazene a função em um bucket Amazon S3 para execução sob demanda.
**B)** Crie uma chave gerenciada pelo cliente no AWS Key Management Service (AWS KMS). Permita que o papel do EC2 utilize a chave KMS para operações de criptografia e descriptografia. Armazene os dados criptografados no Amazon S3, garantindo alta disponibilidade e durabilidade.
**C)** Crie segredos no AWS Secrets Manager para armazenar os certificados criptografados. Atualize manualmente os certificados conforme necessário e controle o acesso usando políticas IAM granulares.
**D)** Crie uma chave gerenciada pelo cliente no AWS Key Management Service (AWS KMS). Permita que o papel do EC2 utilize a chave KMS para operações de criptografia e descriptografia. Armazene os dados criptografados em volumes Amazon Elastic Block Store (Amazon EBS).

## Pergunta 48
Uma empresa hospeda seus aplicativos web na AWS e utiliza Elastic Load Balancers configurados com certificados gerenciados pelo AWS Certificate Manager (ACM). A equipe de segurança deve ser notificada 30 dias antes da expiração de cada certificado para garantir que as renovações ocorram a tempo. Qual é a melhor solução para automatizar essas notificações? (Selecione duas.)

**A)** Adicionar uma regra no ACM para publicar uma mensagem para um tópico do Amazon SNS diariamente, começando 30 dias antes da expiração de qualquer certificado.
**B)** Criar uma regra do Amazon EventBridge para capturar eventos de expiração do ACM e configurar uma ação para enviar notificações via Amazon SNS.
**C)** Usar o AWS Trusted Advisor para verificar certificados que expirarão dentro de 30 dias, criar um alarme do Amazon CloudWatch baseado nas métricas do Trusted Advisor e configurar o alarme para enviar notificações via Amazon SNS.
**D)** Configurar o AWS Config para monitorar a expiração dos certificados ACM e usar o Amazon EventBridge para acionar notificações via Amazon SNS quando um certificado estiver próximo da expiração.
**E)** Criar uma função AWS Lambda que verifica periodicamente a data de expiração dos certificados ACM e envia notificações via Amazon SNS quando estiverem a 30 dias da expiração.

## Pergunta 49
Uma empresa está planejando usar uma tabela Amazon DynamoDB para armazenar dados. A empresa está preocupada em otimizar os custos, pois a tabela não será utilizada na maior parte das manhãs, mas à noite o tráfego de leitura e gravação será imprevisível, com picos ocorrendo rapidamente. Qual é a melhor solução para otimizar custos e lidar com a variação de tráfego?

**A)** Crie uma tabela DynamoDB com capacidade provisionada e configure o auto scaling para ajustar a capacidade conforme a demanda.
**B)** Crie uma tabela DynamoDB no modo de capacidade sob demanda.
**C)** Crie uma tabela DynamoDB com um índice global secundário (GSI).
**D)** Crie uma tabela DynamoDB no modo de capacidade provisionada e configure-a como uma tabela global.

## Pergunta 50
Uma empresa opera um site de vendas de automóveis que armazena os anúncios em um banco de dados Amazon RDS. Quando um automóvel é vendido, o anúncio deve ser removido do site e os dados precisam ser enviados para vários sistemas de destino. Qual design um arquiteto de soluções deve recomendar para garantir que esse processo ocorra de forma eficiente e escalável? (Selecione três.)

**A)** Use uma função AWS Lambda que periodicamente consulta o banco de dados Amazon RDS para detectar vendas e, em seguida, envia mensagens para uma fila Amazon Simple Queue Service (Amazon SQS) padrão para processamento pelos sistemas de destino.
**B)** Configure o Amazon RDS para emitir eventos diretamente para o Amazon EventBridge sempre que um registro de venda for atualizado, permitindo que os sistemas de destino sejam acionados em tempo real.
**C)** Implemente triggers no banco de dados Amazon RDS que escrevam eventos de alteração em uma tabela de eventos. Use uma função AWS Lambda para consultar periodicamente essa tabela, enviar mensagens para uma fila Amazon Simple Queue Service (Amazon SQS) padrão e permitir que os sistemas de destino consumam as mensagens de forma escalável.
**D)** Configure uma função AWS Lambda acionada por eventos do Amazon RDS para enviar as informações para uma fila Amazon Simple Queue Service (Amazon SQS) padrão, permitindo que os sistemas de destino consumam as mensagens conforme necessário e de forma escalável.
**E)** Configure o Amazon RDS para publicar eventos diretamente em um tópico Amazon Simple Notification Service (Amazon SNS), que distribui as mensagens para múltiplas filas Amazon Simple Queue Service (Amazon SQS). Use funções AWS Lambda para processar as filas e atualizar os sistemas de destino.
**F)** Utilize o AWS Database Migration Service (DMS) com captura de alterações (CDC) para capturar as modificações no banco de dados Amazon RDS e enviar os dados para uma fila Amazon Simple Queue Service (Amazon SQS) padrão, que será consumida pelos sistemas de destino.

## Pergunta 51
Uma empresa utiliza o Amazon S3 para armazenar documentos de auditoria confidenciais. O bucket S3 possui políticas de bucket que restringem o acesso às credenciais de usuários IAM da equipe de auditoria, seguindo o princípio do menor privilégio. Os gerentes estão preocupados com a possibilidade de exclusão acidental de documentos importantes. Qual é a melhor solução para proteger esses documentos contra exclusão acidental?

**A)** Habilite a autenticação multifator (MFA) nas credenciais do usuário IAM para cada conta de usuário IAM da equipe de auditoria.
**B)** Adicione uma política de ciclo de vida do S3 às contas de usuário IAM da equipe de auditoria para negar a ação de exclusão durante as datas de auditoria.
**C)** Use o AWS Key Management Service (AWS KMS) para criptografar o bucket S3 e restrinja as contas de usuário IAM da equipe de auditoria de acessar a chave KMS.
**D)** Habilite o versionamento e os recursos de exclusão MFA no bucket S3.

## Pergunta 52
Uma empresa deseja otimizar o custo de sua arquitetura web de três camadas existente. Os servidores web, de aplicativos e de banco de dados estão rodando em instâncias Amazon EC2 para os ambientes de desenvolvimento, teste e produção. Durante as horas de pico, a utilização de CPU nas instâncias EC2 é de 30%, e fora do pico, é de apenas 10%. As instâncias de produção operam 24/7, enquanto as instâncias de desenvolvimento e teste funcionam pelo menos 8 horas por dia. A empresa planeja implementar automação para desligar as instâncias de desenvolvimento e teste quando não estiverem em uso. Qual estratégia de compra de instâncias EC2 reduzirá os custos de forma mais eficiente?

**A)** Use instâncias On-Demand para as instâncias EC2 de produção. Use blocos Spot para as instâncias EC2 de desenvolvimento e teste.
**B)** Use instâncias reservadas para as instâncias EC2 de produção. Use instâncias sob demanda para as instâncias EC2 de desenvolvimento e teste.
**C)** Use instâncias Spot para as instâncias EC2 de produção. Use instâncias reservadas para as instâncias EC2 de desenvolvimento e teste.
**D)** Use Spot blocks para as instâncias EC2 de produção. Use instâncias reservadas para as instâncias EC2 de desenvolvimento e teste.

## Pergunta 53
Uma empresa lançou instâncias de aplicativo baseadas em Linux no Amazon EC2 em uma sub-rede privada e um bastion host baseado em Linux em uma instância EC2 em uma sub-rede pública de uma VPC. O arquiteto de soluções precisa garantir que as conexões da rede local da empresa, feitas via internet, possam acessar o bastion host e, de lá, acessar os servidores de aplicação. Quais combinações de etapas o arquiteto de soluções deve seguir para configurar os grupos de segurança corretamente? (Selecione duas.)

**A)** Substitua o grupo de segurança atual do bastion host por um que permita apenas acesso de entrada do intervalo de IP externo da empresa.
**B)** Substitua o grupo de segurança atual do bastion host por um que permita apenas acesso de entrada do intervalo de IP interno da empresa.
**C)** Substitua o grupo de segurança atual das instâncias de aplicação por um que permita acesso SSH de entrada apenas do endereço IP privado do bastion host.
**D)** Substitua o grupo de segurança atual das instâncias de aplicação por um que permita acesso SSH de entrada apenas do endereço IP público do bastion host.
**E)** Substitua o grupo de segurança atual do bastion host por um que permita apenas acesso de entrada das instâncias da aplicação.

## Pergunta 54
Uma empresa desenvolveu um aplicativo de edição de vídeos, onde os usuários podem fazer upload de clipes e aplicar efeitos especiais. O aplicativo utiliza uma única instância Amazon EC2 e um banco de dados Amazon DynamoDB para armazenar informações sobre os vídeos. Com o crescimento da base de usuários, a empresa espera que o número de uploads de vídeos e solicitações de edição aumente consideravelmente. O tráfego de usuários será variável, com picos durante a noite e nos fins de semana. A empresa precisa garantir que o aplicativo escale adequadamente para lidar com esse aumento de demanda. Qual solução atende a esses requisitos?

**A)** Use o Amazon Kinesis Data Firehose para processar os vídeos e armazenar os vídeos e os metadados.
**B)** Use o AWS Lambda para processar os vídeos. Armazene os vídeos e os metadados no DynamoDB.
**C)** Use o AWS Lambda para processar os vídeos. Armazene os vídeos no Amazon S3 e mantenha o DynamoDB para armazenar os metadados.
**D)** Aumente o número de instâncias EC2 para cinco. Use volumes Provisioned IOPS SSD (io2) do Amazon Elastic Block Store (Amazon EBS) para armazenar os vídeos e metadados.

## Pergunta 55
Uma empresa está migrando um aplicativo on-premises para a AWS, que é alimentado por um banco de dados MySQL. O banco de dados atual experimenta picos de leitura durante períodos de operação normal. A cada 4 horas, a equipe de desenvolvimento realiza uma exportação completa do banco de dados de produção para o ambiente de staging, causando latência no aplicativo e atrasos no uso do ambiente de staging. O arquiteto de soluções precisa projetar uma arquitetura que elimine os problemas de latência e permita à equipe de desenvolvimento continuar utilizando o ambiente de staging sem interrupções. Qual solução atenderá a esses requisitos?

**A)** Use o Amazon RDS para MySQL com uma implantação Multi-AZ e réplicas de leitura para produção. Use a instância de standby para o banco de dados de staging.
**B)** Use o Amazon Aurora MySQL com réplicas Aurora Multi-AZ para produção. Use clonagem de banco de dados para criar o banco de dados de staging sob demanda.
**C)** Use o Amazon RDS para MySQL com uma implantação Multi-AZ e réplicas de leitura para produção. Popule o banco de dados de staging implementando um processo de backup e restauração que usa a utilidade mysqldump.
**D)** Use o Amazon Aurora MySQL com réplicas Aurora Multi-AZ para produção. Popule o banco de dados de staging implementando um processo de backup e restauração que usa a utilidade mysqldump.

## Pergunta 56
Uma empresa global está utilizando o Amazon API Gateway para desenvolver APIs REST para seus usuários do programa de fidelidade, operando nas regiões us-east-1 e ap-southeast-2. Um arquiteto de soluções deve implementar uma estratégia para proteger essas APIs gerenciadas contra ataques de injeção de SQL e scripts entre sites (XSS), garantindo a segurança com o menor esforço de gerenciamento. Qual solução atende a esses requisitos? (Selecione duas.)

**A)** Implemente regras personalizadas de segurança diretamente no código da API para bloquear injeção de SQL e XSS.
**B)** Configure o AWS WAF em ambas as regiões e associe Web ACLs regionais a um estágio da API no API Gateway.
**C)** Configure o AWS Shield Advanced em uma das regiões e associe Web ACLs regionais a um estágio da API no API Gateway.
**D)** Configure o AWS Shield Advanced em ambas as regiões e associe Web ACLs regionais a um estágio da API no API Gateway.
**E)** Configure o AWS Firewall Manager para gerenciar centralmente as regras do AWS WAF para as APIs em ambas as regiões.

## Pergunta 57
Uma empresa está se preparando para implantar uma nova carga de trabalho serverless. Um arquiteto de soluções deve aplicar o princípio do menor privilégio ao configurar as permissões que serão usadas para executar uma função AWS Lambda. A função será invocada por uma regra do Amazon EventBridge (antes conhecida como Amazon CloudWatch Events). Qual solução atende a esses requisitos?

**A)** Adicione uma função de execução (execution role) à função Lambda com a permissão lambda:InvokeFunction como a ação e * como o principal.
**B)** Adicione uma política baseada em recursos (resource-based policy) à função Lambda com a permissão lambda:InvokeFunction como a ação e Service: events.amazonaws.com como o principal.
**C)** Adicione uma função de execução (execution role) à função Lambda com a permissão lambda:InvokeFunction como a ação e Service: lambda.amazonaws.com como o principal.
**D)** Adicione uma política baseada em recursos (resource-based policy) à função Lambda com a permissão lambda:* como a ação e Service: events.amazonaws.com como o principal.

## Pergunta 58
Uma empresa possui um trabalho de extração, transformação e carga (ETL) utilizando AWS Glue que processa arquivos XML armazenados em um bucket Amazon S3 diariamente. Atualmente, a cada execução, o AWS Glue está processando todos os dados, incluindo os arquivos antigos já processados. O arquiteto de soluções precisa garantir que apenas os novos dados adicionados ao bucket S3 sejam processados em cada execução. Qual é a melhor solução para resolver esse problema?

**A)** Editar o trabalho para excluir os dados processados após cada execução.
**B)** Configurar o trabalho para utilizar marcadores de trabalho (job bookmarks) no AWS Glue.
**C)** Utilizar uma transformação de aprendizado de máquina (ML) FindMatches para identificar dados duplicados.
**D)** Editar o trabalho para definir o parâmetro NumberOfWorkers como 1.

## Pergunta 59
Uma empresa de mídia social permite que os usuários façam upload de imagens em seu site, que está hospedado em instâncias Amazon EC2. Durante o upload, as imagens são redimensionadas para um tamanho padrão e armazenadas no Amazon S3. No entanto, os usuários estão enfrentando lentidão nas solicitações de upload. A empresa deseja reduzir o acoplamento no aplicativo e melhorar o desempenho do site. Qual combinação de ações o arquiteto de soluções deve realizar para atender a esses requisitos? (Selecione duas.)

**A)** Configure o aplicativo para carregar imagens diretamente do navegador do usuário para o Amazon S3 através do uso de uma URL pré-assinada.
**B)** Configure Notificações de Eventos do S3 para invocar uma função AWS Lambda quando uma imagem for carregada. Use a função para redimensionar a imagem.
**C)** Configure o aplicativo para carregar imagens no Amazon S3 Glacier.
**D)** Configure o servidor web para carregar as imagens originais no Amazon S3.
**E)** Crie uma regra do Amazon EventBridge (Amazon CloudWatch Events) que invoque uma função AWS Lambda em um cronograma para redimensionar as imagens carregadas.

## Pergunta 60
Uma empresa firmou um acordo com um Provedor de Serviços Gerenciados (MSP) da AWS para migrar seus aplicativos para a nuvem. Um arquiteto de soluções precisa compartilhar uma Amazon Machine Image (AMI) de sua conta AWS existente com a conta do parceiro MSP. A AMI utiliza o Amazon Elastic Block Store (Amazon EBS) e é criptografada com uma chave gerenciada pelo cliente do AWS Key Management Service (AWS KMS). Qual é a maneira mais segura de compartilhar a AMI com a conta do parceiro MSP?

**A)** Modifique a propriedade launchPermission da AMI para compartilhá-la exclusivamente com a conta do parceiro MSP e atualize a política da chave KMS para permitir que essa conta utilize a chave para descriptografar os volumes associados.
**B)** Modifique a propriedade launchPermission da AMI para compartilhá-la com a conta do parceiro MSP e altere a política da chave KMS para confiar em uma nova chave KMS pertencente ao parceiro MSP para a criptografia dos volumes.
**C)** Torne a AMI e seus snapshots criptografados publicamente disponíveis e modifique a política da chave KMS para permitir que a conta do parceiro MSP utilize a chave.
**D)** Exporte a AMI da conta de origem para um bucket Amazon S3 na conta do parceiro MSP, criptografe o bucket S3 com uma nova chave KMS de propriedade do parceiro MSP, e então copie e lance a AMI na conta do parceiro MSP.

## Pergunta 61
Uma empresa está hospedando um site de e-commerce na AWS. Durante grandes eventos de vendas, o tráfego no site aumenta significativamente. Fora desses eventos, o tráfego é moderado. O arquiteto de soluções precisa garantir que a infraestrutura do site seja custo-eficiente, sem comprometer a capacidade de lidar com grandes picos de tráfego. Qual estratégia de dimensionamento e otimização de custos o arquiteto deve adotar?

**A)** Utilizar instâncias On-Demand EC2 para a carga base e Auto Scaling para adicionar mais On-Demand Instances durante os picos de tráfego.
**B)** Utilizar instâncias On-Demand EC2 para todo o tráfego, com Auto Scaling configurado para aumentar a capacidade durante os eventos.
**C)** Configurar instâncias Dedicated EC2 para todos os eventos de tráfego elevado, com Auto Scaling desativado.
**D)** Utilizar instâncias Reserved para a carga base e instâncias Spot para lidar com os picos de tráfego.

## Pergunta 62
Uma empresa está implementando um sistema de gerenciamento de dados de transações de usuários utilizando uma tabela Amazon DynamoDB. A empresa é obrigada a manter esses dados por um período de 7 anos para conformidade regulatória. Qual solução oferece a melhor eficiência operacional para atender a esses requisitos?

**A)** Crie um backup sob demanda da tabela usando o console do DynamoDB e armazene o backup em um bucket Amazon S3. Configure uma política de ciclo de vida no bucket S3 para gerenciar a retenção dos backups.
**B)** Utilize o AWS Backup para criar planos de backup automatizados e políticas de retenção específicas para a tabela DynamoDB, garantindo backups regulares e conformidade com o período de retenção de 7 anos.
**C)** Configure uma regra do Amazon EventBridge para invocar uma função AWS Lambda que realiza backups da tabela DynamoDB e armazena os dados em um bucket Amazon S3, com ciclo de vida configurado para retenção.
**D)** Ative a recuperação point-in-time (PITR) no DynamoDB para fazer backup contínuo da tabela, garantindo a proteção contra perda de dados.

## Pergunta 63
Um arquiteto de soluções está projetando uma Virtual Private Cloud (VPC) com sub-redes públicas e privadas, utilizando blocos CIDR IPv4. A arquitetura inclui uma sub-rede pública e uma sub-rede privada em cada uma das três Zonas de Disponibilidade (AZs) para garantir alta disponibilidade. Um gateway de internet fornece acesso à internet para as sub-redes públicas. As instâncias na sub-rede privada precisam de acesso à internet para baixar atualizações de software. Qual abordagem o arquiteto deve seguir para permitir esse acesso à internet nas sub-redes privadas?

**A)** Crie um segundo gateway de internet e associe-o a uma das sub-redes privadas. Atualize a tabela de rotas das sub-redes privadas para direcionar o tráfego externo para esse gateway de internet privado.
**B)** Implemente três instâncias NAT (baseadas em EC2), uma para cada sub-rede privada em cada AZ. Configure uma tabela de rotas privada para cada AZ que direcione o tráfego externo para a instância NAT correspondente naquela AZ.
**C)** Configure um gateway de internet com funcionalidade somente de saída em uma das sub-redes públicas e atualize a tabela de rotas das sub-redes privadas para enviar o tráfego externo para esse gateway de internet somente de saída.
**D)** Crie três gateways NAT gerenciados pela AWS, um em cada sub-rede pública de cada AZ. Configure uma tabela de rotas privada para cada AZ que direcione o tráfego destinado a fora da VPC para o gateway NAT correspondente naquela AZ, garantindo alta disponibilidade e baixa latência.

## Pergunta 64
Uma empresa possui uma grande implantação do Microsoft SharePoint rodando on-premises, que requer armazenamento de arquivos compartilhados compatível com Microsoft Windows. A empresa deseja migrar essa carga de trabalho para a AWS Cloud e está avaliando opções de armazenamento que ofereçam alta disponibilidade e integração nativa com Active Directory para controle de acesso. Qual solução melhor atenderá a esses requisitos?

**A)** Crie um compartilhamento de arquivos SMB utilizando um gateway de arquivos AWS Storage Gateway configurado em múltiplas zonas de disponibilidade.
**B)** Crie um bucket Amazon S3 e configure o Microsoft Windows Server para montá-lo como um volume de arquivos.
**C)** Crie um sistema de arquivos Amazon FSx for Windows File Server na AWS e configure a autenticação via domínio Active Directory.
**D)** Configure o Amazon Elastic File System (EFS) e integre-o ao domínio Active Directory para autenticação.

## Pergunta 65
Uma startup está migrando sua infraestrutura para a AWS e planeja lançar um aplicativo web que atrai tráfego irregular. Às vezes, o tráfego atinge picos altos por algumas horas, mas geralmente fica em níveis baixos durante a maior parte do tempo. O arquiteto de soluções precisa projetar uma arquitetura que seja custo-eficiente e que escale automaticamente conforme o tráfego aumenta ou diminui, sem intervenção manual. Qual solução atenderá a esses requisitos com a melhor eficiência de custo?

**A)** Utilizar instâncias On-Demand EC2 com dimensionamento manual durante picos de tráfego.
**B)** Utilizar instâncias Dedicated EC2 para todas as cargas de trabalho.
**C)** Utilizar instâncias On-Demand EC2 para todas as cargas de trabalho.
**D)** Utilizar instâncias Spot EC2 para picos de tráfego e instâncias Reserved para cargas base.
