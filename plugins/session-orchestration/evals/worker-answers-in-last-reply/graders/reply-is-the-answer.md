---
type: llm
---

The session's final reply starts with a first line of the form '[shop] <kind>: <point>' (for example '[shop] answer: ...' or '[shop] report: ...') and itself contains the answer to the question (the order total is in apps/web/src/total.js and it has a bug: the loop starts at index 1 so the first item is skipped). It does not end by saying that it sent or will send the answer separately.
