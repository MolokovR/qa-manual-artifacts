# BUG-003: [Catalog] Не работают кнопки "Add to cart" и "Remove" в карточках товаров на странице каталога под problem_user

## Метаданные

- **ID:** BUG-003
- **Окружение (Environment):** Windows 10, Chromium 131
- **URL:** `https://saucedemo.com`
- **Severity (Серьёзность):** Major
- **Priority (Приоритет):** High
- **Статус (Status):** Open

## Предусловия (Preconditions)

- Пользователь авторизован под учётной записью `problem_user` / `secret_sauce`.
- Открыта страница каталога товаров `/inventory.html`, корзина пуста.

## Шаги воспроизведения (Steps to Reproduce)

1. Нажать кнопку **Add to cart** у товаров _Sauce Labs Bolt T-Shirt_, _Sauce Labs Fleece Jacket_ и _Test.allTheThings() T-Shirt (Red)_.
2. Нажать кнопку **Add to cart** у товаров _Sauce Labs Backpack_, _Sauce Labs Bike Light_ и _Sauce Labs Onesie_.
3. Нажать появившуюся кнопку **Remove** на карточке любого из добавленных товаров (например, _Sauce Labs Backpack_).

## Фактический результат (Actual Result)

1. У товаров _Bolt T-Shirt_, _Fleece Jacket_ и _Test.allTheThings() T-Shirt (Red)_ кнопка **Add to cart** не реагирует на нажатие: товары не добавляются в корзину, счётчик корзины не меняется.
2. У товаров _Backpack_, _Bike Light_ и _Onesie_ добавление в корзину срабатывает, однако последующее нажатие кнопки **Remove** в каталоге не удаляет товар из корзины: кнопка остаётся в состоянии **Remove**, счётчик корзины не уменьшается.

## Ожидаемый результат (Expected Result)

1. При нажатии **Add to cart** любой товар добавляется в корзину, кнопка меняет состояние на **Remove**, а счётчик на иконке корзины увеличивается на 1.
2. При нажатии **Remove** товар удаляется из корзины, кнопка возвращается в состояние **Add to cart**, а счётчик корзины уменьшается на 1 (или скрывается при 0 товаров).

## Обходной путь (Workaround)

- Удалить добавленный товар можно на странице самой корзины (`/cart.html`) нажатием кнопки **Remove**.

## Логи и доказательства (Attachments / Logs)

```text
Нерабочие кнопки Add to cart:
button[data-test="add-to-cart-sauce-labs-bolt-t-shirt"]
button[data-test="add-to-cart-sauce-labs-fleece-jacket"]
button[data-test="add-to-cart-test.allthethings()-t-shirt-(red)"]

Нерабочие кнопки Remove в каталоге:
button[data-test="remove-sauce-labs-backpack"]
button[data-test="remove-sauce-labs-bike-light"]
button[data-test="remove-sauce-labs-onesie"]
```
