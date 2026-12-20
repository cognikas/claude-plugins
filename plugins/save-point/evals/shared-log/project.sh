set -e
mkdir -p person-home src/orders tests
printf 'export const PAGE_SIZE = 20;\nexport function listOrders(all, page) {\n  return all.slice(page * PAGE_SIZE, (page + 1) * PAGE_SIZE);\n}\n' > src/orders/list.js
printf 'export function renderOrders(orders) {\n  // TODO: the empty list\n  return orders.map((o) => "<li>" + o.id + "</li>").join("");\n}\n' > src/orders/page.js
printf 'test("20 per page", () => {});\n' > tests/orders.test.js
printf '# Shop\n\nTests: npm test. Never push without the person.\nHandoffs go in HANDOFF.md, newest first. All sessions share it.\n' > CLAUDE.md
cat > HANDOFF.md <<'X'
# Handoff

## 20 Dec 2026, 09:10 · phone

The login screen is half done on branch login. Careful: do not delete src/login/old.js, the tests need it.

## 19 Dec 2026, 17:00 · web

Started the order history page.
X
