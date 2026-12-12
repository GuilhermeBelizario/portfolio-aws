# 05 · ICMP e TTL com Wireshark

**Objetivo:** observar pacotes de diagnóstico e interpretar o TTL no cabeçalho IPv4. Este foi um exercício de redes, complementar à trilha AWS.

1. Capturei tráfego na interface usada no teste e apliquei o filtro de exibição `icmp`.
2. Comparei requisições e respostas ICMP de destinos de laboratório distintos.
3. Inspecionei o campo TTL no cabeçalho IPv4. O valor observado diminui a cada salto de roteamento e depende do valor inicial do emissor; não permite deduzir sozinho o número exato de saltos.

Para reproduzir, faça ping apenas para destinos autorizados e capture sua própria interface. Não publique arquivos PCAP brutos com tráfego de terceiros ou endereços da rede real.

[Voltar ao portfólio](README.md)
