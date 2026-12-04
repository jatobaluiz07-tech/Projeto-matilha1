# Projeto Matilha — Wild Frontiers

**Versão 0.3.1 — pacote corrigido, protótipo Android-first**  
Engine: Godot 4.x · Linguagem: GDScript · Renderizador: Compatibility

Wild Frontiers é um protótipo 3D de exploração e sobrevivência. Esta versão reforça a fundação física e a persistência do pequeno mundo antes da primeira rodada de testes jogáveis.

## Sobre esta versão

Esta é uma republicação técnica da versão 0.3.0. O conteúdo jogável e os scripts foram preservados; a pasta `.github/workflows` foi retirada do ZIP para evitar sobrescrever a automação que já existe no repositório.

## O que entrou na base 0.3.0

- Movimento de personagem baseado em `CharacterBody3D`, com aceleração e desaceleração graduais.
- Gravidade configurada em 9,8 m/s², colisão com chão e obstáculos, encaixe no piso e controle aéreo limitado.
- Janela curta para salto após sair de uma borda (coyote time) e buffer para não perder toques rápidos no botão de pulo.
- Câmera em terceira pessoa com SpringArm e máscara de colisão do cenário.
- Colisões físicas em árvores, rochas, chão, limites do mapa e fogueiras.
- Áreas de detecção físicas nos recursos coletáveis.
- Recursos coletados e posições das fogueiras persistem no arquivo de save.
- Salvamento local acionado pelo botão, ao fechar e quando o Android pausa o aplicativo.
- Verificação básica de posição antes de restaurar o jogador.

## Como abrir

1. Extraia o ZIP mantendo a pasta `matilha-v0.3.1`.
2. Abra no Godot 4 a pasta que contém `project.godot`.
3. Aguarde a importação sem erros no painel Output.
4. Execute a cena principal.

## Controles

| Ação | Android | Teclado |
|---|---|---|
| Mover | Joystick esquerdo | WASD |
| Olhar | Arraste no lado direito | Botão direito + arraste |
| Pular | PULAR | Espaço |
| Coletar | COLHER | E |
| Comer | COMER | — |
| Beber | BEBER | — |
| Criar itens | CRAFT | — |
| Colocar fogueira | FOGO | — |
| Salvar | SALVAR | — |

## Estrutura

- `scenes/`: cenas Godot.
- `scripts/main.gd`: composição e regras do protótipo.
- `scripts/world_generator.gd`: cenário, colisões e pontos de coleta.
- `scripts/player_character.gd`: personagem, movimento e câmera.
- `scripts/game_hud.gd` e `scripts/mobile_joystick.gd`: interface mobile.
- `scripts/inventory_system.gd`: inventário e custos de receitas.
- `scripts/survival_system.gd`: vida, fome e sede.
- `scripts/save_manager.gd`: salvamento local em `user://`.

## Limitações conhecidas

- Esta ainda é uma fatia greybox; os modelos finais serão substituídos pelos assets 3D do projeto.
- O mundo é um cenário de teste finito e plano, sem terreno irregular, deformação de solo ou chunks.
- O lago ainda é visual; não há natação, correnteza ou física de fluidos.
- Recursos são pontos de coleta com áreas de detecção; ainda não existem objetos soltos com corpo rígido, empurrão ou destruição física.
- A fogueira é um objeto estático; ainda não há combustível, propagação ou simulação térmica.
- Não há animais, NPCs, facções, combate, agricultura, construção modular ou multiplayer.
- Não há APK incluído.

## Validação

A estrutura e os scripts foram revisados estaticamente. O executável Godot não está disponível no ambiente de preparação, então esta versão **ainda precisa ser importada e executada no Godot 4 e testada no Android**. A passagem de testes de runtime e FPS permanece pendente.

## Próxima etapa

Importar e executar em Godot 4; corrigir erros de importação ou runtime; testar colisões, salto, câmera, interface multi-touch, carregamento do save e desempenho em aparelho Android. Só depois dessa validação começar a chamar a build de jogável.
