# Git commit messages

Applies to every commit message you write or propose.

Width: **72 characters**, for the title and every body line.

Title (first line):

- Start with an **imperative verb** (Add, Fix, Extend, Remove, Update)
- **No articles** (a, an, the)
- **No trailing punctuation**

Body: omit it unless it really helps explain the change or its
reasoning. Detail goes there, never in the title.

```text
# ❌ BAD
Add a new implementation
Adding new implementation.
Extend the login session timeout to 30 minutes without changing the shared default

# ✅ GOOD
Add new implementation
Extend login session timeout to 30 minutes
```

# Podman over Docker

Always favour Podman (and Podman Compose) over Docker and Docker Compose,
even when Docker is installed.

- Run containers with `podman run`, not `docker run`
- Use `podman ps`, `podman exec`, `podman logs`, `podman stop`, etc. for
  commands on containers and checking their status, never the `docker`
  equivalents
- Use `podman compose` instead of `docker compose` / `docker-compose`
- Manage images, volumes, and networks with `podman`, not `docker`

Only use Docker when explicitly asked to.

# Clipboard copies

When asked to copy text to the clipboard, use `wl-copy` (wl-clipboard for
Wayland), which is installed on this machine.

Copy the text as Markdown unless the user asks for another format, such as
plain text: bullet points use `*`, headings use `#`, and so on.
