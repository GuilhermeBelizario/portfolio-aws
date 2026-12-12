# 08 · Balanceamento com duas EC2

**Objetivo:** usar um Application Load Balancer para encaminhar requisições HTTP a dois servidores em zonas distintas.

```mermaid
flowchart LR
    Cliente --> ALB["Application Load Balancer"]
    ALB --> TG["Target Group HTTP"]
    TG --> A["EC2 na zona A"]
    TG --> B["EC2 na zona B"]
```

- Provisionei VPC, duas sub-redes em zonas diferentes e duas EC2.
- Configurei listener HTTP, Target Group e verificações de integridade.
- A documentação da ADO reúne capturas de ambas as instâncias, configuração e teste via balanceador. Não use uma única requisição como prova de que todos os destinos receberam tráfego: confira o estado de cada destino e, quando disponível, use identificação da instância nas respostas.

Este exercício não usou a mesma segmentação do projeto final. Para a arquitetura com EC2 privadas, consulte o [laboratório 09](09-arquitetura-alb-asg.md).

[Voltar ao portfólio](README.md) · [Roteiro da atividade](https://github.com/kledsonhugo/aws-load-balancer)
