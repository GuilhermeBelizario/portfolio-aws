# 07 · Site estático no Amazon S3

**Objetivo:** hospedar arquivos HTML em armazenamento de objetos, sem manter uma VM.

- Configurei o bucket do exercício, organizei os objetos de página e revisei a opção de hospedagem estática e o versionamento.
- O material acadêmico contém evidências de configuração. A página destinada à captura do acesso final está sem imagem no arquivo disponível; não existe URL ativa para demonstração neste portfólio.
- O [exemplo HTML](exemplo-index.html) foi recriado sem dados pessoais e pode ser aberto localmente.

**Boas práticas:** não desative bloqueios de acesso público em buckets com dados reais. O endpoint de website do S3 não oferece HTTPS; para um site público com HTTPS e bucket privado, avalie CloudFront com origem REST do S3 e controle de acesso de origem.

**Referências:** [roteiro da atividade](https://github.com/kledsonhugo/aws-s3) · [endpoints de website do S3](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteEndpoints.html)

[Voltar ao portfólio](README.md)
