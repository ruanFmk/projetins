#!/usr/bin/env bash
#
# crypto-toolkit.sh - codificador e decodificador em Bash
# ROT13, Cifra de César, Base64 e hash (MD5 / SHA-256) de texto ou arquivo.
#
# Uso:   ./crypto-toolkit.sh
# Autor: Ruan
#
# AVISO: ferramenta educacional. ROT13, César e Base64 NÃO protegem dados.

set -uo pipefail

# ============================================================
#  Cores
# ============================================================
VERMELHO=$'\e[31m'
AMARELO=$'\e[33m'
NEGRITO=$'\e[1m'
RESET=$'\e[0m'

# ============================================================
#  Utilitários
# ============================================================
erro()  { printf '%s[erro]%s %s\n'  "$VERMELHO" "$RESET" "$*" >&2; }
aviso() { printf '%s[aviso]%s %s\n' "$AMARELO"  "$RESET" "$*" >&2; }

nao_implementado() {
    aviso "$1 ainda não foi implementado."
    return 1
}

pausar() {
    read -rp $'\nPressione Enter para voltar ao menu...' _ || exit 0
}

# Sai com mensagem limpa no Ctrl+C
trap 'printf "\nSaindo...\n"; exit 130' INT

verificar_dependencias() {
    local faltando=() cmd
    for cmd in tr base64 md5sum sha256sum; do
        command -v "$cmd" >/dev/null 2>&1 || faltando+=("$cmd")
    done
    if (( ${#faltando[@]} > 0 )); then
        erro "Comandos não encontrados: ${faltando[*]}"
        exit 1
    fi
}

# ============================================================
#  Entrada de dados
# ============================================================
# Pergunta se os dados vêm de texto digitado ou de arquivo e executa
# a função recebida (com seus argumentos) usando esses dados como stdin.
#
# Exemplos:  com_entrada rot13
#            com_entrada cesar 3
#            com_entrada gerar_hash sha256
com_entrada() {
    local origem texto arquivo

    printf '\nOrigem dos dados:\n  1) Digitar texto\n  2) Ler de arquivo\n'
    read -rp "Escolha: " origem || return 1

    case "$origem" in
        1)
            # IFS= mantém espaços no início/fim; -r não interpreta barras invertidas
            IFS= read -rp "Texto: " texto || return 1
            printf '\n%sResultado:%s\n' "$NEGRITO" "$RESET"
            # printf '%s' não adiciona \n no final (importante para o hash!)
            printf '%s' "$texto" | "$@"
            ;;
        2)
            read -rp "Caminho do arquivo: " arquivo || return 1
            if [[ ! -f "$arquivo" ]]; then
                erro "Arquivo não encontrado: $arquivo"
                return 1
            fi
            if [[ ! -r "$arquivo" ]]; then
                erro "Sem permissão de leitura: $arquivo"
                return 1
            fi
            printf '\n%sResultado:%s\n' "$NEGRITO" "$RESET"
            "$@" < "$arquivo"
            ;;
        *)
            erro "Opção inválida: $origem"
            return 1
            ;;
    esac
    echo   # quebra de linha final para o resultado não colar no prompt
}

# Lê o deslocamento da Cifra de César e guarda na variável DESLOCAMENTO.
ler_deslocamento() {
    read -rp "Deslocamento (0 a 25): " DESLOCAMENTO || return 1

    # TODO: validar que DESLOCAMENTO é um número inteiro entre 0 e 25.
    #       Se for inválido, mostre um erro e use "return 1".
    # Dica: [[ $DESLOCAMENTO =~ ^[0-9]+$ ]] testa se só tem dígitos.
    #       Depois, (( DESLOCAMENTO <= 25 )) testa o limite.
    return 0
}

# ============================================================
#  Funções de transformação
# ============================================================
# Todas LEEM da entrada padrão (stdin) e ESCREVEM na saída padrão (stdout).
# Por isso a mesma função serve para texto digitado e para arquivo,
# e você pode testar cada uma isoladamente no terminal.

# ROT13: desloca cada letra 13 posições. Aplicar duas vezes devolve o original.
rot13() {
    # TODO: implementar com o comando tr.
    # Dica: tr recebe dois conjuntos de caracteres; cada caractere do
    #       primeiro conjunto vira o caractere na mesma posição do segundo.
    #       Ex.: tr 'abc' 'xyz' troca a->x, b->y, c->z.
    nao_implementado "ROT13"
}

# Cifra de César: desloca cada letra N posições.
# O deslocamento chega em $1.
cesar() {
    # TODO: montar o alfabeto deslocado e usar tr.
    # Dica 1: alfabeto="abcdefghijklmnopqrstuvwxyz"
    # Dica 2: ${alfabeto:N} pega do índice N até o fim.
    #         ${alfabeto:0:N} pega os N primeiros caracteres.
    # Dica 3: não esqueça das maiúsculas (${alfabeto^^} deixa tudo maiúsculo).
    nao_implementado "Cifra de César"
}

# Desfaz a Cifra de César. O deslocamento usado para codificar chega em $1.
cesar_decodificar() {
    # TODO: reaproveitar a função cesar.
    # Dica: se codificar é andar N casas para frente no alfabeto de 26 letras,
    #       quantas casas para frente você precisa andar para voltar ao início?
    nao_implementado "Decodificação de César"
}

base64_codificar() {
    base64 -w0
}

base64_decodificar() {
    if ! base64 -d; then
        erro "codigo invalido"
        return 1
    fi
}

# Gera o hash dos dados. O algoritmo chega em $1: "md5" ou "sha256".
gerar_hash() {
    # TODO: usar md5sum ou sha256sum conforme $1 (um case resolve).
    # Dica: a saída vem como "hash  -". Mostre só o hash
    #       (cut -d' ' -f1 ou awk '{print $1}').
    nao_implementado "Hash ($1)"
}

# ============================================================
#  Menu
# ============================================================
mostrar_menu() {
    clear
    printf '%s' "$NEGRITO"
    cat <<'EOF'
 ==================================
            crypto-toolkit
 ==================================
EOF
    printf '%s' "$RESET"
    cat <<'EOF'
  1) ROT13
  2) Cifra de César - codificar
  3) Cifra de César - decodificar
  4) Base64 - codificar
  5) Base64 - decodificar
  6) Hash MD5
  7) Hash SHA-256
  0) Sair
EOF
}

main() {
    verificar_dependencias

    local opcao
    while true; do
        mostrar_menu
        # "|| exit 0" encerra direitinho se receber Ctrl+D (fim da entrada)
        read -rp $'\nEscolha uma opção: ' opcao || { echo; exit 0; }

        case "$opcao" in
            1) com_entrada rot13 ;;
            2) ler_deslocamento && com_entrada cesar "$DESLOCAMENTO" ;;
            3) ler_deslocamento && com_entrada cesar_decodificar "$DESLOCAMENTO" ;;
            4) com_entrada base64_codificar ;;
            5) com_entrada base64_decodificar ;;
            6) com_entrada gerar_hash md5 ;;
            7) com_entrada gerar_hash sha256 ;;
            0) echo "Até mais!"; exit 0 ;;
            *) erro "Opção inválida: $opcao" ;;
        esac

        pausar
    done
}

main "$@"
