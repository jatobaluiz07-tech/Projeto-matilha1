# Changelog

## 0.3.1
- Republicação técnica da base 0.3.0, sem mudanças nos scripts de gameplay.
- Removido o workflow do interior do ZIP para preservar o workflow existente no repositório.
- Corrigido o passo a passo de publicação pelo GitHub Android: o workflow atual só extrai e faz commit; não executa testes Godot.


## 0.3.0
- Física do personagem ajustada para gravidade terrestre de 9,8 m/s².
- Movimento com aceleração, desaceleração, controle aéreo, tolerância de salto e buffer de comando.
- Colisões de mundo configuradas em camadas físicas consistentes; árvores, rochas, chão e limites bloqueiam o personagem.
- Recursos agora possuem áreas de detecção físicas para interação por proximidade.
- Fogueiras possuem colisão física e são restauradas ao carregar o save.
- Recursos coletados permanecem coletados depois de salvar e carregar.
- Salvamento acionado também quando o Android pausa o aplicativo.
- Validação básica da posição salva para evitar reaparecer fora do mapa ou abaixo do terreno.

## 0.2.0
- Reorganização modular da base do protótipo.
- Adicionados inventário, fome, sede, consumo de itens e receitas iniciais.
- Adicionados machado de pedra, kit de fogueira e recuperação perto da fogueira.
- Adicionado salvamento local de inventário, necessidades e posição.
- Adicionado joystick virtual e interface touch com painéis de inventário e crafting.
- Cenário procedural expandido com recursos de madeira, pedra, frutas e água.

## 0.1.x
- Protótipo inicial de movimentação, câmera, coleta e interface touch.
