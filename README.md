Many [official Docker Sandbox base kits (v3)](https://docs.docker.com/ai/sandboxes/customize/use-kits/#published-v3-workloads) have a pretty bad shell environment. This repository contains a mixin that improves quality of life. Tested against [sbx/opencode](https://hub.docker.com/r/sbx/opencode) and [sbx/claude](https://hub.docker.com/r/sbx/claude), but should work with any base kits that's based on their Debian Docker Hardened Images.

## Improvements

- Use Bash instead of /bin/sh (Dash) as shell.
- Bash prompt:
  - Line wrapping was broken, because the prompt contains a UTF-8 character. This mixin fixes the locale settings so that Bash properly handles UTF-8 characters in prompts.
  - Shows the active Git branch.
  - Allows showing the basename of the working directory instead of the entire working directory. Opt-in by setting the kit arg `bash_prompt_pwd_basename: "true"`.
  - Ignores duplicate history entries.
- Nano:
  - Set as default editor
  - Word wrapping
  - Tab size 4 instead of 8
  - Navigation and editing: auto indenting, line numbers, smart home key
  - Interface: scroll bar, minibar with column position
  - Convenience: persisting search and file position history
- Configures `less` as default pager.
  - Fixes programs such as `apt` nagging that no pager is configured.
  - Configures this pager to interpret ANSI color codes, so that paging colored output works properly.
- `ls` shows colors and displays humanized file sizes (2K, 55M, 2G) instead of bytes.
- `htop` hides threads by default.

## Usage

Add me to your Docker Sandbox allowed sources, like this:

```bash
sbx settings set kit.allowedSources '["docker.io/","dhi.io/","github.com/FooBarWidget/"]'
```

Then in your `sbxenv.yaml`:

```yaml
kits:
  # Replace 'v1.2.0' with the latest Git tag
  - source: "git+https://github.com/FooBarWidget/docker-sandbox-shell-improvements-mixin-kit.git#ref=v1.2.0"
    args:
      bash_prompt_pwd_basename: "true" # default: "false"
```
