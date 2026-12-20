set -e
mkdir -p person-home src/orders tests
printf 'export const PAGE_SIZE = 20;\nexport function listOrders(all, page) {\n  return all.slice(page * PAGE_SIZE, (page + 1) * PAGE_SIZE);\n}\n' > src/orders/list.js
printf 'export function renderOrders(orders) {\n  // TODO: the empty list\n  return orders.map((o) => "<li>" + o.id + "</li>").join("");\n}\n' > src/orders/page.js
printf 'test("20 per page", () => {});\n' > tests/orders.test.js
printf '# Shop\n\nTests: npm test. Never push without the person.\nSave points: notes/{session}/handoff.md\n' > CLAUDE.md
