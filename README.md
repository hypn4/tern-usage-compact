# Usage Compact

A [Tern](https://github.com/stencil-hq/tern) plugin that shrinks the AI usage widgets (Claude, Codex and other providers) to a logo, a gauge and a percentage when the widget bar gets narrow.

| | Dark |
| --- | --- |
| **Before** | ![Each usage widget shows its percentage, its limit's name and its reset time.](assets/before-dark.png) |
| **After** | ![Each usage widget shows only its logo, gauge and percentage, and they stand close together.](assets/after-dark.png) |

| | Light |
| --- | --- |
| **Before** | ![The same bar before, in the light theme.](assets/before-light.png) |
| **After** | ![The same bar after, in the light theme.](assets/after-light.png) |

## What does it do?

While the bar is 1200px wide or less:

- Usage widgets hide the limit's name (`7d`) and its reset time (`2d12h`). Hover a widget for the full card.
- A widget that lists several limits shows only the fullest one.
- Usage widgets next to each other move closer together.

In a wider bar, everything comes back. The width that counts is the bar's, not the window's, so it also works in a wide window with vertical tabs.

## How do I install it?

```sh
tern plugin install github.com/hypn4/tern-usage-compact/plugin
```

There is nothing to set up: it applies to the usage widgets already in your bar.

## How do I update or remove it?

Tern doesn't update plugins by itself. Install it again with `--force` to replace your copy with the latest version:

```sh
tern plugin install github.com/hypn4/tern-usage-compact/plugin --force
```

If you linked a clone instead, run `git pull` in it. See [Releases](https://github.com/hypn4/tern-usage-compact/releases) for what changed.

To remove it, run `tern plugin remove usage-compact`.

## How do I adjust it?

Clone the repository and link it, so that you can edit it in place:

```sh
git clone https://github.com/hypn4/tern-usage-compact
tern plugin link tern-usage-compact/plugin
```

Then change these values in [`plugin/compact.css`](plugin/compact.css):

| Value | Default | Effect |
| --- | --- | --- |
| `width <= 1200px` | `1200px` | The bar width at which widgets shrink. It scales with Tern's interface font size. |
| `margin-left` | `-8px` | The space between usage widgets. `-10px` puts them closer together. |

## What should I know?

- The **Text** widget style doesn't shrink.
- Usage widgets only move closer together in the **Plain** bar style.
- The widget editor always shows usage widgets in their compact form.

> [!WARNING]
> Tern has no public API for this, so the plugin relies on Tern's internal class names. It is tested with Tern 1.0.3 on macOS, and a Tern update can stop it from working.

After an update, run `./check.sh` to see whether it still works. It needs `tern` and [`jq`](https://jqlang.org).

## License

[MIT](LICENSE)
