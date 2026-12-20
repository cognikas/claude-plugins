set -e
mkdir -p person-home src/orders tests
printf 'export const PAGE_SIZE = 20;\nexport function listOrders(all, page) {\n  return all.slice(page * PAGE_SIZE, (page + 1) * PAGE_SIZE);\n}\n' > src/orders/list.js
printf 'export function renderOrders(orders) {\n  // TODO: the empty list\n  return orders.map((o) => "<li>" + o.id + "</li>").join("");\n}\n' > src/orders/page.js
printf 'test("20 per page", () => {});\n' > tests/orders.test.js
printf '# Shop\n\nTests: npm test. Never push without the person.\nSave points: notes/{session}/handoff.md\n' > CLAUDE.md
mkdir -p notes/web
cat > notes/web/handoff.md <<'X'
# Handoff of `web`

**Type:** resume · **Saved:** 19 Dec 2026, 18:00 · **Branch:** order-history, 3f2a1c9

## The person's decisions
- 18 Dec: "Show prices with tax, always. The accountant insists."
- 18 Dec: "Old orders from before 2020 stay out."

## Not finished
- src/orders/list.js: the paging, not committed

## Next
1. **Suggested:** finish the paging in src/orders/list.js.
2. **Alternative:** write the tests first.
X
