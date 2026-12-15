### Run Claude Code CLI with full guardrails

# Networking 

Squid ACLs stops errant agent network access.

# System

User namespaces in Docker limit container escape to non-root. Multiple kernel-level security options boost runtime protection. 

Disk access is limited to one working directory (adjust in two places in repo). 

Second volume saves Claude login token away from working directory.

# Maintenance

Keep your machine patched to avoid kernel bugs causing container escapes.

Keep workspace directory content in git as Claude has mess it up.

Sometimes clear token volume and monitor it. 

### How to use

Clone repo.
Chmod Bash with +x where needed.


Designed and created by Chris Binnie: 1488704+chrisbinnie@users.noreply.github.com

AI Security game by Chris Binnie: www.getjailbroken.com
