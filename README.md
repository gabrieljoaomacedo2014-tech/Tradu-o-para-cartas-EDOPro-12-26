# EDOPro PT-BR

Patch comunitário **não oficial** de tradução das cartas do EDOPro para português brasileiro, independente da campanha.

## Versão v2.22

A versão reúne **21.533 IDs distintos em 14 bancos de localização**, com traduções de cartas TCG/OCG, anime e mangá, videogames, GOAT, habilidades do Speed Duel e registros complementares do inventário utilizado no projeto. O Rush Duel não faz parte do escopo. Não são incluídos scripts modificados, imagens de cartas ou executáveis do jogo.

## Download

O pacote `EDOPro-PTBR-v2.22.zip` será disponibilizado na seção [Releases](https://github.com/gabrieljoaomacedo2014-tech/Tradu-o-para-cartas-EDOPro-12-26/releases) após o envio do arquivo.

SHA-256 do pacote: `666258d298ff8c76e6d1a1ce0f08b61900632a2af85aeaabe2fe4301ef8a0b78`

## Instalação (Windows)

1. Feche o EDOPro.
2. Extraia o ZIP por completo.
3. Execute `Instalar.cmd`.
4. Informe a pasta raiz da instalação (por padrão, `C:\ProjectIgnis`).
5. Abra o EDOPro no idioma Português.

O instalador trabalha exclusivamente em `config/languages/Português`, verifica os hashes dos bancos e cria backups antes de substituí-los. Se a instalação tiver uma base diferente das versões aceitas, o instalador interrompe o processo. Não force a substituição: versões posteriores do EDOPro podem exigir adaptação do patch. O pacote não instala o jogo. O instalador automático é exclusivo do Windows. Para Android, siga as instruções abaixo. Linux e macOS não foram testados.

## Instalação (Android / Mobile)

**Importante:** antes de copiar os bancos traduzidos, retire o arquivo `release-blzd.cdb` da pasta `config/languages/Português` do EDOPro, caso ele exista. Esse banco pode sobrescrever traduções com textos em inglês. Recomenda-se guardá-lo em um backup fora da pasta do jogo, em vez de excluí-lo definitivamente.

1. Feche completamente o EDOPro.
2. Extraia o pacote da tradução.
3. Faça backup dos bancos de idioma existentes e remova `release-blzd.cdb` da pasta `config/languages/Português`, se presente.
4. Copie os 14 arquivos `.cdb` traduzidos para essa mesma pasta, substituindo os arquivos de mesmo nome.
5. Abra o EDOPro e selecione Português nas configurações.

Não execute `Instalar.cmd` ou `Instalar.ps1` no Android: são instaladores exclusivos do Windows. Não remova os bancos originais de `repositories` ou `expansions`. A remoção do banco conflitante resolveu o problema de cartas em inglês em um teste no Android; outras versões podem exigir ajustes. Se uma atualização recriar o arquivo conflitante, confira novamente a pasta de idioma.

## Limitações e contribuições

O inventário definido foi processado, mas podem existir traduções incorretas, nomes provisórios e efeitos que ainda precisem de revisão. A validação de integridade dos 14 bancos foi concluída; testes em duelo e revisão semântica integral ainda não foram realizados.

Para relatar problemas, abra uma [Issue](https://github.com/gabrieljoaomacedo2014-tech/Tradu-o-para-cartas-EDOPro-12-26/issues/new) com o ID e nome da carta, texto atual, correção sugerida, versão do EDOPro e, quando possível, evidência do efeito. Não compartilhe dados pessoais ou arquivos de configuração privados.

## Créditos

Projeto de fãs, independente da Project Ignis e da Konami. Créditos ao projeto EDOPro e aos responsáveis pelos bancos e scripts utilizados como referência, e aos titulares dos direitos de Yu-Gi-Oh!. Não implica aprovação ou suporte oficial. Direitos dos materiais de terceiros permanecem com seus titulares.
