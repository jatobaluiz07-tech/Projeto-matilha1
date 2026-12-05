# Checklist de teste — versão 0.4.2

## GitHub Actions
- [ ] Enviar o ZIP para a raiz do repositório sem extrair.
- [ ] Confirmar que `Expand Godot source archive` terminou com sucesso.
- [ ] Confirmar que `Validate Godot project` terminou com sucesso.
- [ ] Conferir os logs para erros de parse ou compilação.

## Teste no Android
- [ ] Abrir o jogo e coletar alguns recursos.
- [ ] Mover o personagem para um local fácil de reconhecer.
- [ ] Tocar em `SALVAR` e confirmar a mensagem de sucesso.
- [ ] Encerrar e abrir o jogo novamente; conferir inventário e posição.
- [ ] Fazer novas alterações, pressionar o botão Voltar do Android e abrir o jogo novamente; conferir se o estado foi salvo.
- [ ] Fazer novas alterações, enviar o jogo para segundo plano pelo botão Home e depois encerrar o app pela tela de recentes; abrir novamente e conferir o estado salvo na pausa.
- [ ] Repetir a pausa e retomada sem encerrar o processo; confirmar que o jogo continua funcionando normalmente.

## Recuperação e integridade
- [ ] Confirmar que uma gravação normal cria/atualiza `wild_frontiers_save.json` e mantém `wild_frontiers_save.json.bak` após já existir uma gravação anterior.
- [ ] Em ambiente de teste isolado, simular arquivo principal inválido e confirmar que o backup é carregado. Não apagar o save pessoal para fazer este teste.
- [ ] Confirmar que nenhum salvamento periódico de 90 segundos ocorre.

## Critério de aprovação
- Actions verde confirma importação, compilação e inicialização básica — não substitui o teste real dos saves no Android.
