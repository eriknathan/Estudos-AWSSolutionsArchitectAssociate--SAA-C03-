# Sessão 5 — Bancos de Dados na AWS

Aulas sobre os serviços de banco de dados da AWS: bancos relacionais gerenciados (RDS, Aurora, Proxy, Read Replicas), NoSQL (DynamoDB, DocumentDB), cache em memória (ElastiCache) e bancos especializados (Neptune, QLDB, Timestream).

## Índice de estudo

| # | Arquivo | Tipo | Conteúdo |
|---|---|---|---|
| 01 | `01. Amazon RDS, Aurora, Proxy e Read Replicas.md` | Aula | RDS (engines suportadas, automação de backup/patching), Aurora (compatibilidade, replicação em 6 cópias, Serverless), Aurora vs. RDS tradicional, RDS Proxy, Read Replicas, Multi-AZ vs. escalabilidade de leitura |
| 02 | `02. Amazon DynamoDB.md` | Aula | Componentes (tabela, chave primária, itens/atributos), capacidade On-Demand vs. Provisioned, índices GSI/LSI, Streams (Lambda/Kinesis/Step Functions), TTL, DAX, encryption at rest, DynamoDB vs. DocumentDB |
| 03 | `03. Amazon ElastiCache.md` | Aula | Cache gerenciado em memória, Redis vs. Memcached, casos de uso (sessão, cache de leitura, rate limiting), alta disponibilidade e escalabilidade, segurança (VPC, SGs, Redis AUTH) |
| 04 | `04. Amazon DocumentDB.md` | Aula | Banco de documentos compatível com MongoDB, arquitetura (storage separado do compute, replicação em 6 cópias/3 AZs), alta disponibilidade, DocumentDB vs. RDS MySQL |
| 05 | `05. Neptune, QLDB e Timestream.md` | Aula | Neptune (banco de grafos, Gremlin/SPARQL), QLDB (ledger imutável, conteúdo plus), Timestream (séries temporais, conteúdo plus) |

## Estrutura da pasta

```
.
├── 01–05. Aulas teóricas (.md)
└── pdf/        # slides originais (PDF) das aulas, mesmo índice numérico dos .md
```

## Observações

- Os diagramas de arquitetura das aulas estão em **Mermaid**, embutidos nos próprios arquivos `.md`.
- Ponto-chave para a prova (RDS/Aurora): **Multi-AZ** = alta disponibilidade (failover), **Read Replicas** = escalabilidade de leitura, e o **Aurora** combina as duas coisas nativamente.
- Ponto-chave para a prova (DynamoDB): NoSQL gerenciado com latência de milissegundos; GSI é independente da chave primária, LSI compartilha a partição; DynamoDB ≠ DocumentDB (nativo AWS x compatível com MongoDB).
- Ponto-chave para a prova (ElastiCache): Redis suporta persistência, replicação e failover; Memcached é mais simples e não tem HA nativa.
- Ponto-chave para a prova (DocumentDB): compatível com API do MongoDB, mas sem ACID completo entre documentos; use RDS quando precisar de integridade transacional forte.
- QLDB e Timestream são marcados como "conteúdo plus" pelo instrutor — não caem na prova SAA-C03, mas ajudam a diferenciar os bancos especializados da AWS.
