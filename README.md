# dedava 👋

Пишу инструменты, которые решают одну задачу и работают локально: разведка и безопасность, автоматизация рутины, десктоп-утилиты без облаков и лишних аккаунтов. Люблю, когда установка — это один `exe` или `pip install -r requirements.txt`.

[![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-005571?style=flat-square&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black)](https://developer.mozilla.org/docs/Web/JavaScript)
[![Node.js](https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=node.js&logoColor=white)](https://nodejs.org/)
[![Playwright](https://img.shields.io/badge/Playwright-2EAD33?style=flat-square&logo=playwright&logoColor=white)](https://playwright.dev/)
[![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white)](https://www.docker.com/)

## Проекты

<sub>`glob.cve` и `gos_kvrachu` живут в приватных репозиториях — ниже то, что они умеют.</sub>

### 🔍 Glob.CVE — AI Security Recon
По домену или IP собирает картину инфраструктуры: DNS-записи, поддомены через Certificate Transparency, reverse IP, ASN, открытые порты с баннер-граббингом, состояние TLS, уязвимые CNAME (subdomain takeover), tech debt по зависимостям — и складывает это в отчёт с AI-разбором рисков. Шесть дизайн-скинов интерфейса, экспорт в JSON/PDF, Prometheus-метрики и circuit breaker под капотом.

`Python` · `FastAPI` · `vanilla JS` · `Prometheus` · `Docker`

### 🩺 Сторож записи к врачу
Следит за появлением свободных талонов в «Записи к врачу» на Госуслугах — по направлению, специальности или медорганизации — и сразу уведомляет: всплывающее окно Windows, Telegram через прокси, почта. Ничего не записывает сам, только сообщает, пока талон ещё свободен. Панель управления в браузере, вход в отдельном профиле браузера, сборка в один `exe` без установки Node.js.

`Node.js` · `Playwright` · `esbuild` · `Windows`

## Чем ещё занимаюсь

- **OSINT и анализ инфраструктуры** — пассивная разведка, цифровой след, оценка поверхности атаки.
- **Автоматизация сайтов** — Playwright там, где нет API: мониторинг, разбор данных, уведомления.
- **Локальные приложения** — минимум зависимостей, понятный запуск, конфиг рядом с бинарником.

---

<sub>Идеи, вопросы и запросы на доступ к приватным репозиториям — через issues этого репозитория.</sub>
