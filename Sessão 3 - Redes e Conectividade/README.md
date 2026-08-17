# Sessão 3 — Redes e Conectividade

Aulas e labs sobre redes na AWS: VPC, subnets, gateways, segurança de rede, conectividade entre VPCs e com ambientes on-premises. Fecha com um laboratório de arquitetura (analogia de um condomínio) implementado manualmente e depois em Terraform.

## Índice de estudo

| # | Arquivo | Tipo | Conteúdo |
|---|---|---|---|
| 01 | `01. Fundamentos de VPC, Subnets, IGWs, Route Tables.md` | Aula | VPC, subnets públicas/privadas, AZs, Internet Gateway, NAT, Route Tables, CIDR, Elastic IP, Flow Logs |
| 02 | `02. Segurança - NACLs, SGs, Bastion, Flow Logs.md` | Aula | Security Groups vs. Network ACLs (stateful x stateless), Bastion Host, Flow Logs |
| 03 | `03. VPC Peering + Endpoints.md` | Aula | VPC Peering (1:1, não transitivo), Gateway Endpoints, Interface Endpoints (PrivateLink), Transit Gateway |
| 04 | `04. VPN e Direct Connect.md` | Aula | VPN Site-to-Site vs. AWS Direct Connect, conectividade com datacenter on-premises |
| 05 | `05. IAM para o Lab do Condomínio.md` | Aula | Usuário IAM dedicado com permissões mínimas para executar os labs com segurança |
| 06 | `06. Lab 1 - VPC, Subnets, IGWs, Route Tables.md` | Lab | Criação manual da VPC, subnets, IGW e route tables do condomínio |
| 07 | `07. Lab 2 - Segurança - NACL e Security Groups.md` | Lab | Configuração de NACLs e Security Groups para proteger a rede |
| 08 | `08. Lab 3 - NAT Gateway.md` | Lab | Provisionamento do NAT Gateway para acesso de saída das subnets privadas |
| 09 | `09. Lab Completo via Terraform.md` | Lab | Consolidação dos Labs 1–3 em código Terraform modular |

> Ordem recomendada: 01 → 09, teoria antes da prática correspondente.

## Estrutura da pasta

```
.
├── 01–05. Aulas teóricas (.md)
├── 06–09. Labs práticos (.md)
├── pdfs/                     # slides originais (PDF) das aulas
└── LAB - 01. aws-arch-condominio/   # implementação Terraform do lab completo
```

### `LAB - 01. aws-arch-condominio/`

Projeto Terraform que reúne os Labs 1, 2 e 3 em módulos, usando a mesma analogia de condomínio das aulas:

| Módulo | Corresponde a | Recursos |
|---|---|---|
| `network/` | Lab 1 | VPC, Subnets, Internet Gateway, Route Tables |
| `security/` | Lab 2 | Security Groups ("fechaduras"), Network ACLs ("muros") |
| `compute/` | Lab 2 | Instâncias EC2 ("apartamentos") |
| `nat/` | Lab 3 | NAT Gateway ("porteiro"), Elastic IP ("crachá") |
| `budget/` | — | Alarme de orçamento via AWS Budgets, independente dos labs |

Ponto de entrada: `main.tf` (raiz), com variáveis em `terraform.tfvars` e detalhes de uso em `docs.md`.

> ⚠️ `terraform.tfstate` e `terraform.tfstate.backup` estão versionados nesta pasta — contêm o estado real do ambiente provisionado. Trate como sensível e rode `terraform destroy` ao final dos estudos para evitar custo residual.
