# PortProton-NixOS

[PortProton](https://github.com/Castro-Fidel/PortProton_ALT) — удобный графический интерфейс для управления Wine/Proton префиксами и запуска Windows-игр и приложений на Linux. Упаковано для NixOS.

## Установка

### Способ 1: Flakes (рекомендуется)

Добавьте в `flake.nix`:

```nix
{
  inputs = {
    portproton-nixos.url = "github:Redm00use/PortProton-NixOS";
  };

  outputs = { self, nixpkgs, portproton-nixos, ... }:
    let system = "x86_64-linux"; in {
      nixosConfigurations.your-host = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          {
            nixpkgs.overlays = [ portproton-nixos.overlays.default ];
          }
        ];
      };
    };
}
```

Или добавьте пакет напрямую:

```nix
{ portproton-nixos, ... }:
{
  environment.systemPackages = [ portproton-nixos.packages.${system}.portproton ];
}
```

### Способ 2: Без flakes

```nix
{ pkgs, ... }:
let
  portproton-src = builtins.fetchTarball {
    url = "https://github.com/Redm00use/PortProton-NixOS/archive/main.tar.gz";
  };
in {
  nixpkgs.overlays = [
    (import "${portproton-src}/overlay.nix")
  ];

  environment.systemPackages = with pkgs; [ portproton ];
}
```

### Способ 3: Запуск без установки

```bash
nix run github:Redm00use/PortProton-NixOS
```

## Использование

Запустите из терминала:

```bash
portproton
```

Или найдите "PortProton" в меню приложений.

При первом запуске PortProton скачает необходимые компоненты:
- Wine/Proton сборки
- DXVK / VKD3D
- Библиотеки и плагины
- Всё сохраняется в `~/PortProton/`

## Как это работает

- Пакет оборачивает bash-скрипт PortProton со всеми необходимыми зависимостями
- На NixOS запуск происходит через `steam-run`, который создаёт FHS-окружение
  для динамически скомпилированных бинарников (`yad_gui_pp`, `python3.9` и т.д.)
- Wine/Proton сборки скачиваются самим PortProton при первом запуске

## Зависимости

| Пакет | Назначение |
|-------|-----------|
| `steam-run` | FHS-окружение для динамических бинарников |
| `yad` / `zenity` | Графический интерфейс |
| `wget` / `curl` | Скачивание сборок Wine и плагинов |
| `cabextract` | Распаковка .cab файлов Wine |
| `icoutils` | Работа с иконками .exe |
| `pciutils`, `usbutils` | Определение оборудования |
| `python3` | Скрипты плагинов |
| `tar`, `xz`, `zstd`, `gzip`, `unzip` | Распаковка архивов |

## Структура репозитория

```
├── flake.nix              # Flake-вход
├── overlay.nix            # Overlay для non-flake использования
├── pkgs/
│   └── portproton/
│       └── package.nix    # Nix-пакет
└── README.md
```

## Лицензия

MIT
