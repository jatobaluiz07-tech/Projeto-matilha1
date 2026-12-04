# Checklist de teste — versão 0.2.0

## Importação
- [ ] Abrir a pasta que contém `project.godot` no Godot 4.
- [ ] Aguardar a importação sem erros no painel Output.
- [ ] Executar a cena principal.

## Movimento e câmera
- [ ] Mover com WASD no desktop ou joystick no Android.
- [ ] Confirmar que o personagem não atravessa o chão nem árvores/rochas.
- [ ] Pular e confirmar que o personagem retorna ao chão.
- [ ] Arrastar no lado direito da tela para girar a câmera.
- [ ] Confirmar que a câmera não fica presa dentro do personagem.

## Ciclo de sobrevivência
- [ ] Coletar madeira, pedra, frutas e água usando COLHER.
- [ ] Abrir MOCHILA e confirmar as quantidades.
- [ ] Comer frutas e beber água; observar fome e sede.
- [ ] Fabricar o machado de pedra e conferir o bônus ao coletar madeira.
- [ ] Fabricar e colocar o kit de fogueira; permanecer perto e observar a vida.
- [ ] Salvar, fechar e abrir novamente; conferir inventário, necessidades e posição.

## Android e desempenho
- [ ] Testar em orientação paisagem.
- [ ] Verificar se os botões não ficam sobrepostos em diferentes resoluções.
- [ ] Testar multi-touch: mover e girar câmera ao mesmo tempo.
- [ ] Observar estabilidade de FPS e aquecimento após alguns minutos.
