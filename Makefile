# Makefile for Windows (PowerShell / CMD)
# Управление виртуальным окружением, зависимостями, тестами и сборкой проекта

.PHONY: venv freeze install test build clean

# Создание виртуального окружения
venv:
	python -m venv .venv

# Заморозка текущих зависимостей в requirements.txt
freeze:
	.venv\Scripts\activate && pip freeze > requirements.txt

# Установка зависимостей из requirements.txt
install:
	.venv\Scripts\activate && pip install -r requirements.txt

# Тестирование проекта с использованием pytest
test:
	.venv\Scripts\activate && pip install -e .
	.venv\Scripts\activate && pytest -q

# Очистка артефактов сборки и окружения
clean:
	if exist build rmdir /S /Q build
	if exist dist rmdir /S /Q dist
	if exist *.egg-info rmdir /S /Q *.egg-info
	if exist .venv rmdir /S /Q .venv

# Сборка проекта (sdist и wheel)
build:
	.venv\Scripts\activate && python -m build