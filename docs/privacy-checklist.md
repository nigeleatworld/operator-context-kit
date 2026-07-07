# Privacy Checklist

Run this before making any memory-derived repo public.

## Never Publish

- API keys and credentials
- `.env` files
- client names, unless explicitly public
- raw client data
- private family or personal details
- private file paths that reveal sensitive structure
- screenshots containing inboxes, chats, keys, tokens, customer data, or financial data

## Check Before Launch

Search the working tree (case-insensitive; expect hits on sanitized example names, read each one):

```bash
git grep -inE "api[_-]?key|secret|token|password|bearer|cookie|client|private"
find . -name ".env" -o -name "*.session" -o -name "*.db"
```

Search for your own identifiers; agents leak these into examples without noticing:

```bash
git grep -in "YOUR_REAL_NAME\|your@email.com\|your-github-username"
```

**Check Git history, not just the working tree.** A secret deleted in a later commit is still published:

```bash
git log --all -p | grep -inE "api[_-]?key|secret|token|password|bearer" | head -20
```

If history is dirty, do not scrub it; publish from a fresh repo with a clean initial commit instead.

## Sanitization Pattern

Use concrete but fictional names:

- `client-alpha`, not a real client name
- `main-product`, not a stealth product
- `~/agent-memory`, not a private local path
- `YOURNAME`, not an email address

## Public Export Rule

The public repo should explain the pattern. It should not contain your real operating memory. If unsure whether something is sensitive, treat it as sensitive.
