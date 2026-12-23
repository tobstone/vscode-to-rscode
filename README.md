# vscode-to-rscode

A tiny macOS app that opens `vscode://` links in [RSCode](https://github.com/rokartur/rscode).

RSCode only handles its own `rscode://` scheme, so pointing `vscode://` at it with `duti` does nothing. This app registers for `vscode://`, rewrites the link to `rscode://` and opens it in RSCode (bundle id `com.rokartur.rscode`). Example: `vscode://vscode.git/clone?url=…` becomes `rscode://vscode.git/clone?url=…`.

## Install

Requires [duti](https://github.com/moretension/duti) (`brew install duti`).

```sh
./install.sh
```

This builds `~/Applications/VSCode-to-RSCode.app` (override with `APP=/path/To.app ./install.sh`), signs it ad hoc, registers it with LaunchServices and sets it as the default `vscode://` handler.

Test:

```sh
open 'vscode://file/tmp'
```

## Uninstall

```sh
rm -rf ~/Applications/VSCode-to-RSCode.app
```

Then set another `vscode://` handler, for example `duti -s com.microsoft.VSCode vscode`.
