# Publicar o fonte no GitHub pelo Android

O ZIP transporta a versão do projeto. O repositório também recebe os arquivos extraídos (`project.godot`, `scenes/`, `scripts/` e `docs/`).

## Publicar a versão 0.3.1

1. Abra: `https://github.com/jatobaluiz07-tech/Projeto-matilha1/upload`.
2. Envie `Wild-Frontiers-v0.3.1.zip` para a **raiz** do repositório. Não coloque o ZIP dentro de outra pasta.
3. Faça o commit na branch `main`.
4. O GitHub Actions inicia automaticamente o workflow existente **Expand Godot source archive**.
5. Abra a aba **Actions** e entre na execução mais recente. Aguarde o ícone verde.

Não é necessário iniciar uma execução manual. O workflow atual apenas extrai o fonte e faz o commit dos arquivos; ele ainda não instala nem executa o Godot para validar o jogo.

## Importante

- Não apague o ZIP anterior nem os arquivos do projeto que já estão no repositório.
- Este pacote não contém `.github/workflows`; assim, ele não tenta substituir a automação existente.
- O código ainda precisa ser importado no Godot 4 e testado no Android. A conclusão do Actions confirma a extração/commit, não que o jogo já esteja jogável.
