# Publicar o fonte no GitHub pelo Android

O ZIP é útil como backup, mas o repositório deve conter também os arquivos extraídos (`project.godot`, `scenes/`, `scripts/` e `docs/`).

Para automatizar as próximas versões, há um workflow em `.github/workflows/expand-godot-archive.yml`. Como o conector GitHub desta sessão consegue ler o repositório, mas está bloqueando commits de escrita com HTTP 403, a configuração inicial precisa ser adicionada uma única vez pela interface do GitHub:

1. No repositório, use **Add file → Create new file**.
2. No nome do arquivo, informe `.github/workflows/expand-godot-archive.yml`.
3. Copie o conteúdo do arquivo de mesmo nome deste pacote e faça commit na branch `main`.
4. Envie o ZIP `Wild-Frontiers-v0.2.0.zip` para a raiz do repositório.
5. Abra **Actions → Expand Godot source archive → Run workflow**. O workflow extrai o pacote, copia o projeto para a raiz e cria um commit automático.

Nas próximas versões, com o workflow já instalado, basta enviar um novo arquivo `Wild-Frontiers-v*.zip` para a raiz: a extração será automática.

O workflow só roda em `main`, só procura o pacote na raiz e usa `GITHUB_TOKEN` com permissão `contents: write` para criar o commit. Não recebe segredos nem credenciais externas.
