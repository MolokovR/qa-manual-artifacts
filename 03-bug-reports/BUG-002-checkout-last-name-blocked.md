# BUG-002: [Checkout] Поле "Last Name" не принимает ввод текста и ошибочно перезаписывает значение в поле "First Name"

## Метаданные

- **ID:** BUG-002
- **Окружение (Environment):** Windows 10, Chromium 131
- **URL:** `https://saucedemo.com`
- **Severity (Серьёзность):** Blocker
- **Priority (Приоритет):** High
- **Статус (Status):** Open

## Предусловия (Preconditions)

- Пользователь авторизован под учётной записью `problem_user` / `secret_sauce`.
- В корзину добавлен минимум один товар, открыта страница каталога `/inventory.html`.

## Шаги воспроизведения (Steps to Reproduce)

1. Перейти в корзину, нажав на иконку корзины в правом верхнем углу экрана.
2. Нажать кнопку **Checkout**.
3. Заполнить поля формы **First Name**, **Last Name** и **Zip/Postal Code** валидными тестовыми данными.
4. Нажать кнопку **Continue**.

## Фактический результат (Actual Result)

При вводе текста в поле **Last Name** символы ошибочно дублируются в поле **First Name**, а поле **Last Name** остаётся пустым. При нажатии кнопки **Continue** отображается ошибка `Error: Last Name is required`, переход на второй шаг оформления заказа (`/checkout-step-two.html`) заблокирован.

## Ожидаемый результат (Expected Result)

Все поля формы корректно принимают введённый текст. После нажатия кнопки **Continue** происходит переход на второй шаг оформления заказа (`/checkout-step-two.html`).

## Логи и доказательства (Attachments / Logs)

```text
Target Element: input[data-test="lastName"]
Console Log: [Violation] Permissions policy violation: unload is not allowed in this document
```
