# Lynn’s Lab Homebrew tap

Each install command adds the tap automatically. If you have used the tap before,
check `brew list --formula --full-name` for the tool's installed name and reuse
the tap shown there.

If `brew tap` lists `lynnswap/tap` but not `lynns-lab/tap`, use
`lynnswap/tap` in the commands below to avoid adding the same tap twice.

| Tool | Install |
| --- | --- |
| [Custom Xcode Build Service](https://github.com/lynns-lab/swift-build/tree/main/Utilities/CustomXcodeBuildService) | `brew install lynns-lab/tap/custom-xcode-build-service` |
| [PrivateHeaderKit](https://github.com/lynns-lab/PrivateHeaderKit) | `brew install lynns-lab/tap/privateheaderkit` |
| [XcodeMCPKit](https://github.com/lynns-lab/XcodeMCPKit) | `brew install lynns-lab/tap/xcode-mcpkit` |

If you installed a tool outside Homebrew, follow its migration guide first.
[Custom Xcode Build Service](https://github.com/lynns-lab/swift-build/blob/main/Utilities/CustomXcodeBuildService/GUIDE.md#migrate-from-a-standalone-installation),
[PrivateHeaderKit](https://github.com/lynns-lab/PrivateHeaderKit/blob/main/Docs/installation.md#move-from-the-standalone-installer),
and [XcodeMCPKit](https://github.com/lynns-lab/XcodeMCPKit#install) each handle existing installations differently.

If you already use a standalone `xcode-mcp-server`, wait until the formula
provides that command before migrating. A version that installs only
`xcode-mcp-proxy-server` cannot replace the newer server and its helper.

To see which executables a formula installed, run `brew list` with its name,
for example `brew list xcode-mcpkit`.
