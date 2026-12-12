# 02 · EC2 Linux e SSH

**Objetivo:** provisionar uma máquina Linux e verificar acesso remoto autenticado por chave.

1. Criei uma EC2 Linux em sub-rede com rota pública, usando par de chaves.
2. Configurei acesso SSH no grupo de segurança. Para reproduzir, restrinja a origem ao seu IP autorizado; não abra a porta 22 para toda a internet.
3. A evidência inclui a conexão SSH e a identificação do host. O registro de encerramento é do recurso desse teste.

## Repetir no seu ambiente

Use apenas uma instância de laboratório sob seu controle. Não compartilhe a chave privada. Em um terminal Linux:

```bash
chmod 400 ./lab-demo.pem
ssh -i ./lab-demo.pem ec2-user@<ipv4-publico-do-lab>
# Na sessão remota:
hostname
whoami
```

O usuário varia conforme a AMI. Se houver timeout, confira a rota, o IPv4 público e o grupo de segurança; erro de autenticação pede outra verificação (usuário e chave).

[Voltar ao portfólio](README.md)
