# Привет, я dedava 👋

Пишу инструменты, которые решают одну задачу и работают локально: разведка и безопасность, автоматизация рутины, десктоп-утилиты без облаков и лишних аккаунтов. Люблю, когда установка — это один `exe` или `pip install -r requirements.txt`.

[![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-005571?style=flat-square&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black)](https://developer.mozilla.org/docs/Web/JavaScript)
[![Node.js](https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=node.js&logoColor=white)](https://nodejs.org/)
[![Playwright](https://img.shields.io/badge/Playwright-2EAD33?style=flat-square&logo=playwright&logoColor=white)](https://playwright.dev/)
[![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white)](https://www.docker.com/)

## Проекты

### 🔍 Glob.CVE — AI Security Recon
По домену или IP собирает картину инфраструктуры: DNS-записи, поддомены через Certificate Transparency, reverse IP, ASN, открытые порты с баннер-граббингом, состояние TLS, уязвимые CNAME (subdomain takeover), tech debt по зависимостям — и складывает это в отчёт с AI-разбором рисков.

`Python` · `FastAPI` · `vanilla JS` · `Prometheus` · `Docker`

→ [dedava/glob.cve](https://github.com/dedava/glob.cve)

### 🩺 Сторож записи к врачу
Следит за появлением свободных талонов в «Записи к врачу» на Госуслугах — по направлению, специальности или медорганизации — и сразу уведомляет: всплывающее окно Windows, Telegram, почта. Ничего не записывает сам, только сообщает, пока талон ещё свободен. Панель управления, вход в отдельном профиле браузера, сборка в один `exe`.

`Node.js` · `Playwright` · `esbuild` · `Windows`

→ [dedava/gos_kvrachu](https://github.com/dedava/gos_kvrachu)

## Чем ещё занимаюсь

- **OSINT и анализ инфраструктуры** — пассивная разведка, цифровой след, оценка поверхности атаки.
- **Автоматизация сайтов** — Playwright там, где нет API: мониторинг, разбор данных, уведомления.
- **Локальные приложения** — минимум зависимостей, понятный запуск, конфиг рядом с бинарником.

---

<sub>Профиль: [github.com/dedava](https://github.com/dedava) · идеи и баг-репорты — в issues любого из проектов.</sub>
