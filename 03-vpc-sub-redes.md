# 03 · VPC e segmentação de rede

**Objetivo:** montar uma rede com quatro sub-redes, distribuídas em duas zonas de disponibilidade.

```mermaid
flowchart TD
    VPC["VPC do laboratório"] --> PUB["2 sub-redes públicas"]
    VPC --> PRI["2 sub-redes privadas"]
    PUB --> RTPUB["Tabela pública"]
    RTPUB --> IGW["Internet Gateway"]
    PRI --> RTPRI["Tabela privada"]
    RTPRI --> LOCAL["Rota local nesta atividade"]
```

- Separei intervalos CIDR, associei as sub-redes às zonas e conferi as associações de rotas.
- A tabela pública tem rota padrão para o Internet Gateway. Neste teste, a tabela privada utiliza apenas a rota local, sem confundir o exercício com a prova posterior, que incluiu NAT.
- Validação: conferir VPC e CIDRs, zonas, rota padrão e associações explícitas. O nome da sub-rede não determina se ela é pública.

[Voltar ao portfólio](README.md)
