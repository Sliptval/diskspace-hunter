<div align="center">

# 🗂️ DiskSpace Hunter

**Найди то, что сожрало твой диск • Find what ate your disk**

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Shell: Bash](https://img.shields.io/badge/Shell-Bash%204%2B-blue.svg)](dsh)
[![Platform: Linux](https://img.shields.io/badge/Platform-Linux-orange.svg)](#)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](#)

[Русский](#-русский) • [English](#-english)

</div>

---

## 🇷🇺 Русский

**DiskSpace Hunter (`dsh`)** — это один bash-скрипт без зависимостей, который находит самые большие файлы и папки на сервере и показывает их в красивой таблице с цветами и барами. Когда на сервере внезапно кончилось место — `dsh` за секунды покажет, кто виноват.

```
🗂  DiskSpace Hunter v1.0.0
Path: /var
Disk: /dev/sda2 — 214.5 GiB used of 465.6 GiB (46%), 251.1 GiB free
Scanned: 13.2 GiB under /var

▸ Largest directories (top 10)
┌─────┬────────────┬────────────────────────┬────────┬───────────────────────────────┐
│   # │       SIZE │ USAGE                  │      % │ PATH                          │
├─────┼────────────┼────────────────────────┼────────┼───────────────────────────────┤
│   1 │    8.1 GiB │ ██████████████████████ │ 100.0% │ /var/lib                      │
│   2 │    6.4 GiB │ █████████████████░░░░░ │  79.0% │ /var/lib/docker               │
│   3 │    2.9 GiB │ ████████░░░░░░░░░░░░░░ │  35.8% │ /var/log                      │
│   4 │    1.2 GiB │ ███░░░░░░░░░░░░░░░░░░░ │  14.8% │ /var/cache                    │
└─────┴────────────┴────────────────────────┴────────┴───────────────────────────────┘

▸ Largest files (top 10)
┌─────┬────────────┬────────────────────────┬────────┬──────────────────┬────────────┐
│   # │       SIZE │ USAGE                  │      % │ MODIFIED         │ PATH       │
├─────┼────────────┼────────────────────────┼────────┼──────────────────┼────────────┤
│   1 │    1.8 GiB │ ██████████████████████ │ 100.0% │ 2026-06-30 03:12 │ …s/app.log │
│   2 │  912.4 MiB │ ███████████░░░░░░░░░░░ │  49.5% │ 2026-05-14 11:02 │ …ore.dump  │
└─────┴────────────┴────────────────────────┴────────┴──────────────────┴────────────┘
```

### ✨ Возможности

- 📊 **Красивые таблицы** — цвета, бары использования, проценты, человекочитаемые размеры
- 📁 **Папки и файлы** — два отчёта сразу: самые тяжёлые директории и самые тяжёлые файлы
- 🤖 **JSON-режим** — `--json` выдаёт чистый JSON для скриптов, мониторинга и `jq`
- 🔍 **Фильтры** — минимальный размер (`-m 100M`), исключения (`-e node_modules`), глубина (`--depth 2`)
- 🚀 **Ноль зависимостей** — только bash и стандартные GNU-утилиты (`du`, `find`, `awk`), которые уже есть на любом сервере
- 🎨 **Уважает `NO_COLOR`** и автоматически отключает цвета при выводе в пайп

### 📦 Установка

Одной командой:

```bash
sudo curl -fsSL https://raw.githubusercontent.com/Sliptval/diskspace-hunter/main/dsh -o /usr/local/bin/dsh && sudo chmod +x /usr/local/bin/dsh
```

Или через установщик:

```bash
curl -fsSL https://raw.githubusercontent.com/Sliptval/diskspace-hunter/main/install.sh | sudo bash
```

Или из клона репозитория:

```bash
git clone https://github.com/Sliptval/diskspace-hunter.git
cd diskspace-hunter
sudo install -m 755 dsh /usr/local/bin/dsh
```

### 🚀 Использование

```bash
dsh                          # текущая директория
dsh /var                     # 10 самых больших папок и файлов в /var
dsh -n 20 /home              # топ-20
dsh -m 100M /                # игнорировать всё меньше 100 MiB
dsh -e node_modules -e .git  # исключить мусор
dsh -x /                     # не пересекать точки монтирования
dsh -f /var/log              # только файлы
dsh -d --depth 2 /           # только папки, глубина 2
```

### ⚙️ Опции

| Опция | Описание |
|---|---|
| `-n, --top N` | сколько строк показывать в каждой таблице (по умолчанию 10) |
| `-f, --files-only` | искать только файлы |
| `-d, --dirs-only` | искать только директории |
| `-m, --min-size SIZE` | пропускать всё меньше SIZE (`500K`, `100M`, `2G`) |
| `--depth N` | ограничить глубину рекурсии для таблицы директорий |
| `-e, --exclude PAT` | пропускать пути, содержащие PAT (можно повторять) |
| `-x, --one-fs` | не выходить за пределы одной файловой системы |
| `-j, --json` | JSON на stdout для скриптов |
| `--no-color` | отключить цвета |
| `-h, --help` | справка |
| `-V, --version` | версия |

### 🤖 JSON для скриптов

```bash
dsh --json /var | jq '.files[0].path'          # самый большой файл
dsh --json / | jq '.disk.used_percent'          # процент занятого места
dsh --json -m 1G / | jq -r '.files[].path'      # все файлы больше 1 GiB
```

Пример вывода:

```json
{
  "tool": "dsh",
  "version": "1.0.0",
  "generated": "2026-07-02T09:45:43Z",
  "path": "/var",
  "disk": {
    "filesystem": "/dev/sda2",
    "total_bytes": 500107862016,
    "used_bytes": 230318080000,
    "available_bytes": 269789782016,
    "used_percent": 46
  },
  "scanned_bytes": 14173392896,
  "directories": [
    { "path": "/var/lib", "size_bytes": 8697308774, "size_human": "8.1 GiB" }
  ],
  "files": [
    { "path": "/var/log/app.log", "size_bytes": 1932735283, "size_human": "1.8 GiB", "modified": "2026-06-30 03:12" }
  ]
}
```

### 📋 Требования

- Linux с bash ≥ 4
- GNU coreutils / findutils (`du`, `find`, `sort`, `awk`, `df`) — есть в любом дистрибутиве из коробки

### 🤝 Вклад

Баги и идеи — в [Issues](https://github.com/Sliptval/diskspace-hunter/issues), пулреквесты приветствуются.

---

## 🇬🇧 English

**DiskSpace Hunter (`dsh`)** is a single dependency-free bash script that finds the largest files and folders on your server and renders them in a beautiful table with colors and usage bars. When a server suddenly runs out of space, `dsh` shows you the culprit in seconds.

### ✨ Features

- 📊 **Beautiful tables** — colors, usage bars, percentages, human-readable sizes
- 📁 **Folders and files** — two reports at once: heaviest directories and heaviest files
- 🤖 **JSON mode** — `--json` prints clean JSON for scripts, monitoring, and `jq`
- 🔍 **Filters** — minimum size (`-m 100M`), exclusions (`-e node_modules`), depth limit (`--depth 2`)
- 🚀 **Zero dependencies** — just bash and standard GNU tools (`du`, `find`, `awk`) already present on every server
- 🎨 **Respects `NO_COLOR`** and automatically drops colors when piped

### 📦 Installation

One-liner:

```bash
sudo curl -fsSL https://raw.githubusercontent.com/Sliptval/diskspace-hunter/main/dsh -o /usr/local/bin/dsh && sudo chmod +x /usr/local/bin/dsh
```

Via the installer:

```bash
curl -fsSL https://raw.githubusercontent.com/Sliptval/diskspace-hunter/main/install.sh | sudo bash
```

Or from a clone:

```bash
git clone https://github.com/Sliptval/diskspace-hunter.git
cd diskspace-hunter
sudo install -m 755 dsh /usr/local/bin/dsh
```

### 🚀 Usage

```bash
dsh                          # current directory
dsh /var                     # 10 largest dirs and files under /var
dsh -n 20 /home              # top 20
dsh -m 100M /                # ignore anything under 100 MiB
dsh -e node_modules -e .git  # skip the usual noise
dsh -x /                     # stay on one filesystem
dsh -f /var/log              # files only
dsh -d --depth 2 /           # dirs only, 2 levels deep
```

### ⚙️ Options

| Option | Description |
|---|---|
| `-n, --top N` | rows to show per table (default 10) |
| `-f, --files-only` | hunt files only |
| `-d, --dirs-only` | hunt directories only |
| `-m, --min-size SIZE` | skip anything smaller than SIZE (`500K`, `100M`, `2G`) |
| `--depth N` | limit recursion depth for the directories table |
| `-e, --exclude PAT` | skip paths containing PAT (repeatable) |
| `-x, --one-fs` | do not cross mount points |
| `-j, --json` | JSON on stdout for scripting |
| `--no-color` | disable colors |
| `-h, --help` | show help |
| `-V, --version` | show version |

### 🤖 JSON for scripting

```bash
dsh --json /var | jq '.files[0].path'          # the single largest file
dsh --json / | jq '.disk.used_percent'          # disk usage percentage
dsh --json -m 1G / | jq -r '.files[].path'      # every file over 1 GiB
```

See the sample output in the Russian section above — the format is identical.

### 📋 Requirements

- Linux with bash ≥ 4
- GNU coreutils / findutils (`du`, `find`, `sort`, `awk`, `df`) — shipped out of the box on every distribution

### 🤝 Contributing

Bugs and ideas go to [Issues](https://github.com/Sliptval/diskspace-hunter/issues); pull requests are welcome.

---

<div align="center">

**[MIT License](LICENSE)**

</div>
