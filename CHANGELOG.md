# Changelog — Wild Frontiers

## 0.4.2
- Mantido o botão manual `SALVAR` do HUD como ação explícita do jogador.
- Confirmado que não há autosave periódico ou timer de 90 segundos.
- Salvamento automático silencioso ao pausar o aplicativo, ao solicitar saída pelo botão Voltar do Android e ao fechar a janela no desktop.
- Evita gravações duplicadas durante a mesma sequência de saída/pausa; a proteção é rearmada ao retomar o aplicativo.
- Save gravado em arquivo temporário antes de substituir a versão principal.
- Mantém uma cópia `.bak` da gravação anterior e tenta carregá-la se o arquivo principal estiver inválido ou ausente.
- Preserva o formato de save JSON já utilizado pelo protótipo.

## 0.4.1
- A versão anterior planejou salvamento automático periódico e reforço do gerenciador de saves. A implementação desta versão substitui o timer periódico por salvamento manual e eventos de ciclo de vida.

## 0.4.0
- Introdução do salvamento manual e dos dados de progresso do protótipo.
