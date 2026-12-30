# NuxLuma for PHPNuxBill

NuxLuma is an independently maintained community theme for PHPNuxBill, built with the open-source Tabler v1.8.5 / Bootstrap 5 UI. It is not an official Tabler or PHPNuxBill product.

- 159 PHPNuxBill Smarty templates (admin, customer, layouts, print/error pages, pagination and widgets).
- Vendored official Tabler CSS and JavaScript, plus Summernote 0.9.1 Bootstrap 5; npm tarballs verified with published SHA-512 integrity. Licenses in assets.
- PHPNuxBill backend and plugin business logic unchanged. Existing legacy class names/data attributes may remain as stable hooks, with Tabler classes added and JS adapting dynamically loaded plugin fragments; no AdminLTE or Bootstrap 3 CSS/JS is loaded by this theme.
- Responsive navigation, local dark/light mode (initially follows OS), shared design tokens and compatibility for Bootstrap modal/tabs/tooltips and custom plugin styles.
- AdminLTE assets remain in the other theme folders and default UI, by design.

## Installation
Upload `NuxLuma-1.0.0-Installer.zip` with the built-in Plugin Manager, or copy the entire NuxLuma folder into `ui/themes/NuxLuma`. In PHPNuxBill choose NuxLuma under General Settings, then reload. The native installer requires its prerequisite folders to be writable by the web/PHP process; do not make them world-writable. Existing `ui_custom` overrides take priority; neither settings nor live server have been changed as part of this local build.

## Validation
159/159 Smarty templates compiled with no errors. Static comparison confirmed original form actions, field names, CSRF fields and menu hook references retained. Edge/Playwright rendered a desktop admin dashboard and customers list, mobile customer shell and login, actual GenieACS My WiFi template (demo modem) and Customer Billing agents template; no uncaught page errors or outer horizontal overflow in those fixtures. Desktop dark toggle, responsive menu, legacy plugin modal open/close, WiFi show/hide password and reboot confirmation (not submitted) checked. Data is synthetic. Actual billing/payment, OLT/MikroTik, all plugin-specific actions and live databases are not verified end-to-end; test on a separate development instance before enabling in production.

To roll back, select a different installed theme. The previous Tabler-based private theme remains separate; NuxLuma does not overwrite it or the default `ui/ui` assets.

## Revision 2
Native Tabler Icons 3.61.0, locally hosted font files and license. All original field names, form actions, CSRF fields and menu hooks preserved. Customer identity/service columns consolidated for desktop readability; phone, mail and map icons are distinct, and all management actions have gaps. Select2 bootstrap AJAX field now has working border/caret, and existing AJAX initialization is not overwritten. Activity log toolbar aligned. Community banner moved beneath the content and bounded. Native chart colors and collapse controls. Icons use native actual font glyphs, not generic circles.

All 159 templates compiled again. Ten isolated browser checks passed at 1280px and 390px (dashboard including charts, customers, recharge with mock AJAX result selected, logs, community, WiFi, billing, login). Desktop customer table fits its 950px container; on phones only the table itself scrolls. No uncaught page errors or outer viewport horizontal overflow. No live payment, cleanup, modem access, reboot, or server configuration changes were made.

Revision 2 final: General Settings has 19 accessible collapse buttons/chevrons and four separate right-aligned notification test links. No nested anchors and no notification sent. Desktop and mobile settings fixture tests pass; total twelve browser checks, all 159 templates compile.

## Revision 3
The navigation is styled in the initial HTML/CSS (also for plugin-injected menu entries), with scoped early icon initialization; no dependency on DOMContentLoaded for visible navigation layout. A simulated plugin script delayed by 1.8s confirmed the dynamic menu item's height (45px), width (239px), color and flex layout were identical before and after page completion. This is an isolated browser test, not a measured production network response.

Customer dashboard widgets fit available columns, and package action buttons use a padded footer separate from the table. Recharge-a-friend controls have spacing. The literal missing-widget error is not exposed to customers; the underlying configured missing widget remains an administrator issue. Customer detail uses a 64px avatar, compact account fields and active-package section above grouped order/activation histories. Plan filters wrap into labeled grid rows; all existing plan fields and edit/delete links remain in grouped table columns. The admin dashboard uses real statistic cards, bar/area/donut charts, status tiles and activity list.

159 Smarty templates compiled; no missing original form actions, field names, CSRF fields or menu hooks; 21 page/viewport checks and slow navigation test passed. Final plan tables separately retested at desktop and mobile, all desktop actions fit. No production settings, payments, modem, or customer data changed.

## Revision 4
Native Tabler list toolbars, responsive filter fields and tables, pagination, subscription and bandwidth lists, administrator list, reports with compact multiselects, bulk message history with local DataTables 1.11.3 Bootstrap 5 integration, plugin manager, installed device cards, customer profile and pricing cards, payment and activation histories. The admin search uses a native Tabler modal with keyboard focus, debounce, readable result list and existing search route. Connection badges use the actual returned online/offline/check-failed status separate from the package label. Unset dates display a dash, without changing records.
159 templates compiled; 19 new page/viewport checks and 21 previous regression checks plus slow navigation, two search checks and two connection-label checks passed with local synthetic fixtures. No production server, router, billing records, purchases or device settings changed.

## Revision 5
Message Log uses native Tabler list rows with accessible expandable details; search and retention controls align, text and gateway responses wrap and are displayed as escaped text. Bulk messaging Testing switch has its own padded panel and label; original unchecked default and request behavior preserved. Scoped theme CSS separates System Tools access buttons, Restart disclosure and cron form, without changing the plugin itself.
159 templates compile. Nine focused checks pass on desktop and mobile, including light/dark message logs, long content wrapping and escaping, empty state, testing toggle and restart disclosure without submitting any action, and activity-log regression.

## Revision 6
Native Tabler account dropdown for customer and admin: compact avatar with fallback icon, wrapping identity details, aligned vertical password/account/logout actions, original routes and balance preference preserved. 159 templates compile. Seven dropdown checks pass, covering desktop, 390px and 320px, dark mode, action alignment, existing links, keyboard dismissal and visible mobile avatar. No account changes or live logouts.

### Network Map r12 integration
Native theme tokens now style the Network Map navigation, status strip, filters, map controls, customer/ODP popups, optical telemetry, monitoring, and notification panels in light and dark modes. Network status, optical thresholds, map tiles, and backbone colors remain unchanged. Install Network Map r12 or r13 separately; r13 fixes search popup positioning across themes.

### ODP search repair
Closed and escaped the legacy ODP search input value so HTML cannot be displayed as search text and the Search button works correctly.

## Revision 9 (plugin UI compatibility)

Preserves native PHPNuxBill menu hooks and Settings nesting for Backup PHPNuxBill 1.1.2 and System Info 1.2.0. No redundant System Tools menu is added. HPN UI 1.0 plugin surfaces, accent, focus and System Info Overview/Tools use theme-native colors; removed unused legacy System Tools styling. Network Map 17.2.0 access filters, access legend, manual path/backup labels and directory workspace use native theme surfaces in both modes. Map markers, connection status, optical severity, route actions and permissions are unchanged. Theme-only update; install plugins separately.

Network Map mobile summary uses two columns so labels remain legible; selected workspace mode uses theme-native contrasting foreground and background. No data or route changes.

## Revision 10 — native horizontal preview alignment
Based on the official Tabler preview (https://tabler.io/admin-template/preview) and page layout documentation (https://docs.tabler.io/ui/layout/page-layouts). Native two-row header with brand/actions above a horizontal navbar, responsive collapse on phones, centered container-xl, and grouped menus from existing core hook slots. All prior route links and access guards remain; Backup and System Info each appear once under Settings, with no separate System Tools. No hard-coded plugin slug list or theme-specific plugin dependency.
Dashboard retains configured PHPNuxBill widget position/role scopes. Welcome card shows actual today/month income and existing reports; total customers and active ratio use existing widget variables (no invented growth figures). Existing chart widgets and controls remain. All assets local; bundled Tabler version unchanged. Production not modified.
R10 verification gate: tests/tabler_horizontal_fixture.php and tests/tabler_horizontal_browser.mjs (after theme_plugin_compatibility.php generates shell fixtures and admin_workflow_fixture.php renders dummy System Info). Native 2-row navbar preserves exact registered route links and role-filtered plugin hooks; collapsed mobile menu does not split text. Desktop horizontal navigation intentionally replaces the previous vertical sidebar.

Verification: 159 Tabler templates (954 across all themes) compiled, 7 synthetic controller/widget checks and 104 isolated browser checks across 1366/390px light/dark passed. Actual dashboard chart widgets, role-filtered navigation, mobile collapse, Settings/Plugins dropdowns, customer shell, Network Map and System Info Tools were exercised. No real data, production or device operations.

## Revision 11 - Dashboard composition
Native Tabler overview uses a local SVG illustration, real billing metrics and the active-customer gauge. A conventional mixed built-in analytics row groups configured status widgets, a pair of equal-width charts, then operational/detail cards. Widget enablement and configured row membership are respected; custom widget rows, single-column structures and restricted roles retain their existing position layout. No extra backend queries, fake growth, or changes to widget configuration, payment, router or core. Compact chart controls and native dark-mode styling, browser cache version 11.

R11 verification: 22 fixture checks, 954 template compilations across six theme variants (159 Tabler), 120 isolated browser checks on 1366/390 px light/dark; plugin sidebar regression passed. Enabled widget uniqueness, disabled/custom fallback, stale/unknown cron states, charts collapse/reopen, admin/customer navigation and Map/System Info checked. No production changes.

## Revision 12 - Horizontal dropdown alignment
Restricts the override of Tabler's centered navbar link rule to dropdown list rows. Icons and text share a consistent start-aligned column, with text-only entries reserved an icon gutter where applicable. Submenu indentation, trailing arrows, menu width, route hooks, role filtering, keyboard interaction and mobile collapse remain unchanged. Cache version 12.

Validation R12: 954 template compilations, 22 fixture checks and 164 browser checks passed. All six horizontal dropdown groups share a common label column at 1366 and 390px in light/dark, Customers nested menu expands, plugin and Settings permissions/uniqueness retained. Local dummy data only; no production operations.

## NuxLuma 1.0.0 (revision 13)
New independent public-facing name and installation folder, revised footer credits and license notices; UI layout, functionality, and upstream asset filenames retained. See NOTICE.md. No production configuration or core files changed.
