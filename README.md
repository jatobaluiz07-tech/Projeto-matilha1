# Projeto Matilha — Wild Frontiers

## Atualização 0.3.4 — correção de compilação do controle de câmera

Esta atualização corrige a chamada inválida `get_viewport_rect()` no script do jogador. Em Godot 4, a largura da área visível é obtida por `get_viewport().get_visible_rect().size.x`.

O pacote foi montado para o workflow atual do repositório: os arquivos ficam dentro de uma pasta de projeto que contém `project.godot`. Ele é um pacote de atualização; os demais scripts e cenas existentes no repositório são preservados.

**Instalação:** envie este ZIP para a raiz do repositório. O workflow extrai o conteúdo de `Wild-Frontiers-v0.3.4/` sobre os arquivos existentes.

A correção foi revisada estaticamente. Ainda não foi possível executar o Godot neste ambiente; a compilação e o teste no Android precisam ser confirmados no editor.
