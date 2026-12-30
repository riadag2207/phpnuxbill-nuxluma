<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{$_title} - {$_c['CompanyName']}</title>
    <link rel="icon" href="{$_favicon|escape}" />
<link rel="apple-touch-icon" href="{$_apple_touch_icon|escape}" />
<link rel="manifest" href="{$_manifest_admin|escape}" />
{include file="theme-color.tpl"}
{include file="sw-register.tpl"}

    <script>
        var appUrl = '{$app_url}';
    </script>

    <link rel="stylesheet" href="{$app_url}/ui/ui/styles/sweetalert2.min.css" />

    <script src="{$app_url}/ui/ui/scripts/sweetalert2.all.min.js"></script>
    <script src="{$app_url}/ui/ui/scripts/chart.min.js"></script>
    <style>

    </style>
    

<link rel="stylesheet" href="{$_theme|escape}/assets/tabler.min.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui/fonts/font-awesome/css/font-awesome.min.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui/fonts/ionicons/css/ionicons.min.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui/styles/select2.min.css">
    <link rel="stylesheet" href="{$_theme|escape}/assets/summernote-bs5.min.css">
    <link rel="stylesheet" href="{$_theme|escape}/assets/icons/tabler-icons.min.css">
    <link rel="stylesheet" href="{$_theme|escape}/assets/portal.css?v=2.0.3">
    <link rel="stylesheet" href="{$_theme|escape}/assets/ultimate-components.css?v=2.0.5">
    <link rel="stylesheet" href="{$app_url}/ui/ui/styles/fontawesome.css">
    <link rel="stylesheet" href="{$_theme|escape}/assets/motion.css?v=1">
    <link rel="stylesheet" href="{$_theme|escape}/assets/network-map.css?v=17.2">
    <link rel="stylesheet" href="{$_theme|escape}/assets/marketplace.css?v=2.0.7">
    <link rel="stylesheet" href="{$_theme|escape}/assets/dashboard-ultimate.css?v=2.0.2">
    {if $nuxClassicDashboard|default:false}<link rel="stylesheet" href="{$_theme|escape}/assets/dashboard-classic.css?v=2.0.6">{/if}
    <script src="{$app_url}/ui/ui/scripts/jquery.min.js"></script>
    <script src="{$_theme|escape}/assets/tabler.min.js"></script>
    <script src="{$_theme|escape}/assets/portal.js?v=11"></script>
    <script src="{$_theme|escape}/assets/motion.js?v=1" defer></script>
{if isset($xheader)}
    {$xheader}
    {/if}
</head>

<body class="nux-tabler nux-admin nux-horizontal-shell">
<div class="page">
      <header class="navbar navbar-expand-md d-print-none nux-topbar">
        <div class="container-xl nux-top-container">
          <button class="btn btn-icon btn-ghost-secondary d-lg-none nux-horizontal-toggler" id="nuxSidebarToggle" type="button" data-bs-toggle="collapse" data-bs-target="#sidebar-menu" aria-controls="sidebar-menu" aria-expanded="false" aria-label="{Lang::T('Menu')}"><i class="ti ti-menu-2" aria-hidden="true"></i></button><a class="navbar-brand nux-horizontal-brand" href="{Text::url('dashboard')}"><span class="nux-brand-mark"><i class="ti ti-wifi" aria-hidden="true"></i></span><span>{$_c['CompanyName']|escape:'html'}</span></a>
          <ul class="navbar-nav flex-row align-items-center ms-auto nux-actions">
                        <li class="nav-item">
                            <button id="openSearch" type="button" class="search" data-bs-toggle="modal" data-bs-target="#searchOverlay" aria-label="{Lang::T('Search customers, routers, plans...')}" title="{Lang::T('Search customers, routers, plans...')}"><i class="ti ti-search" aria-hidden="true"></i></button>
                        </li>
                        <div id="searchOverlay" class="modal modal-blur fade nux-search-modal" tabindex="-1" aria-labelledby="nux-search-title" aria-hidden="true">
                            <div class="modal-dialog modal-lg modal-dialog-scrollable" role="document">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h3 id="nux-search-title" class="modal-title">{Lang::T('Search customers, routers, plans...')}</h3>
                                        <button type="button" id="closeSearch" class="btn-close" data-bs-dismiss="modal" aria-label="{Lang::T('Close')}"></button>
                                    </div>
                                    <div class="modal-body">
                                        <div class="input-icon">
                                            <span class="input-icon-addon"><i class="ti ti-search" aria-hidden="true"></i></span>
                                            <input type="search" id="searchTerm" class="form-control" placeholder="{Lang::T('Search customers, routers, plans...')}" aria-label="{Lang::T('Search customers, routers, plans...')}" autocomplete="off">
                                        </div>
                                        <div id="searchResults" class="nux-search-results" aria-live="polite" data-empty="{Lang::T('No users found.')}" data-hint="{Lang::T('Please enter a search term.')}" data-error="{Lang::T('Unable to load results')}"></div>
                                    </div>
                                    <div class="modal-footer"><button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">{Lang::T('Cancel')}</button></div>
                                </div>
                            </div>
                        </div>
                        <li>
                            <a class="nav-link toggle-container" role="button" aria-label="{Lang::T('Toggle color mode')}" href="#">
                                <i class="toggle-icon" id="toggleIcon">🌜</i>
                            </a>
                        </li>
                        {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}<li class="nav-item"><a class="nav-link" href="{Text::url('settings/notifications')}" title="{Lang::T('Notifications')}" aria-label="{Lang::T('Notifications')}"><i class="ti ti-bell" aria-hidden="true"></i></a></li>{/if}
{include file="admin/lang-switch.tpl" ls_size=20 ls_wrap=false}
<li class="nav-item dropdown user user-menu nux-account-menu">
                            <a href="#" class="nav-link dropdown-toggle nux-account-trigger" data-bs-toggle="dropdown" aria-expanded="false" aria-label="{Lang::T('My Account')}">
                                <span class="avatar avatar-sm nux-account-avatar" aria-hidden="true"><i class="ti ti-user"></i>{if $_admin['photo']|default:'' ne ''}<img src="{$app_url|escape}/{$UPLOAD_PATH|escape}{$_admin['photo']|escape}.thumb.jpg" alt="" onerror="this.hidden=true">{/if}</span>
                                <span class="nux-account-trigger-name">{$_admin['fullname']|escape:'html'}</span>
                            </a>
                            <div class="dropdown-menu dropdown-menu-end nux-account-dropdown">
                                <div class="nux-account-heading">
                                    <span class="avatar avatar-md nux-account-avatar" aria-hidden="true"><i class="ti ti-user"></i>{if $_admin['photo']|default:'' ne ''}<img src="{$app_url|escape}/{$UPLOAD_PATH|escape}{$_admin['photo']|escape}.thumb.jpg" alt="" onerror="this.hidden=true">{/if}</span>
                                    <div class="nux-account-identity">
                                        <div class="fw-semibold">{$_admin['fullname']|escape:'html'}</div>
                                        <small>{Lang::T($_admin['user_type'])|escape:'html'}</small>
                                    </div>
                                </div>
                                <div class="dropdown-divider"></div>
                                <a class="dropdown-item nux-account-item" href="{Text::url('settings/change-password')}"><i class="ti ti-lock" aria-hidden="true"></i><span>{Lang::T('Change Password')}</span></a>
                                <a class="dropdown-item nux-account-item" href="{Text::url('settings/users-view/', $_admin['id'])}"><i class="ti ti-user-circle" aria-hidden="true"></i><span>{Lang::T('My Account')}</span></a>
                                <div class="dropdown-divider"></div>
                                <a class="dropdown-item nux-account-item nux-account-logout" href="{Text::url('logout')}"><i class="ti ti-logout" aria-hidden="true"></i><span>{Lang::T('Logout')}</span></a>
                            </div>
                        </li>
                    </ul>
        </div>
      </header>
<header class="navbar-expand-lg d-print-none nux-nav-row">
 <div class="collapse navbar-collapse" id="sidebar-menu">
  <nav class="navbar nux-horizontal-nav" aria-label="{Lang::T('Menu')}">
   <div class="container-xl"><ul class="navbar-nav nux-navigation">
                    <li {if $_system_menu eq 'dashboard' }class="active" {/if}>
                        <a class="nav-link" href="{Text::url('dashboard')}">
                            <i class="ion ion-monitor ti ti-dashboard"></i>
                            <span>{Lang::T('Dashboard')}</span>
                        </a>
                    </li>
                    {if isset($_MENU_AFTER_DASHBOARD) && $_MENU_AFTER_DASHBOARD|trim != ''}
<li class="nav-item dropdown nux-nav-group">
 <button type="button" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" data-bs-auto-close="outside" aria-expanded="false"><span class="nav-link-icon"><i class="ti ti-apps" aria-hidden="true"></i></span><span class="nav-link-title">{if $_c['language'] eq 'indonesia'}Plugin{else}Plugins{/if}</span></button>
 <div class="dropdown-menu"><ul class="nux-group-list list-unstyled m-0">{$_MENU_AFTER_DASHBOARD}
</ul></div>
</li>{/if}
<li class="nav-item dropdown nux-nav-group">
 <button type="button" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" data-bs-auto-close="outside" aria-expanded="false"><span class="nav-link-icon"><i class="ti ti-users" aria-hidden="true"></i></span><span class="nav-link-title">{Lang::T('Customers')}</span></button>
 <div class="dropdown-menu"><ul class="nux-group-list list-unstyled m-0">                    <li {if $_system_menu eq 'customers' }class="active" {/if}>
                        <a class="nav-link" href="{Text::url('customers')}">
                            <i class="fa fa-user ti ti-users"></i>
                            <span>{Lang::T('Customer')}</span>
                        </a>
                    </li>
                    {$_MENU_AFTER_CUSTOMERS}
                    {if !in_array($_admin['user_type'],['Report'])}
                    <li class="{if $_routes[0] eq 'plan' || $_routes[0] eq 'coupons'}active{/if} treeview">
                        <a class="nav-link" href="#">
                            <i class="fa fa-ticket ti ti-ticket"></i> <span>{Lang::T('Services')}</span>
                            <span class="pull-right-container">
                                <i class="fa fa-angle-left pull-right float-end ti ti-chevron-left"></i>
                            </span>
                        </a>
                        <ul class="treeview-menu">
                            <li {if $_routes[1] eq 'list' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('plan/list')}">{Lang::T('Active Customers')}</a></li>
                            {if $_c['disable_voucher'] != 'yes'}
                            <li {if $_routes[1] eq 'refill' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('plan/refill')}">{Lang::T('Refill Customer')}</a></li>
                            {/if}
                            {if $_c['disable_voucher'] != 'yes'}
                            <li {if $_routes[1] eq 'voucher' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('plan/voucher')}">{Lang::T('Vouchers')}</a></li>
                            {/if}
                            {if $_c['enable_coupons'] == 'yes'}
                            <li {if $_routes[0] eq 'coupons' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('coupons')}">{Lang::T('Coupons')}</a></li>
                            {/if}
                            <li {if $_routes[1] eq 'recharge' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('plan/recharge')}">{Lang::T('Recharge Customer')}</a></li>
                            {if $_c['enable_balance'] == 'yes'}
                            <li {if $_routes[1] eq 'deposit' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('plan/deposit')}">{Lang::T('Refill Balance')}</a></li>
                            {/if}
                            {$_MENU_SERVICES}
                        </ul>
                    </li>
                    {/if}
                    {$_MENU_AFTER_SERVICES}
{if in_array($_admin['user_type'],['SuperAdmin','Admin']) && $_c['enable_balance'] eq 'yes'}
<li {if $_routes[0] eq 'referrals' && $_routes[1] eq 'list'}class="active"{/if}><a class="nav-link" href="{Text::url('referrals/list')}"><i class="ti ti-affiliate" aria-hidden="true"></i>{Lang::T('Referrals')}</a></li>
{/if}
                    {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                    <li class="{if $_system_menu eq 'services'}active{/if} treeview">
                        <a class="nav-link" href="#">
                            <i class="ion ion-cube ti ti-package"></i> <span>{Lang::T('Internet Plan')}</span>
                            <span class="pull-right-container">
                                <i class="fa fa-angle-left pull-right float-end ti ti-chevron-left"></i>
                            </span>
                        </a>
                        <ul class="treeview-menu">
                            <li {if $_routes[1] eq 'hotspot' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('services/hotspot')}">Hotspot</a></li>
                            <li {if $_routes[1] eq 'pppoe' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('services/pppoe')}">PPPOE</a></li>
                            <li {if $_routes[1] eq 'vpn' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('services/vpn')}">VPN</a>
                            </li>
                            <li {if $_routes[1] eq 'list' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('bandwidth/list')}">Bandwidth</a></li>
                            {if $_c['enable_balance'] == 'yes'}
                            <li {if $_routes[1] eq 'balance' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('services/balance')}">{Lang::T('Customer Balance')}</a></li>
                            {/if}
                            {$_MENU_PLANS}
                        </ul>
                    </li>
                    {/if}
                    {$_MENU_AFTER_PLANS}
</ul></div>
</li>
<li class="nav-item dropdown nux-nav-group">
 <button type="button" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" data-bs-auto-close="outside" aria-expanded="false"><span class="nav-link-icon"><i class="ti ti-network" aria-hidden="true"></i></span><span class="nav-link-title">{Lang::T('Network')}</span></button>
 <div class="dropdown-menu"><ul class="nux-group-list list-unstyled m-0">                    <li class="{if in_array($_routes[0], ['maps'])}active{/if} treeview">
                        <a class="nav-link" href="#">
                            <i class="fa fa-map-marker ti ti-map-pin"></i> <span>{Lang::T('Maps')}</span>
                            <span class="pull-right-container">
                                <i class="fa fa-angle-left pull-right float-end ti ti-chevron-left"></i>
                            </span>
                        </a>
                        <ul class="treeview-menu">
                            <li {if $_routes[1] eq 'customer' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('maps/customer')}">{Lang::T('Customer')}</a></li>
                            <li {if $_routes[1] eq 'routers' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('maps/routers')}">{Lang::T('Routers')}</a></li>
                            <li {if $_routes[1] eq 'odp' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('maps/odp')}">{Lang::T('ODPs')}</a></li>
                            {$_MENU_MAPS}
                        </ul>
                    </li>
                    {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                    <li class="{if $_system_menu eq 'network'}active{/if} treeview">
                        <a class="nav-link" href="#">
                            <i class="ion ion-network ti ti-network"></i> <span>{Lang::T('Network')}</span>
                            <span class="pull-right-container">
                                <i class="fa fa-angle-left pull-right float-end ti ti-chevron-left"></i>
                            </span>
                        </a>
                        <ul class="treeview-menu">
                            <li {if $_routes[0] eq 'routers' and $_routes[1] eq '' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('routers')}">Routers</a></li>
                            <li {if $_routes[0] eq 'pool' and $_routes[1] eq 'list' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pool/list')}">IP Pool</a></li>
                            <li {if $_routes[0] eq 'pool' and $_routes[1] eq 'port' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pool/port')}">Port Pool</a></li>
                            <li {if $_routes[0] eq 'odp' and $_routes[1] eq '' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('odp')}">ODP List</a></li>
                            {$_MENU_NETWORK}
                        </ul>
                    </li>
                    {$_MENU_AFTER_NETWORKS}
                    {if $_c['radius_enable']}
                    <li class="{if $_system_menu eq 'radius'}active{/if} treeview">
                        <a class="nav-link" href="#">
                            <i class="fa fa-database ti ti-database"></i> <span>{Lang::T('Radius')}</span>
                            <span class="pull-right-container">
                                <i class="fa fa-angle-left pull-right float-end ti ti-chevron-left"></i>
                            </span>
                        </a>
                        <ul class="treeview-menu">
                            <li {if $_routes[0] eq 'radius' and $_routes[1] eq 'nas-list' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('radius/nas-list')}">{Lang::T('Radius NAS')}</a></li>
                            
<li {if $_routes[0] eq 'radius' && $_routes[1] eq 'pppoe-accounts'}class="active"{/if}><a class="nav-link" href="{Text::url('radius/pppoe-accounts')}">{Lang::T('PPPoE accounts')}</a></li>
{$_MENU_RADIUS}
                        </ul>
                    </li>
                    {/if}
                    {$_MENU_AFTER_RADIUS}
                    {/if}
</ul></div>
</li>
<li class="nav-item dropdown nux-nav-group">
 <button type="button" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" data-bs-auto-close="outside" aria-expanded="false"><span class="nav-link-icon"><i class="ti ti-clipboard" aria-hidden="true"></i></span><span class="nav-link-title">{Lang::T('Reports')}</span></button>
 <div class="dropdown-menu"><ul class="nux-group-list list-unstyled m-0">                    <li class="{if $_system_menu eq 'reports'}active{/if} treeview">
                        {if in_array($_admin['user_type'],['SuperAdmin','Admin', 'Report'])}
                        <a class="nav-link" href="#">
                            <i class="ion ion-clipboard ti ti-clipboard"></i> <span>{Lang::T('Reports')}</span>
                            <span class="pull-right-container">
                                <i class="fa fa-angle-left pull-right float-end ti ti-chevron-left"></i>
                            </span>
                        </a>
                        {/if}
                        <ul class="treeview-menu">
                            <li {if $_routes[1] eq 'reports' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('reports')}">{Lang::T('Daily Reports')}</a></li>
                            <li {if $_routes[1] eq 'activation' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('reports/activation')}">{Lang::T('Activation History')}</a></li>
                           {* <li {if $_routes[0] eq 'invoices' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('invoices')}">{Lang::T('Invoices')}</a></li> *}
                            
<li {if $_routes[0] eq 'reports' && $_routes[1] eq 'data-usage'}class="active"{/if}><a class="nav-link" href="{Text::url('reports/data-usage')}">{Lang::T('Data Usage')}</a></li>
{$_MENU_REPORTS}
                        </ul>
                    </li>
                    {$_MENU_AFTER_REPORTS}
                    <li class="{if $_system_menu eq 'message'}active{/if} treeview">
                        <a class="nav-link" href="#">
                            <i class="ion ion-android-chat ti ti-message"></i> <span>{Lang::T('Send Message')}</span>
                            <span class="pull-right-container">
                                <i class="fa fa-angle-left pull-right float-end ti ti-chevron-left"></i>
                            </span>
                        </a>
                        <ul class="treeview-menu">
                            <li {if $_routes[1] eq 'send' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('message/send')}">{Lang::T('Single Customer')}</a></li>
                            <li {if $_routes[1] eq 'send_bulk' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('message/send_bulk')}">{Lang::T('Bulk Customers')}</a></li>
                            {$_MENU_MESSAGE}
                        </ul>
                    </li>
                    {$_MENU_AFTER_MESSAGE}
</ul></div>
</li>
<li class="nav-item dropdown nux-nav-group{if $_system_menu eq 'settings' || $_system_menu eq 'paymentgateway'} active{/if}">
 <button type="button" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" data-bs-auto-close="outside" aria-expanded="false"><span class="nav-link-icon"><i class="ti ti-settings" aria-hidden="true"></i></span><span class="nav-link-title">{Lang::T('Settings')}</span></button>
 <div class="dropdown-menu"><ul class="nux-group-list list-unstyled m-0">
                            {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                            <li {if $_routes[1] eq 'app' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('settings/app')}">{Lang::T('General Settings')}</a></li>
                            <li {if $_routes[1] eq 'localisation' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('settings/localisation')}">{Lang::T('Localisation')}</a></li>
                            <li {if $_routes[0] eq 'customfield' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('customfield')}">{Lang::T('Custom Fields')}</a></li>
                            <li {if $_routes[1] eq 'miscellaneous' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('settings/miscellaneous')}">{Lang::T('Miscellaneous')}</a></li>
                            <li {if $_routes[1] eq 'maintenance' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('settings/maintenance')}">{Lang::T('Maintenance Mode')}</a></li>
<li {if $_routes[0] eq 'settings' && $_routes[1] eq 'redis'}class="active"{/if}><a class="nav-link" href="{Text::url('settings/redis')}">{Lang::T('Redis Cache')}</a></li>

                            <li {if $_routes[0] eq 'widgets' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('widgets')}">{Lang::T('Widgets')}</a></li>
                            <li {if $_routes[1] eq 'notifications' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('settings/notifications')}">{Lang::T('Notifications')}</a></li>
                            <li {if $_routes[1] eq 'devices' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('settings/devices')}">{Lang::T('Devices')}</a></li>
                            {/if}
                            {if in_array($_admin['user_type'],['SuperAdmin','Admin','Agent'])}
                            <li {if $_routes[1] eq 'users' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('settings/users')}">{Lang::T('Administrator Users')}</a></li>
                            {/if}
                            {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                            <li {if $_routes[1] eq 'dbstatus' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('settings/dbstatus')}">{Lang::T('Backup/Restore')}</a></li>
                            <li {if $_system_menu eq 'paymentgateway' }class="active" {/if}>
                                <a class="nav-link" href="{Text::url('paymentgateway')}">
                                    <span class="text">{Lang::T('Payment Gateway')}</span>
                                </a>
                            </li>
                            {$_MENU_SETTINGS}
                            <li {if $_routes[0] eq 'pluginmanager' }class="active" {/if}>
                                <a class="nav-link" href="{Text::url('pluginmanager')}"><i class="glyphicon glyphicon-tasks ti ti-list-details"></i>
                                    {Lang::T('Plugin Manager (Legacy)')}</a>
                            </li>
                            {/if}
                        </ul></div>
</li>
<li class="nav-item dropdown nux-nav-group">
 <button type="button" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" data-bs-auto-close="outside" aria-expanded="false"><span class="nav-link-icon"><i class="ti ti-dots" aria-hidden="true"></i></span><span class="nav-link-title">{Lang::T('Others')}</span></button>
 <div class="dropdown-menu"><ul class="nux-group-list list-unstyled m-0">                    {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                    <li class="{if $_system_menu eq 'pages'}active{/if} treeview">
                        <a class="nav-link" href="#">
                            <i class="ion ion-document ti ti-file-text"></i> <span>{Lang::T("Static Pages")}</span>
                            <span class="pull-right-container">
                                <i class="fa fa-angle-left pull-right float-end ti ti-chevron-left"></i>
                            </span>
                        </a>
                        <ul class="treeview-menu">
                            <li {if $_routes[1] eq 'Order_Voucher' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pages/Order_Voucher')}">{Lang::T('Order Voucher')}</a></li>
                            <li {if $_routes[1] eq 'Voucher' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pages/Voucher')}">{Lang::T('Theme Voucher')}</a></li>
                            <li {if $_routes[1] eq 'Announcement' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pages/Announcement')}">{Lang::T('Announcement')}</a></li>
                            <li {if $_routes[1] eq 'Announcement_Customer' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pages/Announcement_Customer')}">{Lang::T('Customer
                                    Announcement')}</a>
                            </li>
                            <li {if $_routes[1] eq 'Registration_Info' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pages/Registration_Info')}">{Lang::T('Registration Info')}</a>
                            </li>
                            <li {if $_routes[1] eq 'Payment_Info' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pages/Payment_Info')}">{Lang::T('Payment Info')}</a></li>
                            <li {if $_routes[1] eq 'Privacy_Policy' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pages/Privacy_Policy')}">{Lang::T('Privacy Policy')}</a></li>
                            <li {if $_routes[1] eq 'Terms_and_Conditions' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('pages/Terms_and_Conditions')}">{Lang::T('Terms and
                                    Conditions')}</a></li>
                            {$_MENU_PAGES}
                        </ul>
                    </li>
                    {/if}
                    {$_MENU_AFTER_PAGES}
{$_MENU_AFTER_SETTINGS}
                    {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                    <li class="{if $_system_menu eq 'logs' }active{/if} treeview">
                        <a class="nav-link" href="#">
                            <i class="ion ion-clock ti ti-clock"></i> <span>{Lang::T('Logs')}</span>
                            <span class="pull-right-container">
                                <i class="fa fa-angle-left pull-right float-end ti ti-chevron-left"></i>
                            </span>
                        </a>
                        <ul class="treeview-menu">
                            <li {if $_routes[1] eq 'list' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('logs/phpnuxbill')}">PhpNuxBill</a></li>
                            {if $_c['radius_enable']}
                            <li {if $_routes[1] eq 'radius' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('logs/radius')}">Radius</a>
                            </li>
                            {/if}
                            <li {if $_routes[1] eq 'message' }class="active" {/if}><a class="nav-link"
                                    href="{Text::url('logs/message')}">Message</a></li>
                            
<li {if $_routes[0] eq 'logs' && $_routes[1] eq 'radius-rest'}class="active"{/if}><a class="nav-link" href="{Text::url('logs/radius-rest')}">{Lang::T('Radius REST')}</a></li>
{$_MENU_LOGS}
                        </ul>
                    </li>
                    {/if}
                    {$_MENU_AFTER_LOGS}
                    {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                    <li {if $_routes[1] eq 'docs' }class="active" {/if}>
                        <a class="nav-link"
                            href="{if $_c['docs_clicked'] != 'yes'}{Text::url('settings/docs')}{else}{$app_url}/docs{/if}">
                            <i class="ion ion-ios-bookmarks ti ti-book"></i>
                            <span class="text">{Lang::T('Documentation')}</span>
                            {if $_c['docs_clicked'] != 'yes'}
                            <span class="pull-right-container"><small
                                    class="label badge pull-right float-end bg-green">New</small></span>
                            {/if}
                        </a>
                    </li>
                    <li {if $_system_menu eq 'community' }class="active" {/if}>
                        <a class="nav-link" href="{Text::url('community')}">
                            <i class="ion ion-chatboxes ti ti-messages"></i>
                            <span class="text">Community</span>
                        </a>
                    </li>
                    {/if}
                    {$_MENU_AFTER_COMMUNITY}
                </ul></div>
</li></ul></div>
  </nav>
 </div>
</header>
<script>window.nuxTablerInitNavigation && window.nuxTablerInitNavigation(document.querySelector(".nux-horizontal-nav"));</script>
<div class="page-wrapper">

      <script>window.nuxTablerInitNavigation && window.nuxTablerInitNavigation(document.querySelector(".nux-topbar"));</script>
      <div class="page-header d-print-none">
        <div class="container-xl"><div class="row g-2 align-items-center"><div class="col">{if $_system_menu eq 'dashboard' && !($nuxClassicDashboard|default:false)}<div class="page-pretitle">{if $_c['language'] eq 'indonesia'}Ringkasan{else}Overview{/if}</div>{/if}<h1 class="page-title">{$_title|escape:'html'}</h1></div>{if $nuxClassicDashboard|default:false}<div class="col-auto"><div class="dash-toolbar nux-classic-toolbar"><a href="{Text::url('dashboard')}&refresh=1" class="btn btn-outline-primary btn-sm" title="{Lang::T('Refresh Data')|escape}"><i class="ti ti-refresh" aria-hidden="true"></i><span>{Lang::T('Refresh')}</span></a>{include file="admin/dash-arrange.tpl" kind="widgets" btn="btn btn-outline-secondary btn-sm"}</div></div>{/if}</div></div>
      </div>
      <section class="page-body" data-nux-motion-content><div class="container-xl">
        {if $_c['maintenance_mode'] == 1}
        <div class="alert alert-warning mb-3">
            <p>{Lang::T('The website is currently in maintenance mode, this means that some or all functionality may be
                unavailable to regular users during this time.')}<small> &nbsp;&nbsp;<a
                        href="{Text::url('settings/maintenance')}">{Lang::T('Turn Off')}</a></small></p>
        </div>
        {/if}

        
        {if isset($notify) && $notify|trim != ''}
                <script>
                    // Display SweetAlert toast notification
                    Swal.fire({
                        icon: '{if $notify_t == "s"}success{else}error{/if}',
                        title: '{$notify|escape:'javascript'}',
                        position: 'top-end',
                        showConfirmButton: false,
                        timer: 5000,
                        timerProgressBar: true,
                        didOpen: (toast) => {
                            toast.addEventListener('mouseenter', Swal.stopTimer)
                            toast.addEventListener('mouseleave', Swal.resumeTimer)
                        }
                    });
                </script>
                {/if}
