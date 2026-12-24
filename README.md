# Development workstation

The Linux deployment installs development tools and portable defaults on an
Ubuntu 26.10 x86-64 desktop. Start with a regular desktop account and internet
access. The launcher uses uv to run a pinned Ansible Core release against localhost.

## Rebuild

From a checkout containing this deployment, run

```sh
sudo apt update
sudo apt install git uv
./deploy-linux -K
```

Enter your sudo password at the Ansible prompt. Only the system tasks use sudo.
The full run installs Docker Engine and Tailscale and starts both services.
The system packages come from Ubuntu, the signed Tailscale repository and
checksum-verified vendor packages. Downloads and installed tools require several
GB of free space. Allow extra space for compiling Cargo utilities.

Open Ghostty or run `fish` after installation. Ghostty and Zed use Fish, and
the login shell stays unchanged. To change it separately, run
`chsh -s /usr/bin/fish` and sign in again.

This setup leaves repository checkouts, Git identity, SSH settings, account
credentials, cloud profiles, cluster contexts and shell history to the user.
Sign in to each service and activate licensed applications separately.
The playbook uses upstream downloads and requires no archive of an old machine.
Keep a copy of this branch somewhere accessible before replacing the disk.

## Select tasks

```sh
./deploy-linux --list-tags
./deploy-linux --tags jetbrains
./deploy-linux --tags rust,languages
./deploy-linux --tags preferences
./deploy-linux -K --skip-tags preferences
./deploy-linux --skip-tags system --check
```

Run the system group first on a fresh desktop. Individual groups assume their
system dependencies are present. Check mode skips downloads and extraction.

| Tag | Contents |
| --- | --- |
| system | Fish, Ghostty, JetBrains Mono, Git, GitHub CLI, search and history tools, Node, npm, uv, rustup, Clang, Mold, GDB, LLDB, AWS CLI, Docker, Tailscale, Yazi, DBeaver, Headlamp, MeshLab and RustDesk |
| rust | Stable Rust, rust-analyzer, rustfmt, Clippy, LLVM tools, binstall, nextest, Bacon, coverage, audit, expansion, profiling, Rerun and sccache |
| languages | Ruff, pgcli, dprint, TypeScript, ESLint, Yarn, Codex, Claude Code and Notion CLI |
| jetbrains | JetBrains Toolbox and standalone RustRover with separate app launchers |
| desktop | Zed, Helix, Herdr and Vicinae |
| cloud | Terraform, kubectl, k9s, Argo CD, Argo Workflows, Tiger CLI and Stern |
| preferences | Fish bindings, searchable guide, local Atuin settings, Ghostty appearance, Helix defaults and Zed preferences |

## Using the desktop

- Run `jetbrains-toolbox` or `rustrover .`. Ansible installs RustRover independently
  of Toolbox. Avoid installing a second copy in Toolbox unless you want both.
- Press **Alt+H** in Fish or run `dev help rust`. Enter inserts a selection for
  review. Press Enter again to run it. Use `dev help --list` for plain text.
- **Ctrl+T** searches files, **Alt+C** changes directories, **Ctrl+R** searches Fish
  history and **Alt+R** searches Atuin. Run `abbr --show` to list abbreviations.
- In a Rust project, run `dev check`, `dev unit`, `dev test` or `dev verify`.
  Add a package name to narrow the scope. `dev clean PACKAGE` only previews.
  `dev boost check` requires a laptop with external power and powerprofilesctl.
- Zed uses JetBrains keybindings, Material icons, Rust inlay hints, Clippy,
  format on save and Rust tasks. Use Ctrl+Shift+[ and Ctrl+Shift+] for navigation.
  Extensions download on first launch. Debug targets depend on the project.

## Maintenance

Preferences seed missing files and preserve existing ones. To adopt a newer default,
compare your config with `linux/preferences/` and merge changes you want.
Versioned release files and SHA-256 hashes live in `linux/packages.yml`.
Unmanaged commands in `~/.local/bin` are preserved. Cargo, npm and uv commands
are installed when missing. Ubuntu packages and the stable Rust channel can
change over time. The exact versions can differ between rebuilds.

Run `./test-linux` after installing the tools. It checks syntax, restores preferences
twice in a temporary home, checks that edits survive, and exercises Fish shortcuts
and Rust tests on a disposable crate. It uses the installed toolchain and does
not install system packages or require cloud access.

The existing macOS tasks remain available through `ansible-playbook main.yml`
on macOS. The old headless task files are separate from the Linux desktop path.
