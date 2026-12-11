# ЛР №1. Налаштування робочої середи для моделювання загроз та оцінки ризиків

Навчальні матеріали для Маманішвілі Артема. Сценарій: сервіс заявок HelpDesk. Модель умовна, фактичний вебсервер та БД тут не розгортаються. Структура PyTM та шаблон генерації спираються на методичний приклад ЛР №1 і сумісний синтаксис PyTM 1.4.1 попереднього проєкту.

## Запуск в Kali Linux

На локальній VM з доступом до консолі (не через SSH):

```bash
sudo apt update
sudo apt install -y python3-venv graphviz git ufw auditd fail2ban python3-systemd
bash scripts/run_model.sh
bash scripts/collect_env.sh
```

Якщо потрібно налаштувати ОС, виконайте окремо команди з методичних матеріалів: створення власного облікового запису, UFW, системний аудит та Fail2Ban. Не відкривайте SSH без потреби і не змінюйте спільне/робоче середовище без дозволу.

Артефакти: outputs/diagram.png, outputs/threats.md, outputs/env_report.txt (локальні відомості), outputs/stride_analysis.md (попередній ручний аналіз). Додайте фактичні скриншоти та порівняйте ручний каталог з автоматичним. Не вказуйте стан служб або кількість загроз до запуску. Не публікуйте локальні конфігурації, приватні дані чи чужі результати.

Джерела: методичний додаток до ЛР №1; https://github.com/OWASP/pytm ; https://cheatsheetseries.owasp.org/cheatsheets/Threat_Modeling_Cheat_Sheet.html ; https://www.first.org/cvss/v3.1/specification-document .
