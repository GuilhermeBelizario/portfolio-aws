# 04 · Conectividade EC2 pública e privada

**Objetivo:** usar a rede do laboratório anterior para comparar conectividade de instâncias em segmentos diferentes.

- Associei uma EC2 à sub-rede pública e outra à privada. Conferi IPv4 público e privado no console.
- A sessão na instância pública permite avaliar a conectividade com a outra usando o IPv4 privado. O registro acadêmico reúne testes de ping nos segmentos.
- Restrinja a origem de SSH e ICMP no seu laboratório. Para SSH intermediário, prefira encaminhamento com ProxyJump; não copie a chave privada para o bastion.

**Como interpretar:** ping mede conectividade ICMP, não confirma que uma aplicação HTTP funciona. Falha de ping pode vir de grupo de segurança, NACL ou firewall do sistema, mesmo que o host esteja executando.

[Voltar ao portfólio](README.md)
