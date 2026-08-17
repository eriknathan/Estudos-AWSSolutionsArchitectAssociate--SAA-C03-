# Sessão 4 — Armazenamento na AWS

Aulas e labs sobre os serviços de armazenamento da AWS: Amazon S3 em profundidade (fundamentos, segurança, automação, acesso avançado), Amazon EFS e os demais serviços de armazenamento (EBS, FSx, Snowball, Storage Gateway, Transfer Family).

## Índice de estudo

| # | Arquivo | Tipo | Conteúdo |
|---|---|---|---|
| 01 | `01. Amazon S3 - Fundamentos, Classes de Armazenamento e Versionamento.md` | Aula | Buckets, objetos, classes de armazenamento (Standard, IA, Glacier...), durabilidade/disponibilidade, versionamento |
| 02 | `02. Amazon S3 - Segurança, Logs, Encryption e Replicação.md` | Aula | IAM/Bucket Policies, ACLs, Block Public Access, Server Access Logging, CloudTrail, SSE-S3/KMS/C, CRR/SRR |
| 03 | `03. Amazon S3 - Lifecycle, Notificações e Pre-signed URLs.md` | Aula | Políticas de lifecycle, S3 Event Notifications (SNS/SQS/Lambda), Pre-signed URLs |
| 04 | `04. Amazon S3 - Acesso Avançado (Requester Pays, Cross-Account, Logging).md` | Aula | Requester Pays, acesso cross-account com IAM Role, Server Access Logging x CloudTrail |
| 05 | `05. Amazon EFS (Elastic File System).md` | Aula | Sistema de arquivos gerenciado (NFS), Mount Targets, classes de armazenamento, EFS vs. EBS |
| 06 | `06. Serviços de Armazenamento - EBS, FSx, Snowball, Storage Gateway e Transfer Family.md` | Aula | EBS (tipos de volume), FSx (Windows/Lustre/ONTAP/OpenZFS), Snowball, Storage Gateway, Transfer Family |
| 07 | `07. Lab 1 - Fundamentos do Amazon S3.md` | Lab | Criar bucket, upload de objetos, testar classes de armazenamento e versionamento |
| 08 | `08. Lab 2 - Segurança, Logs, Criptografia e Replicação no S3.md` | Lab | Usuário IAM least-privilege, SSE-KMS, Server Access Logging, replicação Cross-Region (CRR) |
| 09 | `09. Lab 3 - Lifecycle, Notificações e Pre-signed URLs no S3.md` | Lab | Regras de lifecycle, notificações via SNS, geração de Pre-signed URLs via CloudShell |
| 10 | `10. Lab 4 - Site Estático com S3 + CloudFront (Modelo Público).md` | Lab | Hospedagem de site estático em bucket público + distribuição CloudFront |
| 11 | `11. Lab 5 - Site Estático Seguro com S3 Privado + CloudFront (OAC).md` | Lab | Migração para bucket privado (BPA) + CloudFront com Origin Access Control |

> Ordem recomendada: 01 → 11, teoria antes da prática correspondente. Os Labs 2→3 e 4→5 têm dependência direta entre si (reaproveitam o mesmo bucket) — veja a seção **🧹 Limpeza dos Recursos** de cada lab antes de excluir algo.

## Estrutura da pasta

```
.
├── 01–06. Aulas teóricas (.md)
├── 07–11. Labs práticos (.md)
└── pdf/        # slides originais (PDF) das aulas, mesmo índice numérico dos .md
```

## Observações

- Todos os labs práticos (07–11) terminam com uma seção **🧹 Limpeza dos Recursos**, com o passo a passo para remover tudo que foi criado e evitar custo residual (especialmente KMS, CloudFront e replicação, que não são cobertos pelo Free Tier).
- Os diagramas de arquitetura das aulas (01–06) estão em **Mermaid**, embutidos nos próprios arquivos `.md`.
