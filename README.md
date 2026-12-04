# Projeto Matilha — Wild Frontiers

**Versão 0.2.0 — protótipo Android-first**  
Engine: Godot 4.x · Linguagem: GDScript · Renderizador: Compatibility

Wild Frontiers é um protótipo 3D de exploração e sobrevivência em mundo aberto. Esta entrega prioriza um ciclo de jogo pequeno, compreensível e expansível, em vez de tentar implementar todos os sistemas do jogo final de uma só vez.

## O que entrou nesta versão

- Movimento em terceira pessoa com joystick virtual, botões de toque e teclado para testes.
- Câmera acompanhando o personagem e controle por arraste no lado direito da tela.
- Pequeno ambiente procedural com árvores, rochas, lago e recursos espalhados.
- Coleta de madeira, pedra, frutas e água.
- Inventário com painel de consulta.
- Necessidades básicas de vida, fome e sede.
- Consumo de frutas e água para recuperar necessidades.
- Duas receitas: machado de pedra e kit de fogueira.
- Machado de pedra aumenta a coleta de madeira.
- Fogueira colocável que recupera vida enquanto o personagem permanece próximo.
- Salvamento local de inventário, necessidades e posição do jogador.
- Recuperação/renascimento simples ao esgotar a vida.

## Como abrir

1. Extraia o ZIP mantendo a pasta `matilha-v0.2.0`.
2. Abra o Godot 4 e importe a pasta que contém `project.godot`.
3. Aguarde a importação e execute a cena principal.
4. Em desktop, use WASD, Espaço, E e botão direito + arraste para olhar.
5. Em celular, use o joystick virtual à esquerda, arraste no lado direito para olhar e use os botões na tela.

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
- `scripts/world_generator.gd`: cenário procedural e pontos de coleta.
- `scripts/player_character.gd`: personagem, movimento e câmera.
- `scripts/game_hud.gd` e `scripts/mobile_joystick.gd`: interface mobile.
- `scripts/inventory_system.gd`: inventário e custos de receitas.
- `scripts/survival_system.gd`: vida, fome e sede.
- `scripts/save_manager.gd`: salvamento local em `user://`.

## Limitações conhecidas

- Esta é uma fatia de protótipo greybox; os modelos finais ainda serão substituídos pelos assets 3D do projeto.
- O lago é visual e os itens de água são pontos coletáveis próximos a ele; ainda não existe sistema de física/mergulho.
- Os recursos reaparecem ao reiniciar o mundo; o estado de coleta do cenário ainda não é persistido.
- O kit de fogueira é consumido ao posicionar a fogueira; ainda não há construção livre ou combustível.
- Não há animais, NPCs, facções, combate, agricultura, construção modular, mundo em chunks ou multiplayer nesta versão.
- Não há APK assinado incluído.

## Validação

O pacote foi revisado estaticamente e sua estrutura/arquivos foram conferidos. O ambiente de trabalho desta sessão não possui o executável Godot, então **a execução no motor e o teste no aparelho Android ainda precisam ser realizados** antes de considerar esta versão validada.

## Próxima etapa

Importar e executar no Godot Android; corrigir qualquer erro encontrado; medir desempenho e ajustar interface em tela pequena. Depois, avançar para ferramentas e coleta por tipo de recurso, armazenamento no mundo e primeiros animais com comportamento simples.
