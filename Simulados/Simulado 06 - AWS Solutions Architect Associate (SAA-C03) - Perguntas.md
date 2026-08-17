## Pergunta 1
Uma empresa deseja implementar um sistema de banco de dados altamente disponível e com failover automático para a sua nova aplicação web de e-commerce. Eles optaram pelo Amazon Aurora devido à sua capacidade de escalabilidade e performance. Considerando o requisito de alta disponibilidade e recuperação rápida em caso de falhas, qual seria a melhor prática para configurar as sub-redes de banco de dados no Amazon Aurora dentro de uma Amazon VPC?

**A)** Distribuir as sub-redes de banco de dados em múltiplas zonas de disponibilidade dentro de uma única região.
**B)** Configurar todas as sub-redes de banco de dados na mesma zona de disponibilidade para minimizar a latência.
**C)** Configurar as sub-redes de banco de dados em diferentes regiões para garantir a diversidade geográfica e a redundância.
**D)** Utilizar uma única sub-rede grande para simplificar a administração e alocar todos os recursos de banco de dados.

## Pergunta 2
Uma empresa de análise de dados precisa incorporar conjuntos de dados de terceiros comerciais regularmente atualizados, utilizando o AWS Data Exchange. A solução deve garantir segurança, controle de acesso granular e ser custo-efetiva. Qual das seguintes opções apresentaria a melhor arquitetura para atender a esses requisitos?

**A)** Utilizar o AWS Data Exchange com subscrição dos dados armazenados no Amazon S3, aplicando controle de acesso granular por meio do AWS Identity and Access Management (IAM) e políticas de bucket do S3.
**B)** Criar um cluster de Amazon EC2 para processar os dados após carregá-los diretamente no Amazon Redshift a partir do AWS Data Exchange, sem utilizar Amazon S3 ou políticas IAM para controle de acesso.
**C)** Configurar uma instância EC2 que acessa os dados diretamente do fornecedor do conjunto de dados via internet, ignorando o uso do AWS Data Exchange.
**D)** Subscrever os conjuntos de dados diretamente no AWS Data Exchange e acessá-los via instâncias Amazon EC2, sem aplicar restrições adicionais de controle de acesso.

## Pergunta 3
Uma empresa utiliza AWS para gerenciar cargas de trabalho críticas com requisitos rigorosos de compliance e recuperação de desastres. A equipe de TI precisa implementar uma solução robusta de backup para Amazon EC2, Amazon RDS e Amazon EFS que otimize custos, garanta alta disponibilidade e cumpra políticas de retenção de longo prazo. Qual das seguintes configurações do AWS Backup atenderia melhor a esses requisitos?

**A)** Utilizar o AWS Backup com tiering automático para Amazon S3 Glacier Deep Archive para backups mais antigos, garantindo retenção de longo prazo e otimização de custos.
**B)** Aplicar uma única política de backup para todos os serviços e armazenar os backups em uma única região utilizando Amazon S3 Glacier.
**C)** Criar backups apenas para Amazon EC2 e Amazon RDS, armazenando-os em Amazon S3 Standard para fácil acesso e recuperação rápida.
**D)** Configurar políticas de backup com retenção diária e replicação para múltiplas regiões para garantir alta disponibilidade.

## Pergunta 4
Uma empresa deseja implantar uma aplicação web altamente disponível e resiliente na AWS. A aplicação deve ser capaz de lidar com variações de tráfego, manter o armazenamento persistente dos dados e recuperar-se de falhas de zona de disponibilidade. Qual a configuração adequadamente projetada de infraestrutura para essa aplicação utilizando serviços AWS?

**A)** Instâncias EC2 em Auto Scaling com Multi-AZ RDS e Elastic Load Balancing.
**B)** EC2 Spot Instances com banco de dados NoSQL rodando na mesma instância para redução de custos.
**C)** EC2 Reserved Instances com EFS montado em várias zonas de disponibilidade.
**D)** Instâncias EC2 com EBS em uma única zona de disponibilidade e snapshot automatizado do EBS.

## Pergunta 5
Uma organização financeira está utilizando o Amazon Quantum Ledger Database (QLDB) para manter um registro imutável e verificável de todas as transações. Com a necessidade crescente de garantir a integridade dos dados, escalabilidade e recuperação de desastres, qual abordagem assegura que a organização atenda a esses requisitos mantendo controles de segurança otimizados?

**A)** Habilitar o Auto Scaling no QLDB para gerenciar carga variável.
**B)** Utilizar Amazon EC2 para criar backups periódicos do banco de dados QLDB.
**C)** Configurar o QLDB para operar em múltiplas zonas de disponibilidade.
**D)** Implementar MFA (Multi-Factor Authentication) para acesso ao QLDB.
**E)** Exportar dados do QLDB para o Amazon S3 e usar o Amazon Athena para consultas ad-hoc.

## Pergunta 6
Uma empresa deseja implementar uma aplicação de processamento de imagens em contêineres, que deve escalar automaticamente com aumento nas demandas e garantir alta disponibilidade. A segurança dos dados é crucial, bem como a minimização dos custos operacionais. Considerando o uso do AWS Fargate juntamente com outros serviços AWS, qual é a melhor estratégia para atender a esses requisitos?

**A)** Configurar um cluster de Amazon EC2 para hospedar os contêineres e utilizar Auto Scaling Groups, com cópias de segurança regulares armazenadas em Amazon Glacier.
**B)** Implementar os contêineres no AWS Fargate sem integração com outros serviços AWS, visando simplificar a gestão e reduzir custos operacionais.
**C)** Usar AWS Fargate integrado com Application Load Balancer e Amazon S3, juntamente com políticas de IAM restritivas para acesso aos buckets do S3.
**D)** Utilizar AWS Fargate com auto-scaling, configurar os contêineres para armazenar imagens diretamente em instâncias EC2 para processamento e utilizar Amazon S3 para backups.

## Pergunta 7
Um arquiteto de soluções precisa migrar um grande banco de dados relacional para a AWS com o mínimo de tempo de inatividade e máxima segurança. A empresa requer que a migração seja realizada de maneira que envolva alta disponibilidade e que a transferência de dados esteja segura contra interceptações e acessos não autorizados. Como o AWS Database Migration Service (AWS DMS) deve ser configurado para atender a esses requisitos?

**A)** Implementar AWS DMS sem a opção Multi-AZ e sem criptografia, considerando o uso de uma VPN para o tráfego de dados.
**B)** Configurar AWS DMS com várias instâncias de replicação em sub-redes privadas, usar a opção Multi-AZ para a instância de replicação e ativar a criptografia de dados em trânsito e em repouso.
**C)** Usar uma única instância de replicação AWS DMS em uma sub-rede privada e ativar a criptografia apenas para dados em repouso.
**D)** Utilizar AWS DMS com uma instância de replicação única em uma sub-rede pública e habilitar a opção Multi-AZ para a instância de banco de dados de destino.

## Pergunta 8
Uma empresa planeja usar o AWS Config para monitorar, avaliar e garantir a conformidade contínua de suas configurações de recursos na AWS. A empresa deseja também que as mudanças críticas sejam responsivamente checadas e reportadas para ajustes imediatos. Qual das seguintes configurações do AWS Config possibilita o monitoramento mais eficiente e a resposta em tempo real a configurações indesejadas?

**A)** Habilitar o AWS Config com triggers (gatilhos) para mudanças específicas que acionam funções do AWS Lambda para correções automáticas e alertas em tempo real.
**B)** Configurar alarmes do Amazon CloudWatch para monitorar logs do AWS Config e enviar notificações via Amazon SNS.
**C)** Configurar o AWS Config para gravar todas as mudanças e usar o Amazon S3 como repositório para os arquivos de configuração.
**D)** Configurar o AWS Config para enviar por e-mail um relatório diário de conformidade usando o Amazon SES.

## Pergunta 9
Uma empresa deseja automatizar o processo de backup e recuperação de dados de diferentes aplicações AWS usando AWS Step Functions para coordenar as tarefas entre Amazon S3, Amazon EC2 e Amazon RDS. As máquinas EC2 estão localizadas em uma VPC privada sem acesso direto à Internet. Qual das seguintes abordagens garante que os Step Functions possam interagir de forma segura e eficiente com as instâncias EC2, S3 e RDS, considerando também a minimização de custos?

**A)** Criar funções IAM separadas para Amazon S3, Amazon RDS e Amazon EC2 para serem usadas pelos Step Functions, garantindo o controle granular de permissões.
**B)** Configurar um Internet Gateway na VPC e ajustar regras de Security Groups para permitir que os Step Functions acessem as instâncias EC2, Amazon S3 e Amazon RDS via Internet.
**C)** Implementar um NAT Gateway para permitir que as instâncias EC2 em subnets privadas acessem a Internet, e assim possibilitar a comunicação dos Step Functions com os serviços AWS.
**D)** Configurar VPC Endpoints para que os AWS Step Functions acessem diretamente os serviços Amazon S3 e Amazon RDS sem tráfego pela Internet, e utilizar AWS Systems Manager Session Manager para gerenciar as instâncias EC2 na VPC privada de forma segura.
**E)** Configurar VPN Site-to-Site para conectar a rede local da empresa à VPC, permitindo que os Step Functions acessem os recursos via rede privada.

## Pergunta 10
Uma empresa deseja garantir a segurança e a validação dos seus domínios e subdomínios para suas aplicações web hospedadas em instâncias EC2 dentro de uma VPC, utilizando HTTPS. Como parte da solução, a empresa precisa gerenciar os certificados SSL/TLS de maneira centralizada e segura. Qual serviço da AWS e estratégia você recomendaria para otimizar a gestão dos certificados enquanto se assegura conformidade e segurança?

**A)** Configurar o AWS KMS para criar e gerenciar chaves de criptografia usadas para SSL/TLS em suas instâncias EC2.
**B)** Implementar um cluster de Elastic Load Balancers (ELB) para gerenciar os certificados SSL/TLS.
**C)** Utilizar AWS Certificate Manager (ACM) para provisionar, gerenciar e implantar os certificados SSL/TLS em servidores EC2.
**D)** Criar manualmente certificados SSL/TLS e armazená-los no Amazon S3, aplicando políticas de IAM para controlar o acesso.
**E)** Depender do IAM para criar e associar políticas de segurança relacionadas ao SSL/TLS às instâncias EC2.

## Pergunta 11
Um arquiteto de soluções está projetando um sistema para integrar e transferir dados de forma segura entre a Salesforce e o Amazon S3 usando o Amazon AppFlow. A solução precisa garantir que dados sensíveis sejam manipulados e transferidos de forma segura, além de ser escalável e otimizada para custos. Qual das seguintes configurações atende melhor esses requisitos?

**A)** Implementar o Amazon AppFlow com Amazon S3 sem criptografia dos dados, focando na redução de custos pela não utilização de serviços adicionais de criptografia.
**B)** Usar Amazon AppFlow com criptografia de dados em trânsito (TLS) e em repouso no Amazon S3, ativando logging detalhado no AppFlow e armazenando os logs de auditoria no Amazon S3 para monitoramento e conformidade.
**C)** Configurar o Amazon AppFlow para transferir dados diretamente entre Salesforce e instâncias Amazon EC2, utilizando as instâncias EC2 para tratamento temporário e processamento dos dados.
**D)** Utilizar o Amazon AppFlow para transferir dados para uma instância Amazon RDS, aplicando criptografia em repouso e backups regulares.

## Pergunta 12
Uma empresa deseja permitir que seus parceiros de negócios transfiram arquivos de forma segura para um bucket S3 usando o protocolo SFTP. Eles querem garantir que os parceiros tenham acesso apenas aos seus próprios diretórios dentro do bucket. Como um arquiteto de soluções, qual é a abordagem mais segura e otimizada para implantar o serviço AWS Transfer Family para atender a este requisito?

**A)** Utilizar o Amazon VPN, e designar IPs estáticos para cada parceiro para controle de acesso no bucket S3.
**B)** Criar um ambiente AWS Transfer Family com usuários individuais para cada parceiro, usando IAM roles e políticas para garantir acesso específico ao diretório.
**C)** Configurar uma VPC Peering entre o ambiente da empresa e cada parceiro, garantindo acesso direto ao bucket S3.
**D)** Habilitar o AWS Transfer Family com um único usuário SFTP que todos os parceiros compartilham, usando políticas de bucket S3 para restringir o acesso.

## Pergunta 13
Uma empresa de tecnologia está desenvolvendo um aplicativo móvel focado em realidade aumentada que exige latência ultrabaixa para usuários em diversas cidades metropolitanas. A empresa decidiu utilizar o AWS Wavelength para esse propósito. Considerando a necessidade de integrar o AWS Wavelength com outros serviços AWS para garantir desempenho, segurança e custo-efetividade, qual das seguintes opções representa a melhor prática de arquitetura?

**A)** Utilizar exclusivamente instâncias EC2 para computação e armazenar dados sensíveis diretamente nas instâncias, sem utilizar Amazon S3 ou serviços gerenciados de banco de dados.
**B)** Instalar todas as aplicações e bancos de dados diretamente nas zonas AWS Wavelength, sem integração com outras regiões AWS.
**C)** Configurar as instâncias EC2 nas zonas AWS Wavelength integradas a uma Amazon VPC na região AWS mais próxima, utilizando AWS Direct Connect para otimizar o tráfego de dados entre a zona Wavelength e a região principal.
**D)** Implementar a solução sem integração com AWS Direct Connect, confiando exclusivamente em conexões pela internet pública.

## Pergunta 14
Um arquiteto de soluções está projetando uma arquitetura para um sistema de processamento de dados em tempo real usando instâncias EC2 dentro de uma VPC. O sistema deve ajustar a capacidade de computação automaticamente com base na carga de trabalho. Como o arquiteto pode utilizar o Amazon CloudWatch e outros serviços da AWS para garantir escalabilidade, monitoramento eficiente e otimização de custos?

**A)** Configurar CloudWatch para monitorar a utilização da CPU e configurar Auto Scaling para adicionar ou remover instâncias EC2 baseando-se nas métricas de CloudWatch.
**B)** Implementar o CloudWatch Logs para armazenar logs de monitoramento, mas usar um cronograma fixo no Auto Scaling para prever a escalabilidade.
**C)** Aplicar CloudWatch Alarms para disparar notificações via SNS aos administradores do sistema para que adicionem ou removam instâncias EC2 manualmente.
**D)** Usar CloudWatch Dashboards para visualização de dados, mas manter a escalabilidade das instâncias EC2 de forma manual.

## Pergunta 15
Uma empresa deseja adotar uma abordagem proativa na melhoria de seus workloads AWS para garantir a aderência às melhores práticas de arquitetura. Como parte disso, o arquiteto de soluções propõe o uso do AWS Well-Architected Tool. Qual das seguintes ações é a mais recomendada para integrar este serviço de forma a garantir uma análise contínua e automatizada da conformidade ao framework Well-Architected?

**A)** Definir alarmes no Amazon CloudWatch para alertar sobre violações de práticas recomendadas que necessitem de revisão no AWS Well-Architected Tool.
**B)** Configurar o AWS Config e o AWS Lambda para disparar avaliações automatizadas baseadas no AWS Well-Architected Tool após mudanças significativas no ambiente.
**C)** Executar revisões manuais periódicas usando o AWS Well-Architected Tool para identificar problemas de conformidade.
**D)** Usar o AWS CloudTrail para monitorar e registrar todas as chamadas de API, analisando-as com o AWS Well-Architected Tool a cada seis meses.
**E)** Instalar agentes de software em instâncias EC2 que enviam relatórios diários ao AWS Well-Architected Tool para revisão.

## Pergunta 16
Uma empresa deseja implementar uma solução de Disaster Recovery para suas aplicações críticas que atualmente residem em um ambiente VMware on-premises. Eles estão planejando utilizar o VMware Cloud on AWS para replicar e gerenciar suas VMs na nuvem. Além da replicação, qual a melhor estratégia para garantir a acessibilidade e a segurança dos dados replicados?

**A)** Armazenar os backups das VMs diretamente em instâncias do Amazon EC2 para acesso rápido e flexível.
**B)** Replicar os dados para múltiplas regiões do VMware Cloud on AWS sem criar backups adicionais, confiando apenas na replicação.
**C)** Utilizar o Amazon S3 Glacier para o backup das VMs a partir do VMware Cloud on AWS, garantindo armazenamento econômico de longo prazo.
**D)** Utilizar os recursos nativos de snapshot e backup do VMware Cloud on AWS, integrados a serviços AWS como o Amazon S3 para armazenamento seguro e durável dos backups das VMs.

## Pergunta 17
Uma empresa está planejando migrar várias aplicações legadas para a AWS e deseja utilizar o AWS Application Migration Service para minimizar as interrupções durante a transição. As aplicações incluem bancos de dados críticos e aplicações baseadas em cliente-servidor que exigem alta disponibilidade e robustez contra falhas. Qual das seguintes opções representa a estratégia mais adequada para garantir uma migração bem-sucedida e com alta disponibilidade utilizando o AWS Application Migration Service? (Selecione duas.)

**A)** Utilizar o AWS Application Discovery Service antes do AWS Application Migration Service para realizar uma avaliação detalhada e planejamento da migração.
**B)** Implementar todas as medidas de segurança somente após a conclusão da migração para garantir que o ambiente esteja estável antes de aplicar controles de segurança.
**C)** Migrar as aplicações sem realizar qualquer modificação na configuração para preservar integralmente o ambiente legado e evitar incompatibilidades.
**D)** Configurar o AWS Application Migration Service para replicar servidores em múltiplas zonas de disponibilidade e utilizar serviços gerenciados como Amazon RDS para bancos de dados e Elastic Load Balancing para distribuir o tráfego entre instâncias.
**E)** Utilizar uma única instância EC2 para hospedar todas as aplicações migradas, visando minimizar os custos operacionais.

## Pergunta 18
Uma empresa precisa implementar uma aplicação web altamente disponível e segura na AWS. A aplicação deve estar acessível globalmente com latência mínima. Qual das seguintes estratégias utilizando AWS CloudFormation seria a mais eficaz para implementar uma infraestrutura que atenda a esses requisitos?

**A)** Utilizar um único template do AWS CloudFormation para lançar todos os recursos em uma única região da AWS, sem configuração de roteamento global.
**B)** Implementar múltiplos stacks do AWS CloudFormation, cada um em uma região diferente, utilizando o Amazon Route 53 para gerenciamento de tráfego geográfico e balanceamento baseado em latência.
**C)** Usar AWS CloudFormation junto com o AWS Global Accelerator para melhorar a performance da aplicação em múltiplas regiões, mas sem implementar múltiplos stacks regionais.
**D)** Criar um único stack no AWS CloudFormation com instâncias Amazon EC2 em Auto Scaling dentro de uma única região, sem utilizar serviços adicionais de roteamento ou balanceamento de tráfego global.

## Pergunta 19
Uma empresa deseja analisar sentimentos e elementos-chave em comentários de clientes armazenados no Amazon S3 usando o Amazon Comprehend. A empresa possui requisitos rigorosos de segurança e quer garantir que apenas instâncias EC2 específicas dentro de uma VPC possam acessar os dados no Comprehend. Qual das seguintes configurações atenderia melhor a esses requisitos?

**A)** Configurar uma política de bucket no Amazon S3 para permitir acesso apenas ao serviço Amazon Comprehend.
**B)** Implementar uma função AWS Lambda para intermediar o acesso ao Amazon Comprehend, invocando essa função apenas a partir da VPC.
**C)** Usar IAM roles com políticas que restrinjam o acesso ao Amazon Comprehend exclusivamente às instâncias EC2 autorizadas.
**D)** Configurar um VPC endpoint do tipo interface para o Amazon Comprehend e restringir o acesso utilizando grupos de segurança associados ao endpoint, permitindo somente as instâncias EC2 específicas na VPC.

## Pergunta 20
Uma empresa de serviços financeiros precisa implementar um módulo de segurança de hardware (HSM) para gerenciamento de chaves criptográficas que deve ser altamente disponível e resiliente. Qual das seguintes opções descreve a melhor solução usando o AWS CloudHSM juntamente com outros serviços AWS para atender a esses requisitos?

**A)** Combinar serviços de CloudHSM e Amazon S3 utilizando o S3 para backup das chaves criptográficas.
**B)** Implantar CloudHSMs em múltiplas Availability Zones (AZs) dentro de uma região e configurar sincronização entre eles para garantir alta disponibilidade e resiliência.
**C)** Utilizar o AWS KMS com políticas de IAM para controle de acesso, sem o uso de CloudHSM.
**D)** Implantar uma única instância CloudHSM em uma única Availability Zone (AZ).
**E)** Usar EC2 Instance Store como local de armazenamento de chaves criptográficas controlado manualmente.

## Pergunta 21
Uma empresa deseja melhorar a governança e a eficiência na gestão de custos para seus recursos da AWS distribuídos por múltiplas contas. Eles decidiram usar o AWS Organizations para criar uma estrutura organizacional que facilite a consolidação de faturas e a aplicação automática de políticas de conformidade. Qual das seguintes estratégias usando AWS Organizations irá ajudá-los a alcançar seus objetivos de uma maneira mais eficaz?

**A)** Utilizar o modelo de serviços gerenciados para todas as contas dentro da organização.
**B)** Configurar unidades organizacionais (OUs) e aplicar políticas de serviço (Service Control Policies - SCPs) para cada OU conforme os requisitos específicos de acesso e segurança.
**C)** Adotar uma abordagem flat para a estrutura de contas sem utilizar Service Control Policies (SCPs), para simplificar a configuração.
**D)** Depender exclusivamente do AWS Identity and Access Management (IAM) para o gerenciamento de acessos entre as contas.

## Pergunta 22
Um arquiteto de soluções está projetando uma aplicação web usando AWS Elastic Beanstalk e precisa garantir alta disponibilidade, escalabilidade e segurança. A aplicação deve estar acessível apenas dentro de uma VPC e interagir com um banco de dados RDS MySQL. Qual das seguintes configurações é recomendada para garantir essas necessidades enquanto utiliza os recursos da AWS de maneira eficiente?

**A)** Utilizar instâncias Elastic Beanstalk dentro da VPC, mas com acesso direto à internet e configurar o RDS como single-AZ para reduzir custos.
**B)** Configurar Elastic Beanstalk com políticas de auto scaling fora da VPC e utilizar uma instância de banco de dados RDS single-AZ.
**C)** Utilizar uma configuração de ambiente Elastic Beanstalk com instâncias EC2 em uma única zona de disponibilidade e configurar o RDS fora da VPC.
**D)** Configurar o Elastic Beanstalk para lançar instâncias EC2 distribuídas em múltiplas zonas de disponibilidade (multi-AZ) com balanceamento de carga, e configurar o banco de dados RDS MySQL em modo multi-AZ dentro da mesma VPC.

## Pergunta 23
Um arquiteto de soluções está projetando um sistema híbrido para processamento de dados sensíveis e precisa executar containers tanto em instâncias AWS EC2 quanto em servidores on-premise. Para garantir uma gestão centralizada e segurança reforçada, o arquiteto escolheu usar o Amazon ECS Anywhere. Considerando a necessidade de acessar um bucket S3 para armazenamento dos dados processados e executar tarefas de forma escalável, qual das seguintes configurações é a mais adequada?

**A)** Usar uma instância EC2 dentro de uma VPC com um Internet Gateway e políticas de IAM para controle de acesso aos buckets S3, sem utilizar ECS Anywhere para o ambiente on-premise.
**B)** Configurar o ECS Anywhere com instâncias on-premise conectadas a uma VPC via VPN e aplicar políticas de MFA para acesso ao ECS e ao S3.
**C)** Configurar o ECS Anywhere para gerenciar containers tanto nas instâncias EC2 quanto no hardware on-premise, integrando com IAM para políticas de acesso rigorosas ao bucket S3.
**D)** Utilizar apenas políticas de Segurança de Grupo (Security Groups) da Amazon EC2 para gerenciar o acesso ao bucket S3, sem integração específica com o ECS Anywhere.

## Pergunta 24
Uma empresa utiliza várias instâncias EC2 para hospedar seu aplicativo de comércio eletrônico, distribuídas entre múltiplas zonas de disponibilidade para garantir alta disponibilidade e tolerância a falhas. A equipe de operações deseja implementar o AWS X-Ray para analisar e otimizar o desempenho do aplicativo. Qual é a forma mais eficaz de integrar o AWS X-Ray para garantir uma implementação segura sem afetar negativamente a performance das instâncias?

**A)** Instalar o daemon do AWS X-Ray em cada instância EC2 e configurar as regras de segurança da VPC para permitir comunicações seguras entre as instâncias e o serviço AWS X-Ray.
**B)** Configurar o AWS X-Ray utilizando AWS Lambda para processamento dos dados de traces, mitigando a carga sobre as instâncias EC2.
**C)** Utilizar o Amazon CloudWatch ao invés do AWS X-Ray, pois ele fornece insights detalhados sobre a utilização de recursos sem necessidade de instalação adicional.
**D)** Habilitar o AWS X-Ray nas instâncias EC2 ajustando as políticas de IAM para permitir que o X-Ray envie dados diretamente para o Amazon S3 para análise de longo prazo.

## Pergunta 25
Uma empresa de software deseja otimizar o gerenciamento de licenças para suas instâncias EC2 distribuídas globalmente, garantindo conformidade com requisitos regulatórios, minimizando custos e reduzindo a sobrecarga administrativa. Eles decidiram utilizar o AWS License Manager. Qual é a melhor abordagem para implementar o AWS License Manager e alcançar esses objetivos?

**A)** Implantar um software de terceiros para gerenciamento de licenças em uma instância EC2 dedicada, para controlar as licenças das demais instâncias.
**B)** Utilizar políticas do IAM para restringir o acesso ao AWS License Manager apenas a administradores seniores, minimizando alterações indevidas nas configurações de licenças.
**C)** Ativar o AWS License Manager apenas na região principal onde a maioria das instâncias EC2 está hospedada, concentrando o gerenciamento de licenças nessa região.
**D)** Criar regras de gerenciamento de licença que monitorem o uso em todas as regiões da AWS e configurem alertas automáticos quando os limites de licença estiverem próximos de serem atingidos, garantindo conformidade e controle centralizado.

## Pergunta 26
Uma empresa planeja automatizar o processamento de arquivos de imagem recebidos, utilizando AWS Lambda para escalar conforme a demanda. No entanto, esses arquivos são confidenciais e devem ser processados de forma segura. Qual das seguintes opções é a mais adequada para garantir tanto a escalabilidade quanto a segurança no acesso aos dados processados pelo Lambda?

**A)** Habilitar a criptografia padrão no S3 e controlar o acesso usando Access Control Lists (ACLs) para os buckets onde os arquivos são armazenados.
**B)** Implementar uma função Lambda sem controles adicionais de acesso, confiando exclusivamente nas permissões padrão do IAM.
**C)** Configurar o AWS Lambda para executar dentro de uma VPC com acesso restrito a buckets S3 específicos, utilizando políticas de IAM detalhadas para controlar permissões.
**D)** Utilizar um servidor EC2 dedicado para processar os arquivos e armazená-los em volumes EBS criptografados, sem usar Lambda.

## Pergunta 27
Uma empresa global deseja conectar múltiplas VPCs em diferentes regiões AWS de forma segura e eficiente, permitindo a escalabilidade da rede e o controle de acesso granular às suas instâncias EC2 e serviços S3. Além disso, busca incorporar uma estratégia eficaz de custo e alta disponibilidade. Qual das seguintes abordagens é a mais adequada para alcançar esses objetivos?

**A)** Instalar uma instância EC2 em cada VPC para atuar como um roteador NAT.
**B)** Implementar AWS Transit Gateway com rotas inter-regionais.
**C)** Configurar peering entre as VPCs manualmente.
**D)** Usar um Virtual Private Gateway (VGW) para cada VPC.

## Pergunta 28
Uma empresa internacional precisa implementar uma solução de tradução automática para documentos armazenados no Amazon S3, que serão acessados via uma aplicação hospedada em uma instância EC2. O acesso ao serviço Amazon Translate deve ser altamente seguro e otimizado em termos de custo. Qual das seguintes opções descreve a melhor estratégia para integrar o Amazon Translate de forma segura e custo-efetiva?

**A)** Utilizar o Amazon Translate dentro de uma VPC, estabelecendo um VPC Endpoint para o Amazon Translate e aplicando políticas de IAM estritas para controlar o acesso.
**B)** Manter os documentos no S3 sem replicações, e instalar um agente de tradução no mesmo servidor EC2 que hospeda a aplicação.
**C)** Implementar uma política de failover automático para outra região AWS nos casos de indisponibilidade do Amazon Translate.
**D)** Criar instâncias EC2 em uma zona de disponibilidade isolada e acessar o Amazon Translate diretamente pela Internet.

## Pergunta 29
Um arquiteto de soluções está projetando um ambiente na AWS onde a segurança e a análise de atividades suspeitas são prioritárias. Devido à natureza sensível dos dados, é crucial detectar e responder rapidamente a possíveis ameaças ou comportamentos anormais. Como o Amazon Detective pode ser integrado com outros serviços AWS para fortalecer a segurança e a visibilidade das atividades na rede?

**A)** Configurar o Amazon Detective para realizar backups diários automáticos de dados importantes.
**B)** Utilizar o Amazon Detective para analisar logs de VPC Flow Logs, AWS CloudTrail e Amazon GuardDuty para a detecção de atividades suspeitas.
**C)** Integrar o Amazon Detective com AWS IAM para gestão de identidades e análises de comportamento baseadas em permissões.
**D)** Implementar o Amazon Detective para automaticamente redimensionar os recursos de computação em resposta a picos de demanda detectados.
**E)** Integrar o Amazon Detective com Amazon EC2 para análises automáticas e escaláveis dos logs de segurança.

## Pergunta 30
Uma empresa de mídia global está enfrentando latência e instabilidade no tráfego dos usuários finais ao acessar seu aplicativo web hospedado em múltiplas regiões da AWS. Para melhorar essa situação, a empresa planeja implementar o AWS Global Accelerator. Qual das seguintes configurações atende melhor à necessidade de melhorar o desempenho e a disponibilidade global, mantendo os controles de segurança adequados?

**A)** Configurar o AWS Global Accelerator para direcionar todas as requisições dos usuários para um bucket do Amazon S3, esperando melhorar o desempenho na entrega de conteúdo.
**B)** Implementar o AWS Global Accelerator com endpoints configurados apenas para instâncias EC2 em uma única região da AWS.
**C)** Implementar o AWS Global Accelerator em conjunto com o Amazon CloudFront na frente dos endpoints de serviço, mas sem integrar ALBs ou instâncias EC2 diretamente.
**D)** Utilizar o AWS Global Accelerator para direcionar o tráfego para múltiplos Application Load Balancers (ALBs) distribuídos em várias regiões, restringindo o acesso por meio de Security Groups configurados adequadamente.

## Pergunta 31
Uma empresa está projetando uma solução na AWS que exige compliance com normas internacionais de segurança de dados para operar em vários países. Para garantir que todos os aspectos da solução estejam em conformidade, o arquiteto deve validar se os serviços da AWS que pretende usar estão em conformidade com tais normas. Como a AWS Artifact pode ajudar neste cenário?

**A)** AWS Artifact gera relatórios em tempo real sobre o estado atual da infraestrutura em relação às normas de conformidade.
**B)** AWS Artifact é um serviço para gerenciamento de custos relacionados com a conformidade de serviços na nuvem.
**C)** AWS Artifact oferece relatórios de auditoria que validam a conformidade dos serviços usados.
**D)** AWS Artifact automaticamente configura serviços da AWS para serem compatíveis com normas internacionais.

## Pergunta 32
Uma empresa está implantando uma aplicação web crítica na AWS que requer alta disponibilidade e proteção contra ataques DDoS. A empresa decidiu usar o Amazon EC2 para hospedar a aplicação e o Amazon S3 para armazenamento de dados. Considerando as necessidades de segurança e disponibilidade, qual das seguintes opções representa a melhor estratégia para integrar o AWS Shield para proteger os recursos da empresa?

**A)** Implementar um Application Load Balancer (ALB) com AWS Shield Standard e configurar regras de segurança nos security groups das instâncias EC2 para proteção contra ataques DDoS.
**B)** Ativar o AWS Shield Standard para proteger as instâncias EC2 e implementar o AWS WAF com regras personalizadas diretamente no Elastic Load Balancer (ELB).
**C)** Configurar o AWS Shield Advanced com Amazon CloudFront e Amazon Route 53 para proteger as instâncias EC2 e ativar o AWS WAF no CloudFront para regras personalizadas de segurança.
**D)** Usar apenas o AWS Shield Advanced para proteger tanto as instâncias EC2 quanto o Amazon S3, sem necessidade de configurar o AWS WAF, pois o Shield oferece proteção completa contra todos os tipos de ataques.

## Pergunta 33
Uma empresa de tecnologia está projetando uma aplicação crítica que utiliza buckets do Amazon S3 para armazenamento de dados confidenciais. Eles desejam garantir que os dados armazenados sejam criptografados tanto em trânsito quanto em repouso. Qual das seguintes configurações assegura que a criptografia em repouso no S3 seja gerenciada corretamente utilizando o AWS Key Management Service (AWS KMS) e seguindo as melhores práticas de segurança?

**A)** Utilizar uma chave assimétrica pública mantida no lado do cliente para criptografar os objetos do S3, enquanto armazena a chave privada no AWS KMS.
**B)** Criptografar os dados client-side antes de enviá-los ao S3 usando uma biblioteca de criptografia de terceiros.
**C)** Habilitar a criptografia padrão do S3 usando chaves geradas e gerenciadas pelo próprio S3 (SSE-S3).
**D)** Usar AWS KMS com chaves geradas pelo cliente (SSE-KMS) e garantir que as chaves sejam rotacionadas a cada 90 dias.

## Pergunta 34
Uma empresa deseja implementar o Amazon DocumentDB para suportar uma aplicação que requer alta disponibilidade e recuperação rápida em caso de desastres. Qual das seguintes implementações maximizará a alta disponibilidade e a resiliência, considerando aspectos de Disaster Recovery (DR), para o Amazon DocumentDB?

**A)** Utilizar uma única instância do DocumentDB em uma única zona de disponibilidade.
**B)** Criar réplicas do DocumentDB apenas dentro de uma única região AWS sem considerar zonas de disponibilidade diferentes.
**C)** Configurar o DocumentDB para utilizar uma política de IAM que restrinja o acesso aos snapshots para certos usuários AWS.
**D)** Implementar instâncias do DocumentDB em múltiplas zonas de disponibilidade, com backups automáticos e snapshots para o Amazon S3.
**E)** Implementar o DocumentDB em uma zona de disponibilidade com backups automáticos desativados para economizar custos.

## Pergunta 35
Um arquiteto de soluções está projetando uma arquitetura de aplicativo na AWS que inclui serviços como Amazon EC2, S3 e VPC. A empresa deseja garantir que seus custos com a AWS permaneçam previsíveis e otimizados ao longo do tempo. Qual das seguintes ações seria a mais eficaz para ajudar o arquiteto a monitorar e gerenciar os custos de consumo de recursos AWS de forma proativa? (Selecione duas.)

**A)** Aplicar etiquetas (tags) de alocação de custos em todos os recursos e analisar os dados com scripts personalizados.
**B)** Implementar Auto Scaling em todas as instâncias EC2 para ajustar automaticamente a capacidade com base na demanda.
**C)** Utilizar o AWS Cost Explorer para monitorar, analisar e visualizar os custos e uso dos serviços AWS ao longo do tempo.
**D)** Habilitar o IAM Access Analyzer em todos os recursos para garantir segurança e conformidade.
**E)** Criar alertas de orçamento (budgets) com o AWS Budgets para notificar quando os gastos se aproximarem do limite definido.

## Pergunta 36
Uma empresa de e-commerce deseja implementar o Amazon DynamoDB para gerenciar inventários e realizar transações de vendas. A aplicação deve ser altamente disponível e resistente a falhas regionais. Além disso, é necessário que a solução seja otimizada para custo sem sacrificar o desempenho. Qual das seguintes estratégias é a mais adequada para atender a esses requisitos?

**A)** Implementar o DynamoDB com a configuração padrão sem nenhuma replicação entre regiões.
**B)** Habilitar o DynamoDB Accelerator (DAX) para aprimorar o desempenho de leitura e distribuir o tráfego entre várias mesas em regiões diferentes.
**C)** Usar DynamoDB com DynamoDB Streams habilitado e replicar os dados manualmente para outra região.
**D)** Utilizar o DynamoDB Global Tables para criar automaticamente réplicas ativas dos dados em múltiplas regiões.

## Pergunta 37
Um arquiteto de soluções está projetando um sistema para detectar e prevenir fraudes em tempo real em uma aplicação de comércio eletrônico. O sistema deve ser capaz de avaliar transações à medida que ocorrem, com integração com uma base de dados de histórico de transações e logs armazenados no Amazon S3. Considerando a necessidade de garantir segurança, controle de acesso e otimização de custos, qual das seguintes opções descreve a melhor abordagem utilizando o Amazon Fraud Detector juntamente com outros serviços da AWS?

**A)** Utilizar AWS Lambda para processar os logs armazenados no Amazon S3 e invocar o Amazon Fraud Detector para avaliar cada transação em tempo real, aplicando políticas do IAM para controle rigoroso de acesso.
**B)** Implementar o Amazon Fraud Detector onde os modelos são treinados usando Amazon EC2 para processamento dos dados históricos e Amazon S3 para entrada dos logs de transações.
**C)** Direcionar todas as transações através de uma instância de VPC dedicada para o Amazon Fraud Detector, utilizando o Amazon S3 apenas para backups dos resultados.
**D)** Utilizar Amazon EC2 para hospedar uma aplicação que acessa diretamente o Amazon Fraud Detector e armazenar logs no Amazon EBS para análise posterior.

## Pergunta 38
Uma empresa de mídia precisa transferir 100 TB de dados de vídeo de várias filiais em locais remotos para a AWS. A conectividade de internet é instável e com baixa largura de banda nesses locais. Como arquiteto de soluções, qual é a estratégia mais eficaz para transferir os dados enquanto se mantém controle de acesso adequado?

**A)** Usar o AWS Snowball com políticas IAM para controlar o acesso.
**B)** Configurar um Direct Connect entre os locais remotos e a AWS.
**C)** Transferir os dados diretamente usando o Amazon S3 Transfer Acceleration.
**D)** Utilizar o Amazon EC2 para criar uma solução customizada de transferência de dados.

## Pergunta 39
Uma empresa deseja implementar o Amazon Kendra para melhorar a busca de documentos armazenados em diversos buckets do Amazon S3 e garantir que apenas os usuários autorizados possam realizar consultas. Qual abordagem de segurança e desenho de arquitetura você recomendaria para atender esses requisitos? (Selecione duas.)

**A)** Habilitar o controle de acesso baseado em políticas IAM diretamente nos buckets S3 e configurar o Amazon Kendra para usar uma IAM Role com permissões mínimas necessárias para acessar esses buckets.
**B)** Usar um bucket S3 público para otimizar o acesso e configurar o Kendra para realizar consultas usando um usuário IAM com permissões administrativas totais.
**C)** Configurar o Kendra para acessar os dados do S3 usando uma IAM Role com as permissões mais abrangentes possíveis para simplificar o gerenciamento.
**D)** Configurar o Amazon Kendra para acessar os buckets S3 usando uma IAM Role com permissões específicas e garantir que as políticas de bucket S3 restrinjam o acesso apenas aos usuários autorizados, sem necessidade de endpoints privados ou ACLs.
**E)** Configurar diferentes instâncias do Kendra para cada departamento usando VPC Peering para cada instância e políticas IAM específicas para cada bucket S3.

## Pergunta 40
Uma empresa deseja otimizar custos enquanto mantém a segurança e a privacidade no acesso a serviços AWS críticos, que estão hospedados em uma VPC separada. Eles precisam garantir que o acesso interno aos serviços seja feito sem expor os dados ao tráfego público da internet. Qual das seguintes soluções usando AWS PrivateLink é a mais apropriada para atingir esse objetivo?

**A)** Utilizar um NAT Gateway para controlar o tráfego de saída e entrada da VPC, garantindo que o acesso aos serviços críticos seja seguro.
**B)** Adotar um AWS Direct Connect para estabelecer uma conexão privada e dedicada entre o datacenter da empresa e a AWS, garantindo maior segurança no tráfego.
**C)** Configurar uma conexão de VPC Peering entre a VPC da empresa e a VPC onde os serviços críticos estão hospedados para permitir comunicação privada entre elas.
**D)** Criar endpoints de serviço AWS PrivateLink para os serviços críticos e configurá-los na VPC da empresa, permitindo acesso privado e seguro sem expor dados à internet pública.

## Pergunta 41
Um arquiteto de soluções está projetando uma aplicação web que requer integração de dados em tempo real de diferentes fontes de dados, utilizando AWS AppSync. A aplicação deve garantir altos níveis de segurança, confiabilidade e controle de acesso eficiente a esses dados. Qual das seguintes estratégias seria mais apropriada para a integração dessas fontes de dados com o AWS AppSync, mantendo a aplicação segura e resistente?

**A)** Configurar várias instâncias Amazon EC2 em diferentes regiões para hospedar as fontes de dados e realizar consultas diretas ao AWS AppSync.
**B)** Utilizar AWS Direct Connect para integrar diretamente fontes de dados on-premises com o AWS AppSync.
**C)** Desenvolver resolvers personalizados no AWS AppSync que utilizem funções AWS Lambda para integrar com fontes de dados como Amazon RDS e Amazon DynamoDB.
**D)** Incorporar um Amazon VPC para isolar o AWS AppSync e as fontes de dados, utilizando VPC Peering para conexões seguras entre diferentes VPCs quando necessário.

## Pergunta 42
Uma empresa de segurança deseja implementar um sistema de monitoramento em tempo real usando câmeras IP em vários locais geográficos, com o objetivo de detectar e alertar automaticamente sobre atividades suspeitas. Para garantir escalabilidade, resiliência e segurança na transmissão e análise dos vídeos, qual é a melhor abordagem para incorporar o Amazon Kinesis Video Streams e outros serviços AWS?

**A)** Transmitir os vídeos diretamente para o Amazon S3 e usar o Amazon Rekognition Video para análise das atividades suspeitas, aproveitando o armazenamento de longo prazo e as capacidades analíticas diretamente no S3.
**B)** Capturar os vídeos usando AWS Direct Connect para facilitar a transferência direta para instâncias EC2, onde o processamento de vídeo é realizado, e então transmitir os dados para o Amazon Kinesis Video Streams.
**C)** Usar Amazon Kinesis Video Streams para capturar os vídeos, processar os dados com AWS Lambda para detecção de atividades suspeitas e armazenar os dados em Amazon RDS para revisões futuras.
**D)** Implementar Amazon Kinesis Video Streams para captura e transmissão de vídeo em tempo real, processar os vídeos com Amazon Rekognition Video para análise inteligente, integrar com Amazon CloudWatch para monitoramento e alertas automáticos, e armazenar os arquivos de vídeo no Amazon S3 após a análise.

## Pergunta 43
Uma empresa está utilizando o Amazon Elastic Container Registry (ECR) para gerenciar imagens de containers Docker utilizadas em diversas aplicações. O arquiteto de soluções está encarregado de projetar esta infraestrutura garantindo a segurança, controle de acesso e otimização de custos. Qual é a estratégia mais eficaz para controlar o acesso às imagens do ECR e monitorar o uso?

**A)** Configurar políticas IAM para controle de acesso e Amazon S3 Lifecycle Policies para gestão de custos de armazenamento.
**B)** Aplicar uma Virtual Private Cloud (VPC) para isolar o ambiente ECR e usar o Amazon Inspector para análises de segurança.
**C)** Implementar políticas de segurança baseadas em IAM para acesso ao ECR e utilizar o AWS CloudTrail para auditoria de acesso.
**D)** Utilizar Amazon Cognito para autenticação de usuários e Amazon CloudWatch para monitoramento.

## Pergunta 44
Uma empresa deseja implementar o Amazon OpenSearch Service para analisar logs de aplicações e monitorar o desempenho em tempo real. É fundamental que a solução seja segura, escalável e custo-eficiente. Considerando esses requisitos, qual das seguintes configurações é a mais adequada?

**A)** Implementar o OpenSearch Service dentro de uma Amazon VPC, integrar com zonas de disponibilidade múltiplas, aplicar políticas de IAM para controle de acesso e fazer backups regulares para o Amazon S3.
**B)** Implementar o OpenSearch Service sem Amazon VPC e habilitar o acesso público com restrições de IP usando grupos de segurança.
**C)** Implementar o OpenSearch Service dentro de uma Amazon VPC, usar domínios com instâncias do tipo On-Demand para todas as operações, e habilitar o Amazon Cognito para controle de acesso.
**D)** Usar apenas instâncias reservadas do OpenSearch Service para reduzir custos, independentemente de picos sazonais de carga, e ignorar a necessidade de integrações com outros serviços AWS.

## Pergunta 45
Uma empresa está implementando o Amazon Managed Service for Prometheus (AMP) para monitorar suas aplicações distribuídas em containers na Amazon Elastic Kubernetes Service (EKS). Eles estão preocupados com a segurança e controle de acesso ao AMP e querem garantir que apenas as cargas de trabalho autorizadas possam enviar métricas para o AMP. Como arquiteto de soluções, qual das seguintes opções você recomendaria para atender a esse requisito? (Selecione três.)

**A)** Configurar o AWS PrivateLink para criar um endpoint privado para o AMP, permitindo que as cargas de trabalho enviem métricas por uma conexão privada dentro da VPC.
**B)** Habilitar os logs de controle de API do Prometheus e monitorar manualmente qualquer acesso não autorizado ao AMP.
**C)** Utilizar políticas do IAM para controlar o acesso ao AMP, garantindo que apenas identidades autorizadas possam enviar métricas.
**D)** Habilitar a autenticação AWS SigV4 para garantir que apenas cargas de trabalho autenticadas possam enviar métricas ao AMP.
**E)** Utilizar buckets do Amazon S3 para intermediar a coleta e o envio de métricas para o Amazon Managed Service for Prometheus.
**F)** Implementar o Amazon CloudFront na frente do endpoint do AMP para restringir o envio de métricas apenas a cargas de trabalho autorizadas.

## Pergunta 46
Uma empresa deseja implementar um data lake usando AWS Lake Formation para centralizar dados coletados de diversas fontes, incluindo dados em tempo real e batch. A segurança e compliance são prioritários, requerendo que apenas subconjuntos específicos de dados sejam acessíveis por diferentes equipes de analistas, com restrições baseadas em roles e atributos. Adicionalmente, a empresa busca uma solução que possibilite escalar conforme o crescimento dos dados e otimize custos. Considerando esse cenário, qual das abordagens abaixo é a mais adequada para configurar o ambiente de data lake?

**A)** Configurar múltiplas instâncias EC2, cada uma hospedando um tipo diferente de dado, e usar grupos de segurança para isolamento e controle de acesso.
**B)** Utilizar Amazon S3 como armazenamento principal, configurar IAM roles para controle de acesso e implementar AWS Lake Formation para definir permissões granulares a nível de coluna, garantindo segurança, compliance e escalabilidade.
**C)** Empregar AWS Redshift para todas as operações de dados, desconsiderando o uso de um ambiente de data lake para centralização e gerenciamento dos dados.
**D)** Criar um bucket S3 e fornecer acesso aberto a todos os usuários dentro da empresa para simplicidade operacional e facilidade de acesso aos dados.

## Pergunta 47
Uma empresa deseja implementar uma solução de streaming de dados em tempo real usando o Amazon MSK (Managed Streaming for Apache Kafka), que deve ser altamente disponível, segura e escalável. Considerando o cenário onde a carga de trabalho de dados pode aumentar significativamente durante eventos específicos, qual a estratégia mais eficiente para garantir performance e custo-efetividade, sem comprometer a segurança e conformidade?

**A)** Usar instâncias reservadas do Amazon MSK exclusivamente para reduzir custos.
**B)** Configurar Amazon MSK em uma única zona de disponibilidade para simplificar o gerenciamento.
**C)** Implementar o Amazon MSK com clusters em múltiplas zonas de disponibilidade e usar Auto Scaling baseado em métricas do CloudWatch.
**D)** Habilitar o backup automatizado do Amazon MSK para armazenamento no Amazon S3 e criptografar os dados usando chaves do AWS KMS.

## Pergunta 48
Uma empresa de pesquisa médica está utilizando o AWS Batch para processar grandes conjuntos de dados genômicos extremamente sensíveis. Como arquiteto de soluções, qual é a melhor abordagem para configurar o ambiente de processamento, considerando otimização de custos, segurança e compliance?

**A)** Executar os jobs em instâncias reservadas para garantir disponibilidade contínua e utilizar o AWS Shield para proteger os dados contra ataques DDoS.
**B)** Utilizar funções AWS Lambda para processar os dados e armazenar os resultados finalizados no Amazon Glacier para reduzir custos de armazenamento.
**C)** Usar instâncias On-Demand para todos os jobs de processamento e armazenar os dados em um bucket Amazon S3 com criptografia server-side padrão (SSE-S3).
**D)** Configurar o AWS Batch para operar dentro de uma VPC privada, utilizar instâncias Spot para o processamento e ativar criptografia dos dados tanto em trânsito quanto em repouso.

## Pergunta 49
Uma empresa está planejando otimizar a entrega de conteúdo estático para seus usuários globais, utilizando o Amazon S3 como repositório de origem. O conteúdo é altamente sensível e requer controle de acesso rigoroso. Considerando a necessidade de alta disponibilidade e desempenho, qual das seguintes configurações seria a mais adequada para controlar o acesso ao conteúdo usando o Amazon CloudFront?

**A)** Configurar o CloudFront com um bucket S3 público e aplicar políticas de segurança no nível do bucket.
**B)** Delegar o controle de acesso a uma política de IAM anexada ao serviço CloudFront.
**C)** Habilitar o AWS WAF diretamente no CloudFront e usar as ACLs do bucket S3 para controlar o acesso.
**D)** Utilizar Signed URLs com o CloudFront para garantir que apenas usuários com URLs assinados possam acessar o conteúdo.

## Pergunta 50
Uma empresa global deseja implementar o AWS IAM Identity Center (AWS Single Sign-On) para gerenciar o acesso a recursos na AWS de forma segura e centralizada. Considerando que a empresa também utiliza múltiplas contas AWS e serviços de terceiros integrados, qual é a melhor prática para integrar e configurar o AWS IAM Identity Center visando alta disponibilidade e segurança?

**A)** Configurar federação de identidades utilizando o protocolo SAML 2.0 para permitir login único (SSO) tanto em múltiplas contas AWS quanto em serviços de terceiros integrados, garantindo uma gestão centralizada e segura de acessos.
**B)** Configurar o AWS IAM Identity Center para sincronizar com um diretório local (on-premises) por meio de uma conexão VPN segura, garantindo controle centralizado dos usuários.
**C)** Utilizar AWS Direct Connect para estabelecer uma conexão dedicada e de baixa latência entre o AWS IAM Identity Center e as infraestruturas externas da empresa.
**D)** Implementar um esquema de autenticação multifator (MFA) para o AWS IAM Identity Center, distribuindo tokens de segurança aos usuários para aumentar a proteção das credenciais.

## Pergunta 51
Uma empresa está utilizando o Amazon ECR para armazenar imagens de containers utilizadas em diferentes ambientes de desenvolvimento, teste e produção. Eles desejam implementar uma estratégia para reduzir custos, mantendo altos padrões de segurança e controle de acesso diferenciado baseado em cada ambiente. Qual das seguintes abordagens é a mais apropriada para atender a essa necessidade?

**A)** Utilizar uma única política de IAM com permissões abrangentes e aplicar tags nas imagens para diferenciar os ambientes.
**B)** Manter as imagens armazenadas em um bucket do S3 e utilizar o AWS Lambda para mover as imagens para o ECR conforme necessário.
**C)** Armazenar todas as imagens em um único repositório e controlar o acesso através de VPC endpoints conectados a cada ambiente.
**D)** Criar repositórios separados em ECR para cada ambiente e usar políticas de IAM para conceder acesso baseado em roles pertencentes aos repositórios apropriados.

## Pergunta 52
Uma empresa de análise de dados deseja implementar o Amazon Athena para executar consultas SQL diretamente em seus conjuntos de dados armazenados no Amazon S3. É fundamental garantir a segurança e o controle de acesso, além de otimizar os custos. Qual das seguintes configurações é a mais eficaz para atender essas demandas?

**A)** Utilizar buckets públicos no S3 e gerenciar acessos via políticas IAM ligadas a cada usuário da plataforma Athena.
**B)** Permitir o acesso irrestrito a todos os serviços da AWS ao bucket do S3 e confiar na configuração de segurança padrão do Athena.
**C)** Criar uma VPC específica para o Athena e configurar VPC Endpoints para o S3, sem usar políticas IAM adicionalmente.
**D)** Configurar o S3 bucket para acesso privado e utilizar políticas IAM para permitir que somente usuários autenticados acessem os dados através do Athena.

## Pergunta 53
Uma empresa deseja automatizar a aplicação de políticas de segurança em todos os seus recursos na AWS, incluindo EC2, S3 e VPCs, mantendo uma gestão centralizada e minimizando o overhead manual. Considerando o uso do AWS Firewall Manager para esta tarefa, qual das seguintes abordagens seria a mais apropriada para atender aos requisitos de segurança e gerenciamento centralizado da empresa?

**A)** Configurar políticas de segurança individualmente para cada serviço (EC2, S3, VPC) por meio dos seus respectivos consoles AWS, sem centralização.
**B)** Delegar a responsabilidade de implementação das políticas de segurança para cada equipe de projeto usar suas próprias ferramentas e processos independentes.
**C)** Utilizar o AWS Firewall Manager para criar, gerenciar e aplicar políticas de segurança de forma centralizada, abrangendo múltiplos serviços AWS e contas dentro da organização.
**D)** Empregar scripts personalizados usando AWS CLI para aplicar políticas de segurança manualmente em cada recurso e serviço.

## Pergunta 54
Uma empresa está utilizando o Amazon EventBridge para orquestrar fluxos de trabalho entre diferentes aplicações AWS. O objetivo é garantir a segurança e rastreabilidade das mensagens processadas. A aplicação deve responder a eventos de criação de arquivo no S3, processar esses dados em uma função Lambda, e eventualmente armazenar os resultados em um banco de dados RDS. Qual das seguintes configurações seria apropriada para gerenciar as permissões de acessos necessárias para esse fluxo de trabalho?

**A)** Implementar uma função de serviço que permita ao EventBridge assumir papéis IAM temporários para executar operações nos serviços necessários.
**B)** Usar uma combinação de políticas de bucket S3, política de execução da função Lambda e políticas de grupo de segurança e acesso do RDS para controlar o acesso de forma granular.
**C)** Criar uma política de IAM específica que permita operações no S3, invocação da função Lambda e acesso ao banco de dados RDS, e anexá-la diretamente ao EventBridge.
**D)** Não é necessário ajustar políticas, pois o Amazon EventBridge automaticamente gerencia as permissões entre os serviços AWS vinculados.

## Pergunta 55
Uma empresa está utilizando o AWS Proton para gerenciar e implantar serviços de microserviços baseados em contêiner, que requerem comunicação frequente entre si. Todavia, existe uma preocupação com os custos relacionados ao tráfego de dados e desempenho. Como arquiteto de soluções, qual é a melhor prática para otimizar a comunicação entre esses serviços enquanto controla os custos?

**A)** Implementar AWS PrivateLink para comunicação entre os microserviços.
**B)** Configurar um NAT Gateway para cada microserviço, garantindo isolamento de rede.
**C)** Habilitar um Elastic Load Balancer (ELB) para distribuir o tráfego entre os microserviços.
**D)** Utilizar Internet Gateway para todas as comunicações entre os microserviços.

## Pergunta 56
Uma empresa global precisa garantir o acesso seguro e escalável a suas aplicações internas hospedadas em uma Amazon VPC a partir de locais remotos. O arquiteto de soluções está considerando a implementação do AWS Client VPN. Quais práticas o arquiteto deve considerar para maximizar a segurança e a otimização de custo deste serviço?

**A)** Utilizar autenticação via IAM role para simplificar o processo de login dos usuários no AWS Client VPN.
**B)** Habilitar o log de conexões do Client VPN e armazenar os logs em um bucket do Amazon S3 com políticas de ciclo de vida para transição automática para o S3 Glacier.
**C)** Configurar grupos de segurança com regras amplas que permitam tráfego de qualquer origem para facilitar o acesso via VPN.
**D)** Configurar o AWS Client VPN para utilizar um único endpoint na VPC, independentemente da localização geográfica dos usuários.

## Pergunta 57
Uma empresa de mídia precisa armazenar grandes volumes de dados de vídeo, garantindo alta disponibilidade e redução de custos. Os dados são acessados frequentemente nos primeiros 30 dias após o upload e ocasionalmente após esse período. Qual das seguintes soluções usando o Amazon S3 seria a mais eficiente em termos de custo e atenderia aos requisitos de disponibilidade?

**A)** Utilizar somente o Amazon S3 Standard para todo o armazenamento de dados, independentemente do padrão de acesso.
**B)** Implementar uma política de ciclo de vida para migrar dados do S3 Standard para o S3 Standard-IA após 30 dias, e posteriormente para o S3 Glacier ou Glacier Deep Archive para armazenamento de longo prazo.
**C)** Utilizar o Amazon S3 One Zone-IA para armazenar todos os dados, visando redução máxima de custos.
**D)** Usar o Amazon S3 Standard-IA para armazenar todos os dados desde o momento do upload, independentemente da frequência de acesso.

## Pergunta 58
Uma empresa deseja automatizar o movimento e a transformação de grandes volumes de dados armazenados em diversos buckets do Amazon S3, processando esses dados via Amazon EC2 e, posteriormente, armazenando os resultados novamente em um bucket S3. Para esta automação, eles estão considerando utilizar o AWS Data Pipeline. Considerando as melhores práticas de arquitetura segura e otimização de custo, qual das seguintes configurações é a mais apropriada? (Selecione duas.)

**A)** Implementar múltiplas pequenas instâncias EC2 que podem ser escaladas horizontalmente conforme necessário, gerenciadas pelo AWS Data Pipeline, combinadas com roles de IAM com permissões mínimas para garantir segurança.
**B)** Criar uma única instância EC2 de grande capacidade para processar todos os dados, independente do volume, e usar AWS Data Pipeline para gerenciar o fluxo de dados.
**C)** Implementar múltiplas pequenas instâncias EC2 que podem ser escaladas horizontalmente conforme necessário, gerenciadas pelo AWS Data Pipeline.
**D)** Utilizar roles de IAM com políticas mínimas necessárias e configurar o AWS Data Pipeline com uma função de serviço vinculada a esses roles para garantir segurança e controle de acesso.
**E)** Manter todos os dados sem transformação para economizar custos com computação e permitir que o AWS Data Pipeline copie apenas os dados entre buckets S3.

## Pergunta 59
Uma empresa deseja implantar o AWS Outposts para trazer recursos da AWS para seu datacenter local, visando otimizar a latência para seus aplicativos críticos. Além disso, eles precisam de uma solução robusta de Disaster Recovery (DR) que inclua backups regulares e a capacidade de recuperar aplicações rapidamente no caso de falhas. Qual das seguintes configurações seria a opção mais adequada para atingir esses objetivos?

**A)** Usar Amazon S3 no Outposts para armazenamento local de backups e Amazon RDS no Outposts para banco de dados.
**B)** Implantar Amazon EFS no Outposts para armazenamento de dados sensíveis e usar Amazon EC2 para operações de backup.
**C)** Configurar backups automatizados para Amazon S3 na região AWS, e usar Amazon EC2 no Outposts para computação local de baixa latência.
**D)** Configurar Amazon RDS no Outposts com replicação automática para Amazon RDS em uma região AWS.

## Pergunta 60
Uma empresa deseja implementar uma estratégia de backup de longo prazo para seus dados críticos com otimização de custos, utilizando o Amazon S3 Glacier. Os dados devem estar rapidamente acessíveis quando requisitados em uma situação de recuperação de desastre. Qual das seguintes estratégias de recuperação você recomendaria para equilibrar a necessidade de acesso rápido aos dados e otimização de custos? (Selecione duas.)

**A)** Adotar uma política de ciclo de vida que transicione dados do Amazon S3 Standard para o S3 Glacier e eventualmente para o Glacier Deep Archive.
**B)** Configurar o Amazon S3 Intelligent-Tiering com arquivamento automático para S3 Glacier.
**C)** Realizar backups apenas no Amazon S3 Standard para garantir a recuperação instantânea dos dados.
**D)** Utilizar exclusivamente o Amazon S3 Glacier Deep Archive para todos os backups.
**E)** Usar o Amazon S3 Glacier com solicitação de recuperação expedida para todos os arquivos.

## Pergunta 61
Um arquiteto de soluções deseja implementar uma solução de armazenamento compartilhado para uma aplicação multi-regional na AWS que exige alta disponibilidade, escalabilidade e acesso confiável a arquivos com latência mínima. A solução deve ainda garantir que os dados possam ser redundantes entre regiões para recuperação de desastres. Qual das seguintes opções seria a mais adequada para atender a esses requisitos utilizando o Amazon Elastic File System (Amazon EFS)?

**A)** Configurar uma VPC peering entre VPCs em diferentes regiões e usar NFS para compartilhar dados de um único EFS.
**B)** Armazenar dados primários no Amazon S3 e usar uma função Lambda para propagar alterações para buckets S3 em várias regiões.
**C)** Configurar o Amazon EFS com EFS Replication para replicar dados entre duas regiões.
**D)** Utilizar múltiplas instâncias EC2 com volumes EBS replicando dados manualmente entre as regiões.

## Pergunta 62
Uma empresa deseja utilizar o AWS Serverless Application Repository para implantar aplicações sem servidor que interagem com recursos críticos de dados. Um requisito chave é garantir que a aplicação tenha acesso seguro ao Amazon S3 para armazenar dados de registro, mas sem acesso público. Considerando as melhores práticas de segurança da AWS, qual das seguintes estratégias você deve implementar para atender a esse requisito?

**A)** Utilizar uma função AWS Lambda com permissões administrativas (acesso root) para permitir que a aplicação interaja com qualquer serviço da AWS, incluindo o Amazon S3.
**B)** Configurar uma política IAM que conceda à aplicação acesso completo (full access) ao Amazon S3 para garantir que ela possa armazenar e recuperar dados sem restrições.
**C)** Criar um VPC Endpoint para o Amazon S3 e configurar uma política de VPC que restrinja o tráfego de rede para o bucket, isolando o acesso da aplicação dentro da rede privada.
**D)** Habilitar o bloqueio de acesso público no Amazon S3 e aplicar uma política de bucket S3 que restrinja o acesso exclusivamente à aplicação, garantindo que somente as identidades autorizadas possam ler e gravar os dados necessários.
**E)** Desativar todas as políticas de segurança para simplificar o gerenciamento de acessos e permitir que a aplicação acesse livremente o Amazon S3.

## Pergunta 63
Uma empresa deseja transformar e analisar um vasto conjunto de dados de logs armazenados no Amazon S3 usando AWS Glue. O objetivo é garantir que os dados sejam processados de forma segura, eficiente e custo-efetiva. Considerando os requisitos de segurança e otimização de custos, qual é a melhor prática para implementar essa solução? (Selecione duas.)

**A)** Ativar o AWS Glue Data Catalog para catalogar os dados, mas realizar as transformações de dados manualmente usando scripts bash em instâncias EC2 para maior flexibilidade.
**B)** Configurar o AWS Glue para processar dados utilizando instâncias EC2 de propósito geral, gerenciando manualmente os recursos para maior controle.
**C)** Utilizar um VPC endpoint do tipo Gateway para permitir que o AWS Glue acesse os dados do S3 sem passar pela internet pública, aumentando a segurança e reduzindo custos de transferência de dados.
**D)** Criar múltiplas cópias dos dados em diferentes regiões para garantir alta disponibilidade durante o processamento com o AWS Glue, mesmo que isso aumente os custos de armazenamento e transferência.
**E)** Habilitar a compressão de dados e formatar os dados em um formato colunar, como Parquet ou ORC, antes de processar com o AWS Glue para reduzir o volume de dados e otimizar o desempenho.

## Pergunta 64
Considerando a necessidade de implementar um sistema de cache altamente disponível que suporte falhas de zona de disponibilidade sem perda de dados, qual é a configuração mais adequada do Amazon ElastiCache?

**A)** Usar o Amazon ElastiCache para Redis com um único nó sem réplicas.
**B)** Usar o Amazon ElastiCache para Redis com Multi-AZ habilitado e failover automático configurado.
**C)** Usar o Amazon ElastiCache para Redis com a configuração padrão de cluster ativada (sharding).
**D)** Usar o Amazon ElastiCache para Memcached com múltiplos nós distribuídos entre diferentes zonas de disponibilidade.

## Pergunta 65
Uma empresa está utilizando o Amazon EKS para orquestrar containers de aplicações críticas que exigem alta disponibilidade e desempenho consistente. O arquiteto de soluções precisa garantir uma recuperação eficaz em caso de falha da zona de disponibilidade sem um aumento significativo nos custos. Qual é a estratégia mais eficaz para alcançar esse objetivo?

**A)** Implementar clusters de Amazon EKS em diferentes regiões e usar o Amazon Route 53 para gerenciamento de tráfego entre regiões.
**B)** Configurar o Amazon EKS para operar em múltiplas zonas de disponibilidade dentro da mesma região, utilizando um Load Balancer para distribuir o tráfego entre elas.
**C)** Utilizar o Amazon EKS em uma única zona de disponibilidade e o Amazon S3 para backups frequentes.
**D)** Usar uma única zona de disponibilidade e aumentar o número de réplicas de pods para manter a disponibilidade.
