# Локальная разработка

Снимок персональной среды разработки на macOS и скрипты для ее восстановления.

В репозитории хранятся воспроизводимые локальные настройки без секретных
значений:

- CLI-инструменты и cask-пакеты Homebrew
- глобальные npm-пакеты
- расширения VS Code и пользовательские настройки
- очищенный `.bash_profile`
- скрипты установки и настройки новой или переустановленной рабочей машины

Секреты намеренно исключены. Локальные учетные данные нужно хранить в
`~/.bash_profile.local`; шаблон находится в
`configs/bash_profile.secrets.example`.

## Быстрый старт

```bash
git clone https://github.com/evgeniy-kharchenko/Local-Development.git
cd Local-Development

./scripts/install-tools.sh
./scripts/install-vscode-extensions.sh
./scripts/setup-dotfiles.sh
```

Домен для внутренних hostnames передается параметром. По умолчанию используется
`doomain`:

```bash
./scripts/install-tools.sh --domain doomain
./scripts/install-vscode-extensions.sh --domain doomain
./scripts/setup-dotfiles.sh --domain doomain
./scripts/capture-current-state.sh --domain doomain
```

После `setup-dotfiles.sh` перезапусти терминал или выполни:

```bash
source ~/.bash_profile
```

## Содержимое

- `AGENTS.md` - инструкции для Codex/агентов при работе с этим репозиторием.
- `configs/bash_profile` - очищенный shell-профиль без секретных значений.
- `configs/bash_profile.secrets.example` - шаблон локальных secret-переменных.
- `configs/vscode/settings.json` - снимок пользовательских настроек VS Code.
- `configs/vscode/extensions.txt` - список расширений VS Code с версиями.
- `docs/installed-tools.md` - инвентаризация инструментов с этой машины.
- `scripts/install-tools.sh` - установка Homebrew formulae/casks и npm-пакетов.
- `scripts/install-vscode-extensions.sh` - установка расширений VS Code.
- `scripts/setup-dotfiles.sh` - backup и подключение shell/VS Code конфигов.

## Работа с секретами

Закоммиченный `.bash_profile` ссылается на secret-переменные, но не содержит их
значений. Один раз создай локальный файл:

```bash
cp configs/bash_profile.secrets.example ~/.bash_profile.local
chmod 600 ~/.bash_profile.local
```

После этого заполни реальные значения локально. `.gitignore` исключает
`*.local`, `.env*`, учетные данные, kubeconfig, сертификаты, ключи и типовые
кеши инструментов. Helper также синхронизирует VS Code
`extensions.json` со списком установленных расширений.

В `.bash_profile` домен берется из `DOMAIN_NAME`. Hostnames и путь к CA bundle
собираются через `ARTIFACTORY_HOST`, `TELEPORT_HOST` и `DOMAIN_CA_BUNDLE`.

## Обновление снимка

После локальных изменений запусти helper:

```bash
./scripts/capture-current-state.sh
```

Перед коммитом проверь diff: локальные снимки могут содержать новые пути или
доменные hostnames.
