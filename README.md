# math_utils

Библиотека статистических функций: mean, variance.

## Создание и активация venv
    python -m venv .venv
    .venv\Scripts\Activate.ps1
    # если ExecutionPolicy мешает, используйте cmd: .venv\Scripts\activate.bat

## Установка зависимостей
    pip install -r requirements.txt
    poetry install

## Запуск тестов
    pip install -e .
    pytest

## Сборка пакета
    python -m build

## requirements.in и requirements.txt
- requirements.in: только прямые зависимости.
- requirements.txt: заблокированные версии всех пакетов 

## pip-tools и Poetry
- pip-tools: pip-compile, pip install -r requirements.txt.
- Poetry: poetry add, poetry run pytest, poetry build; зависимости в pyproject.toml и poetry.lock.
