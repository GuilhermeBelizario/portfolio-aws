# Exemplos didáticos

- [Site estático](exemplo-index.html): página inicial e página de erro, independentes de qualquer conta AWS. Abra em um navegador ou execute `python -m http.server 8000` a partir da raiz e acesse `http://localhost:8000/exemplo-index.html`.
- [User Data para Amazon Linux 2023](user-data-al2023.sh): exemplo independente que instala Apache, publica uma página estática e cria o endpoint `/healthz`. Exige uma instância de laboratório autorizada com saída para os repositórios. Não contém chaves ou identificadores.

O script `bash -n user-data-al2023.sh` verifica a sintaxe localmente sem instalar serviços. Não há deploy automático neste repositório.

[Voltar ao portfólio](README.md)
