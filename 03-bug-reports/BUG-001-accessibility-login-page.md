# BUG-001: [Accessibility][Login Page] Нарушение стандарта WCAG 2.2: отсутствие заголовка <h1> и семантических областей landmarks

## Метаданные
- **ID:** BUG-001 (связан с автотестом `test_login_page_accessibility` — `xfail`)
- **Окружение (Environment):** Windows 10, Chromium 131+, Playwright + `axe-core 4.14`
- **URL:** `https://saucedemo.com`
- **Severity (Серьёзность):** Major (Moderate по классификации axe-core)
- **Priority (Приоритет):** Medium
- **Статус (Status):** Open

## Предусловия (Preconditions)
- Браузер открыт, пользователь не авторизован.

## Шаги воспроизведения (Steps to Reproduce)
1. Перейти на главную страницу `https://saucedemo.com`.
2. Запустить аудит доступности (WCAG 2.2) через Chrome DevTools / расширение axe DevTools или автотест `pytest -m a11y`.
3. Проанализировать найденные нарушения семантической разметки.

## Фактический результат (Actual Result)
На странице обнаружены 2 нарушения доступности:
1. Отсутствует заголовок первого уровня `<h1>` (элемент `<html>` не содержит `<h1>`).
2. Блок логотипа `<div class="login_logo">Swag Labs</div>` расположен вне семантических областей (`<header>`, `<main>`).

## Ожидаемый результат (Expected Result)
Страница соответствует стандарту WCAG 2.2: содержит основной заголовок `<h1>` и весь контент обёрнут в семантические HTML5-landmarks (`<header>`, `<main>`, `<footer>`).

## Логи и доказательства (Attachments / Logs)
```text
Rule Violated: page-has-heading-one (Impact Level: moderate)
Target: html | Snippet: <html lang="en">
Message: Page must have a level-one heading

Rule Violated: region (Impact Level: moderate)
Target: .login_logo | Snippet: <div class="login_logo">Swag Labs</div>
Message: Some page content is not contained by landmarks
```
