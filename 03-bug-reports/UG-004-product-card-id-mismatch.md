# BUG-004: [Catalog] Открывается карточка другого товара или заглушка "ITEM NOT FOUND" при переходе из каталога под problem_user

## Метаданные

- **ID:** BUG-004
- **Окружение (Environment):** Windows 10, Chromium 131
- **URL:** `https://saucedemo.com`
- **Severity (Серьёзность):** Major
- **Priority (Приоритет):** High
- **Статус (Status):** Open

## Предусловия (Preconditions)

- Пользователь авторизован под учётной записью `problem_user` / `secret_sauce`.
- Открыта страница каталога товаров `/inventory.html`.

## Шаги воспроизведения (Steps to Reproduce)

1. Нажать на название или изображение любого товара в каталоге (например, _Sauce Labs Onesie_).
2. Вернуться на страницу каталога (`/inventory.html`) и нажать на карточку последнего товара в списке — _Test.allTheThings() T-Shirt (Red)_.

## Фактический результат (Actual Result)

1. При переходе в карточку первых 5 товаров открывается страница чужого товара со сдвигом `id + 1`: не совпадают название, описание и цена.
2. При переходе в карточку 6-го товара (_Test.allTheThings() T-Shirt (Red)_) открывается страница `/inventory-item.html?id=6` с заголовком `ITEM NOT FOUND`, сообщением об ошибке и некорректной ценой `$√-1`.

## Ожидаемый результат (Expected Result)

При клике на любой товар в каталоге открывается его собственная детальная карточка с корректным названием, описанием, изображением и ценой.

## Обходной путь (Workaround)

- Отсутствует (для товаров с нерабочей кнопкой **Add to cart** в каталоге просмотр карточки и покупка полностью недоступны).

## Логи и доказательства (Attachments / Logs)

```text
URL при открытии 6-го товара: https://saucedemo.com
HTML Elements (DevTools):
<div class="inventory_details_name large_size" data-test="inventory-item-name">ITEM NOT FOUND</div>
<div class="inventory_details_price" data-test="inventory-item-price">\$√-1</div>
```
