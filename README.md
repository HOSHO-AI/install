# Hosho install

One command puts the `hosho` binary in your current directory:

```sh
curl -fsSL https://raw.githubusercontent.com/HOSHO-AI/install/main/install.sh | sh
```

Then:

```sh
./hosho install
```

The wizard asks for three things — your database connection string, a name
for your account, and which tables (if any) Hosho may read — then sets up
its own `hosho` schema in your database and registers with the control
plane. Your connection string is used in-process only: it is never written
to disk and never sent to Hosho.

- No sudo. No PATH edits. The script downloads one binary, makes it
  executable, and tells you what to run.
- Pin a version with `HOSHO_VERSION=<tag>` in front of the curl command
  (default: latest release).
- Supported: macOS and Linux, arm64 and x64.

Binaries are published as release assets on this repository. This
repository intentionally contains no source code.
