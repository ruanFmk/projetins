# crypto-toolkit

Codificador e decodificador em **Bash**, com menu interativo. Aplica ROT13, Cifra de César, Base64 e hash (MD5 / SHA-256) em texto digitado ou em arquivo.

> ⚠️ **Projeto educacional.** ROT13, Cifra de César e Base64 **não protegem dados**. O objetivo é entender a diferença entre codificação, cifra e hash.

## Funcionalidades

- [ ] ROT13
- [ ] Cifra de César com deslocamento escolhido (codificar e decodificar)
- [ ] Base64 (codificar e decodificar)
- [ ] Hash MD5
- [ ] Hash SHA-256
- [x] Entrada por texto digitado ou por arquivo
- [x] Verificação de dependências ao iniciar

## Requisitos

- Bash 4+
- `coreutils` (`tr`, `base64`, `md5sum`, `sha256sum`), que já vem na maioria das distribuições Linux

## Como usar

```bash
git clone https://github.com/SEU-USUARIO/crypto-toolkit.git
cd crypto-toolkit
chmod +x crypto-toolkit.sh
./crypto-toolkit.sh
```

## Exemplos

<!-- TODO: quando as funções estiverem prontas, cole aqui saídas reais
     (ou um GIF do terminal). Ex.: ROT13 de "Ola Mundo" -> "Byn Zhaqb" -->

## Conceitos

<!-- TODO: escreva com as suas palavras. Esta seção mostra que você entende o assunto. -->

### Codificação (Base64)

<!-- O que é? É reversível? Precisa de chave? Para que serve de verdade? -->

### Cifra (ROT13 e César)

<!-- Como funciona? Por que é fácil de quebrar (só 25 chaves possíveis)? -->

### Hash (MD5 e SHA-256)

<!-- Por que é de mão única? Por que o MD5 não é mais considerado seguro? -->

## Qualidade do código

<!-- TODO: rode "shellcheck crypto-toolkit.sh" e, quando passar sem avisos, mencione aqui. -->

## Próximos passos

- [ ] Modo não interativo por argumentos (ex.: `./crypto-toolkit.sh --rot13 "texto"`)
- [ ] Força bruta da Cifra de César (testar os 25 deslocamentos)
- [ ] Versão em Python para comparar

## Autor

Ruan: [GitHub](https://github.com/SEU-USUARIO) · [LinkedIn](https://linkedin.com/in/SEU-USUARIO)
