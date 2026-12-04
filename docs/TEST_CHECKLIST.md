# Checklist de teste — versão 0.3.0

## Importação e inicialização
- [ ] Abrir a pasta que contém `project.godot` no Godot 4.
- [ ] Aguardar a importação sem erros no painel Output.
- [ ] Executar a cena principal e confirmar que o personagem aparece acima do chão.

## Física do personagem
- [ ] Confirmar que o personagem cai e repousa sobre o chão sem flutuar ou afundar.
- [ ] Caminhar contra árvores, rochas e limites do cenário; não atravessar os objetos.
- [ ] Testar aceleração, desaceleração e mudança de direção.
- [ ] Pular no chão, perto de uma borda e logo após tocar no botão.
- [ ] Cair de uma altura e confirmar que o personagem aterrissa corretamente.
- [ ] Verificar se a câmera não atravessa árvores, rochas ou o próprio personagem.

## Recursos e fogueira
- [ ] Aproximar-se de cada recurso e coletar apenas dentro do alcance.
- [ ] Confirmar que a área de detecção do recurso não bloqueia a movimentação.
- [ ] Colocar uma fogueira e verificar que ela bloqueia o personagem.
- [ ] Permanecer perto da fogueira e observar a recuperação de vida.

## Save e restauração
- [ ] Coletar alguns recursos e fabricar um item.
- [ ] Colocar uma ou mais fogueiras.
- [ ] Salvar e reiniciar o jogo; conferir inventário, necessidades, posição, recursos coletados e fogueiras.
- [ ] Mandar o Android para segundo plano e reabrir; conferir se o estado foi salvo.

## Android e desempenho
- [ ] Testar em orientação paisagem.
- [ ] Verificar se os botões não ficam sobrepostos em diferentes resoluções.
- [ ] Testar multi-touch: mover e girar câmera ao mesmo tempo.
- [ ] Observar estabilidade de FPS, memória e aquecimento após alguns minutos.
