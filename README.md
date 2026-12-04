# Projeto Matilha — Wild Frontiers

**Versão 0.3.2 — correção da câmera de inicialização**  
Engine: Godot 4.x · GDScript · Renderizador Compatibility

Esta atualização corrige a inicialização da visualização 3D. A câmera do jogador agora é filha direta do pivô, posicionada explicitamente atrás do personagem e ativada depois de entrar na árvore da cena. O script principal também verifica a câmera e cria uma câmera reserva caso a câmera do jogador não esteja disponível.

## Atualização

Este ZIP é um pacote de atualização para o repositório existente. Ele inclui o `project.godot` atual e substitui somente `scripts/player_character.gd`, `scripts/main.gd` e os documentos de versão. Os outros scripts, cenas, controles, inventário, sobrevivência, recursos e salvamento permanecem no repositório.

Para instalar pelo fluxo atual do GitHub, envie `Wild-Frontiers-v0.3.2.zip` para a raiz do repositório. Não apague os ZIPs anteriores. O workflow existente extrai a pasta `matilha-v0.3.2` sobre os arquivos atuais.

## Importante

A correção foi revisada estaticamente. Este ambiente não possui o executável Godot, portanto ainda não foi possível compilar/importar nem executar o jogo no Android. A próxima confirmação é abrir o projeto no Godot e verificar se o chão e o personagem aparecem.
