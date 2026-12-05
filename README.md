# Projeto Matilha — Wild Frontiers

## Atualização 0.4.2 — salvamento manual e proteção ao sair

Esta versão mantém o botão **SALVAR** na interface e remove qualquer necessidade de salvamento periódico. O jogador salva quando quiser; o jogo também tenta salvar uma vez quando é pausado, quando o botão Voltar do Android solicita a saída ou quando a janela é fechada em plataformas desktop.

O gerenciador de save agora grava primeiro em um arquivo temporário, preserva a gravação anterior como backup e tenta recuperar esse backup se o arquivo principal estiver ausente ou inválido. O formato JSON existente e os dados já salvos continuam compatíveis.

### Comportamento

- **Salvar manualmente:** toque em `SALVAR` no HUD. O jogo confirma a gravação na tela.
- **Proteção automática:** grava ao receber pausa do Android, solicitação de Voltar no Android ou pedido de fechamento no desktop.
- **Sem timer:** não existe gravação a cada 90 segundos nem timer de autosave.
- **Recuperação:** se o save principal não puder ser lido, o jogo tenta carregar o arquivo `.bak`.

**Limite importante:** no Android, o sistema pode encerrar um processo suspenso sem aviso adicional. O jogo salva na notificação de pausa, que é a oportunidade fornecida pela plataforma; nenhum callback consegue garantir uma gravação depois de um encerramento forçado sem notificação.

### Instalação

Envie `Wild-Frontiers-v0.4.2.zip` para a raiz do repositório GitHub, sem extrair. O workflow atual expande os arquivos da pasta `Wild-Frontiers-v0.4.2/` sobre o projeto existente. Não apague os arquivos antigos.

### Validação

O workflow `Validate Godot project` verifica importação, compilação dos scripts e inicialização da cena. Depois disso, ainda é necessário testar o botão Salvar, a saída pelo Voltar do Android e a retomada do jogo em um aparelho real.
