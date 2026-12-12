# 06 · Acesso a EC2 Linux e Windows

**Objetivo:** provisionar dois sistemas e comparar o acesso remoto via SSH e RDP.

| Sistema | Método | Validação |
|---|---|---|
| Linux | SSH, porta 22, autenticação por chave | Sessão remota e identificação do host. |
| Windows | RDP, porta 3389, autenticação na instância | Área de trabalho remota e inspeção de rede do Windows. |

No laboratório, use somente origens autorizadas no grupo de segurança e mantenha chave e senha fora do repositório. Para uma arquitetura corporativa, evite exposição pública de SSH e RDP. O método de administração deve seguir a política do ambiente.

[Voltar ao portfólio](README.md)
