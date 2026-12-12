# 11 · Amazon RDS Multi-AZ

**Registro:** prática de estudo relatada, sem evidência separada de implantação ou failover entre os arquivos revisados.

## Projeto de referência para reproduzir

- Colocar a aplicação e o banco em sub-redes privadas apropriadas. O grupo de segurança do banco deve aceitar apenas a origem autorizada na porta do motor.
- Preparar o DB subnet group com sub-redes de duas zonas de disponibilidade e avaliar uma instância RDS Multi-AZ para manter uma réplica de espera.
- Testar a conexão pelo endpoint do banco a partir de um cliente autorizado, sem armazenar senha no código. Se houver um teste de failover autorizado, registrar o resultado em vez de presumir recuperação imediata.

Em uma implantação Multi-AZ de instância de banco, a réplica em espera é para alta disponibilidade, não para escalar leituras. Este documento não afirma que houve teste de failover ou medição de RTO/RPO.

[Documentação oficial do Amazon RDS](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.MultiAZSingleStandby.html) · [Voltar ao portfólio](README.md)
