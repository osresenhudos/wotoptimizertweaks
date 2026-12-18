# WOT — WOT Optimization Tweaks

**WOT** é um toolkit open source (AGPLv3) para ajustes transparentes e reversíveis no Windows.  
Nome recursivo: *WOT Optimization Tweaks*.

## Princípios

- **Gratuito** — sem plano Pro, sem paywall.
- **Transparente** — cada ação mostra o que será executado (comando/registro/arquivo).
- **Reversível** — backup antes de alterar; opção de desfazer.
- **Sem promessas falsas** — sem “+X% FPS”; métricas apenas antes/depois reais, quando houver.
- **Local** — sem conta, sem login, sem telemetria.
- **Seguro por padrão** — nada destrutivo sem confirmação; dry-run quando possível.

## Status

Planejamento / MVP em desenvolvimento. Não use em máquina de produção sem snapshot/backup.

## MVP (planejado)

- Diagnóstico: CPU/GPU/RAM/disco, inicialização, plano de energia, Game Mode.
- Limpeza segura: temporários do usuário, cache DNS (`ipconfig /flushdns`), lixeira (opcional).
- Ajustes com backup + desfazer: Game Mode, plano de energia, apps de inicialização.
- Log local do que foi alterado.

Fora do MVP: debloat agressivo, tweaks obscuros de registro, “driver booster”, otimização automática por jogo.

## Licença

AGPL-3.0-or-later. Veja [LICENSE](LICENSE).
