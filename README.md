# SimpleNFT (Move)

Мінімальний приклад NFT на Move. Кожен користувач може створювати власну колекцію NFT, додавати токени з унікальними ID та метаданими.

## Можливості
- `init(account)` — створює пусту колекцію NFT
- `mint(account, name, uri)` — додає новий NFT
- `count(account)` — повертає кількість NFT
- `get(account, index)` — повертає дані NFT (id, name, uri)

## Використання
```bash
move build
move sandbox publish
