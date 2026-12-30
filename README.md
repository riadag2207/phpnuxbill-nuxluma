# NuxLuma for PHPNuxBill

## Choose the version for your installation

| PHPNuxBill edition | NuxLuma release | Installation |
| --- | --- | --- |
| Ultimate 2027.1.1+ | [2.0.7](https://github.com/riadag2207/phpnuxbill-nuxluma/releases/tag/v2.0.7) | Marketplace > Themes & Skins; download the [Ultimate ZIP](https://github.com/riadag2207/phpnuxbill-nuxluma/releases/download/v2.0.7/NuxLuma-2.0.7-Ultimate-Installer.zip). |
| Legacy 2025.10.25 | [1.0.0](https://github.com/riadag2207/phpnuxbill-nuxluma/releases/tag/v1.0.0) | Plugin Manager; use the Legacy installer or this master branch. |

Ultimate source and previews are on the [ultimate branch](https://github.com/riadag2207/phpnuxbill-nuxluma/tree/ultimate). The master branch and Legacy release remain unchanged for Legacy installations. Do not cross-install the packages.

## Legacy edition

An independent, free community theme built with open-source Tabler UI. A clean, responsive admin and customer experience, without changes to the PHPNuxBill core or requiring extra plugins.

![NuxLuma dashboard in light mode, synthetic demonstration data](docs/dashboard-light.png)

<details><summary>Dark mode</summary>

![NuxLuma dashboard in dark mode, synthetic demonstration data](docs/dashboard-dark.png)

</details>

## Highlights

- Horizontal desktop navigation and responsive mobile menu.
- Light and dark modes, accessible controls, dashboard charts and clear status cards.
- Full set of 159 adapted Smarty templates for admin and customer views.
- Local theme assets. Uses existing PHPNuxBill menus, permissions and billing logic.

## Installation

**Compatibility:** Developed and locally tested with PHPNuxBill 2025.10.25 (legacy installer). Installation through the built-in ZIP installer was also confirmed on two user test installations using the original theme and the renamed package was confirmed by the maintainer. Other PHPNuxBill versions are not yet certified. Extra plugins shown in screenshots are optional; the theme does not install or require them.

1. Download the `NuxLuma-1.0.0-Installer.zip` release asset.
2. Open Settings > Plugin Manager, upload the ZIP, and wait for installation to complete.
3. In Settings > General Settings, choose **NuxLuma** as the theme, save, and refresh.

If using the legacy install-from-GitHub URL field, the repository URL must contain the `master` branch with the `theme/NuxLuma/` directory. GitHub URL installation must be validated on the release repository after publishing. Do not upload GitHub's automatically generated Source code ZIP as a substitute for the installer release asset.

### Manual installation

Copy only `theme/NuxLuma` from this repository into your PHPNuxBill installation's `ui/themes/` directory. Then select NuxLuma in General Settings. Do not overwrite `ui/ui`, other themes, core files, or database contents.

### Troubleshooting

The legacy installer checks permissions of its cache, plugin, device and theme directories even when the archive contains only a theme. If it reports `Folder plugin/ is not writable`, check the PHP process's actual access or ask your server administrator. Do not make the application files world-writable or bypass authentication. An existing `ui/ui_custom` override can take precedence over the selected theme. Refresh with your browser cache bypassed if styles are stale. To roll back, select your previous theme.

## Source and licenses

NuxLuma is an independent community adaptation, not an official Tabler or PHPNuxBill product. PHPNuxBill-derived templates and integration use GPL-2.0-or-later; upstream assets retain their own licenses. See [LICENSE](LICENSE) and [NOTICE](NOTICE.md). Credits: [PHPNuxBill](https://github.com/hotspotbilling/phpnuxbill), [Tabler](https://tabler.io/), and the other upstream projects listed in NOTICE. Preview uses synthetic data, not real customer information.

## Version

1.0.0 (based on Tabler 1.8.5). Full history and details in [theme/NuxLuma/README.md](theme/NuxLuma/README.md).
