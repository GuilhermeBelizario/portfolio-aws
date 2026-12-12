# 09 · VPC, Application Load Balancer e Auto Scaling

**Contexto:** prova prática acadêmica de infraestrutura AWS. **Entrega:** ambiente configurado e testado no AWS Academy Learner Lab.

![Diagrama da arquitetura](arquitetura-alb-asg.svg)

## O que implementei

| Camada | Configuração do laboratório |
|---|---|
| Rede | Uma VPC, duas zonas, duas sub-redes públicas e duas privadas. |
| Entrada | Application Load Balancer internet-facing nas sub-redes públicas, com listener HTTP e Target Group. |
| Aplicação | Auto Scaling Group e Launch Template para lançar EC2 nas sub-redes privadas, sem IPv4 público. |
| Saída | Internet Gateway para a rota pública e um NAT Gateway por zona para a rota de saída das sub-redes privadas. |
| Validação | Quatro destinos saudáveis e aplicação acessível pelo DNS do balanceador no registro final. |

A separação entre o tráfego de entrada e o tráfego de saída é importante: o cliente chega às EC2 pelo ALB, enquanto as instâncias iniciam conexões para atualizar pacotes pela rota que aponta para o NAT.

## Diagnóstico do HTTP 502

1. A primeira rodada mostrou erro 502 no balanceador e destinos sem passar no health check. O estado de execução das EC2, isoladamente, não comprovava que o servidor web estava pronto.
2. A rede e os grupos de segurança foram examinados antes de repetir mudanças. O diagnóstico do bootstrap revelou uma quebra de linha antes do `#!/bin/bash` no User Data.
3. Corrigi o início do script, criei uma nova versão do Launch Template e configurei o ASG para usá-la. Alterar o template não atualizou automaticamente as instâncias existentes.
4. Validei uma nova instância saudável e o acesso ao aplicativo via ALB. Depois, o registro final mostrou **4/4 destinos saudáveis** em duas zonas.

**Aprendizado:** verificar a integridade do destino e os logs de inicialização antes de atribuir uma falha HTTP ao roteamento. Um teste HTTP funciona melhor se houver um endpoint simples de saúde. Não exponha `phpinfo()` em uma aplicação real.

## Reproduzir sem repetir os dados do laboratório

- Reveja o escopo e as permissões de uma conta de teste antes de criar recursos. ALB, NAT, EC2 e endereços públicos podem gerar custos.
- Use faixas IP de teste, um Launch Template com a versão esperada e um Target Group cuja porta e caminho estejam alinhados ao servidor web.
- Permita entrada nas EC2 somente a partir do grupo de segurança do ALB na porta da aplicação em uma reprodução. Não trate a configuração desta prova como padrão de produção.
- Para fazer o bootstrap de uma página simples, há um [exemplo didático para Amazon Linux 2023](user-data-al2023.sh). Ele não é o script enviado na prova e não foi implantado na AWS durante a preparação deste repositório.
- Valide as rotas, os destinos, o DNS e a resposta HTTP. Só limpe recursos depois de confirmar que pertencem ao laboratório e que não serão mais necessários.

**Referências:** [repositório-base do professor](https://github.com/kledsonhugo/aws-auto-scaling-group) · [User Data no Amazon EC2](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/user-data.html)

[Voltar ao portfólio](README.md) · [Índice de evidências](EVIDENCIAS.md)
