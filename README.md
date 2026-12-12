# Laboratórios AWS | Guilherme Belizario

**[Ver a galeria com 9 evidências reais dos laboratórios](evidencias/README.md)**

Portfólio de laboratórios acadêmicos e de estudo em cloud, redes e infraestrutura. Reúne o que configurei, como validei e o que aprendi diagnosticando falhas. Os ambientes são de laboratório, não de produção.

## Projeto em destaque: aplicação resiliente em duas zonas

Implementei uma VPC com **quatro sub-redes em duas zonas de disponibilidade**, um **Application Load Balancer público** e um **Auto Scaling Group com EC2 privadas**. Na primeira validação, a aplicação retornou HTTP 502. Depois de corrigir o script de inicialização e colocar novas instâncias em serviço, validei o acesso pelo balanceador e registrei **4 de 4 instâncias saudáveis** no Target Group.

[Ver arquitetura, decisões e diagnóstico completo →](09-arquitetura-alb-asg.md)

![Arquitetura do laboratório: Application Load Balancer distribuindo tráfego para quatro EC2 privadas em duas zonas](arquitetura-alb-asg.svg)

## Laboratórios

| # | Laboratório | Na prática |
|---|---|---|
| 01 | [Console AWS](01-console-aws.md) | Navegação, regiões e recursos regionais |
| 02 | [EC2 Linux e SSH](02-ec2-ssh.md) | Instância, chave SSH e teste de sessão |
| 03 | [VPC e sub-redes](03-vpc-sub-redes.md) | CIDR, duas zonas, segmentação e rotas |
| 04 | [Conectividade EC2 pública e privada](04-conectividade-ec2.md) | Associação às sub-redes, IP privado e testes ICMP |
| 05 | [ICMP e TTL com Wireshark](05-icmp-ttl-wireshark.md) | Filtro de pacotes, IPv4 e interpretação do TTL |
| 06 | [EC2 Linux e Windows: SSH e RDP](06-ec2-ssh-rdp.md) | Provisionamento e acesso remoto em dois sistemas |
| 07 | [Site estático no Amazon S3](07-s3-site-estatico.md) | Objetos HTML, versionamento e hospedagem |
| 08 | [Application Load Balancer com duas EC2](08-alb-ec2.md) | Listener HTTP, Target Group e duas zonas |
| 09 | [VPC, ALB e Auto Scaling](09-arquitetura-alb-asg.md) | EC2 privadas, NAT por zona, bootstrap e diagnóstico |
| 10 | [Servidor web em uma EC2](10-ec2-site-estatico.md) | Exercício de hospedagem em instância, documentado como prática de estudo |
| 11 | [Amazon RDS Multi-AZ](11-rds-multi-az.md) | Exercício de disponibilidade, documentado como prática de estudo |

## Como ler as evidências

- Os laboratórios 01–09 têm material acadêmico correspondente. O [índice de evidências](EVIDENCIAS.md) diferencia o que aparece nas capturas do que não foi confirmado no material disponível.
- Os laboratórios 10 e 11 registram práticas relatadas no histórico de estudos, sem afirmar que há capturas, métricas ou resultados finais.
- Os PDFs originais e as capturas de conta não integram este portfólio. Os diagramas foram redesenhados para explicar a arquitetura sem expor identificadores, hosts ou credenciais.
- Os [exemplos](EXEMPLOS.md) são reproduções didáticas criadas para este portfólio, não o código original usado nas atividades. Não há infraestrutura ativa vinculada a este repositório.
