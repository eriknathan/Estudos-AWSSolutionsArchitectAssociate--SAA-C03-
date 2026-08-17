# Curso Udemy — AWS Solutions Architect Associate (SAA-C03)

Anotações, resumos e laboratórios do curso de preparação para a certificação **AWS Certified Solutions Architect – Associate (SAA-C03)**, organizados por sessão do curso.

## Estrutura do repositório

```
.
├── Guia de Estudos — AWS Solutions Architect Associate (SAA-C03).md
├── Sessão 3 - Redes e Conectividade/
├── Sessão 4 - Armazenamento na AWS/
└── Simulados/
```

| Pasta/Arquivo | Conteúdo |
|---|---|
| `Guia de Estudos — AWS SAA-C03.md` | Guia de revisão consolidado, cobrindo todos os domínios do exame, cheat sheets e flashcards de autoteste |
| `Sessão 3 - Redes e Conectividade/` | Aulas e labs sobre VPC, subnets, segurança de rede, peering/endpoints, VPN/Direct Connect e IAM |
| `Sessão 4 - Armazenamento na AWS/` | Aulas e labs sobre Amazon S3, EFS, EBS, FSx e serviços de transferência/migração de dados |
| `Simulados/` | Simulados completos de prática (perguntas, respostas comentadas e resumo de serviços) |

---

## Guia de Estudos

O arquivo `Guia de Estudos — AWS Solutions Architect Associate (SAA-C03).md`, na raiz, é o material de revisão principal. Está dividido em 15 seções:

1. Computação
2. Armazenamento
3. Banco de Dados
4. Rede e Entrega de Conteúdo
5. Segurança, Identidade e Criptografia
6. Integração, Mensageria e Streaming
7. Migração de Dados e Big Data / Analytics
8. Machine Learning
9. Governança, Monitoramento e Custos
10. Estratégias de Disaster Recovery
11. Tabela de decisão rápida (cheat sheet)
12. Padrões recorrentes consolidados (top pitfalls dos simulados)
13. Mapa de Domínios do Exame
14. Cheat Sheet Numérico (limites e números que caem na prova)
15. Autoteste — Flashcards de Revisão Rápida

> Use as seções 11 e 14 como cheat sheet de véspera de prova, a seção 12 para revisar pegadinhas recorrentes, e a seção 15 para recall ativo (flashcards em callout do Obsidian, que escondem a resposta até o clique).

---

## Pastas de Sessão

Cada pasta de sessão segue a mesma convenção de organização:

- Arquivos numerados `0X. Título.md` — o índice mistura **aulas teóricas** (baseadas nos slides originais) e **labs práticos**, na ordem em que devem ser estudados
- Uma subpasta `pdf/` (ou `pdfs/`) com os slides originais em PDF de cada aula, no mesmo índice numérico dos `.md` correspondentes
- Diagramas de arquitetura em **Mermaid**, embutidos diretamente nos arquivos `.md`

### Sessão 3 — Redes e Conectividade

Fundamentos de VPC, subnets, Internet/NAT Gateway, Route Tables, NACLs vs. Security Groups, VPC Peering, VPC Endpoints, VPN Site-to-Site, Direct Connect e IAM aplicado a um cenário de laboratório (arquitetura de condomínio). Inclui `LAB - 01. aws-arch-condominio/`, com a implementação completa em **Terraform** do laboratório final.

### Sessão 4 — Armazenamento na AWS

Amazon S3 (fundamentos, classes de armazenamento, versionamento, segurança, logs, criptografia, replicação, lifecycle, notificações, pre-signed URLs, acesso avançado), Amazon EFS e demais serviços de armazenamento (EBS, FSx, Snowball, Storage Gateway, Transfer Family). Os 5 labs práticos cobrem desde a criação de um bucket básico até a publicação de um site estático seguro com S3 privado + CloudFront (OAC) — cada lab termina com uma seção **🧹 Limpeza dos Recursos** para evitar custos residuais.

---

## Simulados

A pasta `Simulados/` contém 6 simulados completos de prática, cada um com 3 arquivos:

- `Simulado 0X - ... - Perguntas.md` — questões no formato do exame
- `Simulado 0X - ... - Respostas e Explicações.md` — gabarito comentado
- `Simulado 0X - Resumo de Serviços AWS.md` — resumo dos serviços cobrados naquele simulado

O PDF `solutions-architect-associate-03.pdf` serve como material de referência complementar.

---

## Convenções

- Arquivos `.md` usam cabeçalhos `##`, listas e tabelas para resumir o conteúdo original das aulas
- Diagramas de arquitetura são feitos em **Mermaid** (renderizam nativamente em Obsidian, GitHub e VS Code)
- Numeração `0X.` indica a ordem de estudo recomendada dentro de cada sessão (teoria antes da prática)
