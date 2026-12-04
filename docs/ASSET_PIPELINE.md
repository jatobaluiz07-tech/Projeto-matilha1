# Pipeline de assets

## Modelos 3D
O usuário cria e envia os modelos 3D pelo Tripo 3D. Cada asset deve vir, quando possível, com:
- arquivo `.glb` ou `.gltf`;
- escala aproximada e orientação frontal;
- texturas incluídas;
- versão low-poly para objetos de cenário repetidos.

## Integração
1. Manter os originais em `assets/source/`.
2. Otimizar cópias para uso em `assets/models/`.
3. Conferir escala, pivô, colisões e materiais no Godot.
4. Substituir os meshes provisórios sem alterar a lógica dos sistemas.

## Arte 2D
A interface atual usa controles nativos. Ícones, retratos, mapas e telas ilustradas serão produzidos quando a direção visual e as necessidades de interface estiverem mais estáveis.
