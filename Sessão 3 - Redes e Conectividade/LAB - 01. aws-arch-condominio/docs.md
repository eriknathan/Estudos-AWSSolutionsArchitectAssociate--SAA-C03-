# Lab Completo via Terraform — Condomínio AWS (Labs 1, 2 e 3 unificados)

Este projeto reúne, em código Terraform modularizado, tudo o que foi criado ao longo dos **Labs 1, 2 e 3**, já com a nomenclatura da analogia de condomínio. É o ponto único para subir (ou destruir) o ambiente completo, sem precisar montar manualmente os fragmentos espalhados em cada lab.

Cada lab virou um módulo Terraform, chamado a partir do `main.tf` da raiz:

```
aws-arch-condominio/
├── providers.tf              # terraform{} + provider "aws"
├── variables.tf               # my_ip, budget_alert_email, budget_limit_usd (inputs raiz)
├── locals.tf                 # tags comuns (Project/Environment/ManagedBy)
├── terraform.tfvars          # valores reais desses inputs (carregado automaticamente)
├── main.tf                   # orquestra os módulos abaixo
├── outputs.tf                # outputs expostos na raiz
└── modules/
    ├── network/               # Lab 1 — VPC, Subnets, IGW, Route Tables
    ├── security/               # Lab 2 — Security Groups (Fechaduras), Network ACLs (Muros)
    ├── compute/                 # Lab 2 — Instâncias EC2 (Aptos)
    ├── nat/                     # Lab 3 — NAT Gateway (Porteiro), Elastic IP (Crachá)
    └── budget/                  # Alarme de orçamento (AWS Budgets), independente dos labs
```

> ⚠️ `terraform.tfvars` contém o seu IP público e o e-mail de alerta — não são segredos críticos, mas são específicos do seu ambiente. Se este diretório virar um repositório Git, adicione `terraform.tfvars` ao `.gitignore` antes do primeiro commit.

---

## Resumo da Nomenclatura (Condomínio AWS)

| Recurso AWS | Analogia | Nome (tag) | Resource Terraform |
|---|---|---|---|
| VPC | Condomínio | `Lab-Condominio` | `aws_vpc.condominio` |
| Subnet Pública | Portaria | `Lab-Portaria` | `aws_subnet.portaria` |
| Subnet Privada | Bloco Residencial | `Lab-Bloco-Residencial` | `aws_subnet.bloco_residencial` |
| Internet Gateway | Portão da Rua | `Lab-Portao-Rua` | `aws_internet_gateway.portao_rua` |
| Route Table (pública) | Guia de Trânsito da Portaria | `Lab-RT-Portaria` | `aws_route_table.rt_portaria` |
| Route Table (privada) | Guia de Trânsito do Bloco | `Lab-RT-Bloco` | `aws_route_table.rt_bloco` |
| Security Group (público) | Fechadura da Portaria | `Lab-Fechadura-Portaria` | `aws_security_group.fechadura_portaria` |
| Security Group (privado) | Fechadura do Bloco | `Lab-Fechadura-Bloco` | `aws_security_group.fechadura_bloco` |
| Network ACL (pública) | Muro da Portaria | `Lab-Muro-Portaria` | `aws_network_acl.muro_portaria` |
| Network ACL (privada) | Muro do Bloco | `Lab-Muro-Bloco` | `aws_network_acl.muro_bloco` |
| EC2 (pública) | Apto da Portaria | `Lab-Apto-Portaria` | `aws_instance.apto_portaria` |
| EC2 (privada) | Apto do Morador | `Lab-Apto-Morador` | `aws_instance.apto_morador` |
| NAT Gateway | Porteiro | `Lab-Porteiro` | `aws_nat_gateway.porteiro` |
| Elastic IP (do NAT) | Crachá do Porteiro | `Lab-Cracha-Porteiro` | `aws_eip.cracha_porteiro` |
| IAM Role + Instance Profile | Zelador (acesso via Session Manager, sem chave física) | `Lab-Zelador-SSM-Role` | `aws_iam_role.zelador` |
| Internet | Cidade / Rua Externa | — | — |

---

## Arquitetura Final

```mermaid
graph TB
    Internet["Cidade / Internet"]

    subgraph VPC["Lab-Condominio — VPC (10.0.0.0/16)"]
        IGW["Portão da Rua<br/>Internet Gateway · Lab-Portao-Rua"]

        NACLPub["Muro da Portaria<br/>Network ACL · Lab-Muro-Portaria"]
        NACLPriv["Muro do Bloco<br/>Network ACL · Lab-Muro-Bloco"]

        subgraph SubPub["Portaria — Subnet Pública (10.0.1.0/24)"]
            RTPub["Guia de Trânsito da Portaria<br/>Route Table · Lab-RT-Portaria<br/>0.0.0.0/0 → Portão da Rua"]
            NAT["Porteiro<br/>NAT Gateway · Lab-Porteiro<br/>Crachá: Lab-Cracha-Porteiro (Elastic IP)"]
            subgraph EC2A["Apto da Portaria<br/>EC2 · Lab-Apto-Portaria"]
                SGWeb["Fechadura da Portaria<br/>Security Group · Lab-Fechadura-Portaria"]
            end
        end

        subgraph SubPriv["Bloco Residencial — Subnet Privada (10.0.2.0/24)"]
            RTPriv["Guia de Trânsito do Bloco<br/>Route Table · Lab-RT-Bloco<br/>0.0.0.0/0 → Porteiro"]
            subgraph EC2B["Apto do Morador<br/>EC2 · Lab-Apto-Morador"]
                SGApp["Fechadura do Bloco<br/>Security Group · Lab-Fechadura-Bloco"]
            end
        end

        NACLPub -.->|protege| SubPub
        NACLPriv -.->|protege| SubPriv
    end

    Internet <--> IGW
    IGW <--> RTPub
    RTPub --> EC2A
    EC2A -->|"SSH (22) via Fechaduras"| EC2B
    EC2B --> RTPriv --> NAT --> RTPub
```

> 💡 Os Muros (NACLs) protegem a **subnet inteira**, não um recurso específico dentro dela — por isso aparecem com uma seta pontilhada "protege" apontando para a Portaria/Bloco como um todo, em vez de estarem no meio do fluxo de tráfego (que é papel das Fechaduras/SGs e das Guias de Trânsito/Route Tables).

> 💡 O diagrama mostra a rota `SSH (22) via Fechaduras` porque a regra continua liberada nas Fechaduras/Muros, para fins didáticos do Lab 2. Na prática, o acesso aos dois Aptos é feito via **AWS Systems Manager Session Manager** (Zelador), sem SSH e sem chave — veja [Como usar](#como-usar).

---

## Pré-requisitos

- Terraform >= 1.5 instalado
- AWS CLI v2 configurado com credenciais válidas (`aws configure`) ou variáveis de ambiente (`AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY`)
- **Session Manager plugin do AWS CLI** instalado (necessário para `aws ssm start-session`; sem ele o comando falha com erro de plugin não encontrado — instale a partir da documentação oficial da AWS para o seu SO)
- Seu IP público, para liberar SSH nas Fechaduras/Muros — já preenchido em `terraform.tfvars` (regra mantida para fins didáticos do Lab 2; não é usada na prática, já que o acesso é via Session Manager)

> 💡 Não é necessário key pair EC2 — o acesso aos Aptos é feito via Session Manager (Zelador/IAM), sem SSH e sem chave.

---

## Alarme de Orçamento (AWS Budgets)

Proteção extra contra esquecer o Porteiro (NAT Gateway) ligado por dias sem perceber — o item que mais pesa no custo por hora deste lab.

- Orçamento mensal de **US$ 5** (ajustável em `budget_limit_usd`), cobrindo a **conta inteira**, não só os recursos deste lab (mais simples e confiável do que filtrar por tag, que exigiria ativar a tag como *Cost Allocation Tag* no Billing e esperar até 24h para propagar).
- 3 notificações por e-mail, cada uma mais urgente que a anterior:
  1. **50% do gasto real** — aviso cedo (~US$ 2,50 ≈ pouco mais de 2 dias de Porteiro ligado).
  2. **100% do gasto real** — orçamento estourado de fato.
  3. **100% do gasto previsto (forecast)** — a tendência do mês já projeta estouro, mesmo antes de acontecer.

> ⚠️ **Depois do primeiro `terraform apply`, a AWS envia um e-mail de confirmação** para o endereço em `budget_alert_email`. É preciso clicar no link de confirmação — enquanto isso não acontece, os alertas não chegam.

---

## Código (módulos)

O código completo está nos arquivos `.tf` do repositório, não mais embutido neste documento (para não ficar desatualizado). Resumo do que cada módulo contém:

- **`providers.tf`** — bloco `terraform{}` (provider AWS `~> 5.0`) e `provider "aws"` (região `us-east-1`).
- **`variables.tf`** (raiz) — `my_ip`, `budget_alert_email` e `budget_limit_usd`, os inputs que você precisa fornecer.
- **`locals.tf`** — `common_tags` (Project/Environment/ManagedBy), passado a todos os módulos via `var.tags` e mesclado com o `Name` específico de cada recurso (`merge(var.tags, { Name = "..." })`).
- **`terraform.tfvars`** — valores reais desses inputs para este ambiente. Carregado automaticamente pelo Terraform, sem precisar de `-var` na linha de comando.
- **`main.tf`** (raiz) — chama os 4 módulos abaixo, passando os outputs de um como input do outro. O módulo `nat` tem `depends_on = [module.network]` explícito, porque o NAT Gateway precisa que o Portão da Rua (IGW) e a rota pública já existam antes de ser criado — dependência que o Terraform não infere automaticamente entre módulos aqui.
- **`outputs.tf`** (raiz) — repassa os outputs relevantes dos módulos (IPs, IDs de VPC/subnets).
- **`modules/network`** — Condomínio (VPC), Portaria e Bloco Residencial (Subnets), Portão da Rua (IGW), Guias de Trânsito (Route Tables) e suas associações. Expõe IDs e CIDRs das subnets como outputs.
- **`modules/security`** — Fechaduras (Security Groups) e Muros (Network ACLs) da Portaria e do Bloco.
- **`modules/compute`** — `data "aws_ami"` (Amazon Linux 2023), o Zelador (`aws_iam_role` + `aws_iam_instance_profile`, com a policy `AmazonSSMManagedInstanceCore`) e as instâncias EC2 (Apto da Portaria, Apto do Morador) — ambas com o Zelador anexado, sem `key_name`.
- **`modules/nat`** — Crachá (Elastic IP), Porteiro (NAT Gateway) e a rota `0.0.0.0/0` do Bloco em direção ao Porteiro.
- **`modules/budget`** — `aws_budgets_budget`: alarme de orçamento mensal (padrão US$ 5) com alerta por e-mail em 3 níveis. Independente dos outros módulos — não depende da VPC nem é afetado por `-target` nos labs.

---

## Como usar

```bash
# 1. Inicializar o diretório do Terraform (baixa provider e módulos)
terraform init

# 1.1. (Opcional) Formatar o código
terraform fmt -recursive

# 2. Ver o plano de execução (revisar os ~20 recursos que serão criados)
#    terraform.tfvars é carregado automaticamente, não precisa de -var
terraform plan

# 3. Aplicar (cria Condomínio, Portaria, Bloco, Portão, Guias, Fechaduras,
#    Muros, os 2 Aptos, o Zelador (IAM/SSM) e o Porteiro — nessa ordem,
#    respeitando dependências)
terraform apply

# 4. Testar — via Session Manager, sem SSH e sem chave.
#    O Zelador dá acesso direto às duas instâncias, mesmo à privada
#    (o SSM Agent sai pela internet via IGW/NAT, não precisa de bastion).
aws ssm start-session --target "$(terraform output -raw apto_portaria_id)"
#   dentro do Apto da Portaria:
curl -I https://aws.amazon.com
exit

aws ssm start-session --target "$(terraform output -raw apto_morador_id)"
#   dentro do Apto do Morador:
curl -I https://aws.amazon.com
exit

# 5. Ao terminar, destruir TUDO (evita o custo por hora do Porteiro)
terraform destroy
```

> 💡 Se seu IP público mudar, rode `curl ifconfig.me` e atualize `my_ip` em `terraform.tfvars` (afeta só a regra de SSH nas Fechaduras/Muros, mantida para fins didáticos — não afeta o acesso via Session Manager).

> ⚠️ O `terraform apply` cria automaticamente na ordem correta (o grafo de dependências do Terraform cuida disso), mas o **Porteiro (NAT Gateway) é o recurso mais demorado** (1-5 min) — é normal o `apply` levar alguns minutos para concluir.

---

## Aplicar/Destruir por Etapas (opcional)

Se quiser reproduzir a progressão dos labs sem aplicar tudo de uma vez, use `-target` no nível de módulo (cada módulo já corresponde a um lab):

```bash
# Só o Lab 1 (rede básica)
terraform apply -target=module.network

# Adicionar o Lab 2 (segurança + o Apto do Morador, que depende da fechadura do bloco)
terraform apply -target=module.security -target=module.compute

# Adicionar o Lab 3 (Porteiro) — o mais caro, aplique por último e destrua primeiro
terraform apply -target=module.nat

# Destruir só o Porteiro (o item que cobra por hora), mantendo o resto no ar
terraform destroy -target=module.nat

# O alarme de orçamento (module.budget) é independente dos labs — pode ser
# aplicado sozinho e mantido no ar mesmo depois de destruir o resto do lab
terraform apply -target=module.budget
```

---

## Estimativa de Custo Total (ambiente completo, 24/7, fora do Free Tier)

| Recurso | Custo mensal aproximado |
|---|---|
| Condomínio, Portaria, Bloco, Portão, Guias de Trânsito, Fechaduras, Muros | US$ 0,00 (gratuitos) |
| Apto da Portaria (`t2.micro`) | ~US$ 8,47 |
| Apto do Morador (`t2.micro`) | ~US$ 8,47 |
| EBS (2x volumes gp3, 8GB) | ~US$ 1,28 |
| Porteiro (NAT Gateway, taxa fixa) | ~US$ 32,40 |
| Porteiro (processamento de dados, uso leve de estudo) | ~US$ 1-3 |
| **Total aproximado rodando 24/7** | **~US$ 52-54/mês** |

> 💰 Dentro do Free Tier, os dois Aptos (EC2) e o EBS ficam cobertos (750h/mês combinadas, 30GB). **O Porteiro nunca é coberto pelo Free Tier** — ele é o único item que vai aparecer na fatura mesmo com tudo dentro dos limites gratuitos. Rodando o lab só pelo tempo dos testes (1-2 horas) e destruindo em seguida, o custo real fica na casa de **centavos de dólar**.

---

## Cleanup — Ordem de Destruição

O `terraform destroy` cuida da ordem automaticamente (grafo reverso de dependências), mas para referência, a ordem lógica é:

1. Porteiro (NAT Gateway) e Crachá (Elastic IP) — libera a dependência mais cara primeiro
2. Aptos (instâncias EC2)
3. Zelador (IAM Role + Instance Profile)
4. Muros (Network ACLs) e Fechaduras (Security Groups)
5. Guias de Trânsito (Route Tables) e suas associações
6. Portão da Rua (Internet Gateway) — precisa ser desanexado antes
7. Portaria e Bloco Residencial (Subnets)
8. Condomínio (VPC)

```bash
terraform destroy
```

---

## Referência: de onde veio cada bloco

| Bloco de código | Lab de origem | Módulo |
|---|---|---|
| `aws_vpc`, `aws_subnet` (x2), `aws_internet_gateway`, `aws_route_table` (x2) + associações | Lab 1 | `modules/network` |
| `aws_security_group` (x2), `aws_network_acl` (x2) | Lab 2 | `modules/security` |
| `data.aws_ami`, `aws_instance` (x2), `aws_iam_role.zelador`, `aws_iam_instance_profile.zelador` | Lab 2 | `modules/compute` |
| `aws_eip`, `aws_nat_gateway`, `aws_route.bloco_to_porteiro`, regras extras no `muro_bloco` | Lab 3 | `modules/nat` |

Este arquivo é a versão "pronta para rodar" — os labs individuais continuam valendo como roteiro de aprendizado passo a passo (console + Terraform incremental), enquanto este é o atalho para quem já entendeu os conceitos e só quer subir o ambiente completo de uma vez.
