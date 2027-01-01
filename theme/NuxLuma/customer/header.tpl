<!DOCTYPE html>
<html lang="en" class="has-aside-left has-aside-mobile-transition has-navbar-fixed-top has-aside-expanded">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
    <title>{$_title} - {$_c['CompanyName']}</title>

    <script>
        var appUrl = '{$app_url}';
    </script>

    <link rel="icon" href="{$_favicon|escape}" />
<link rel="apple-touch-icon" href="{$_apple_touch_icon|escape}" />
<link rel="manifest" href="{$_manifest|escape}" />
{include file="theme-color.tpl"}
{include file="sw-register.tpl"}
    <link rel="stylesheet" href="{$app_url}/ui/ui/styles/sweetalert2.min.css" />
    <script src="{$app_url}/ui/ui/scripts/sweetalert2.all.min.js"></script>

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
    <link rel="stylesheet" href="{$_theme|escape}/assets/customer-pages.css?v=2.0.6">
    <link rel="stylesheet" href="{$_theme|escape}/assets/customer-app.css?v=2.0.8">
    <link rel="stylesheet" href="{$app_url}/ui/ui/styles/fontawesome.css">
    <link rel="stylesheet" href="{$_theme|escape}/assets/motion.css?v=1">
    <script src="{$app_url}/ui/ui/scripts/jquery.min.js"></script>
    <script src="{$app_url}/ui/ui/scripts/clipboard.min.js"></script>
    <script src="{$_theme|escape}/assets/tabler.min.js"></script>
    <script src="{$_theme|escape}/assets/portal.js?v=11"></script>
    <script src="{$_theme|escape}/assets/motion.js?v=1" defer></script>
    <script src="{$_theme|escape}/assets/customer-app.js?v=2.0.8" defer></script>
{if isset($xheader)}
        {$xheader}
    {/if}
</head>

<body class="nux-tabler nux-customer nux-horizontal-shell">
<!-- Modal -->
    <div class="modal fade" id="subscribeModal" tabindex="-1" role="dialog" aria-labelledby="subscribeModalLabel">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content custom-modal">
                <div class="modal-header custom-modal-header">
                    <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                    <h4 class="modal-title" id="subscribeModalLabel">{Lang::T('Stay Updated')}!</h4>
                </div>
                <div class="modal-body text-center">
                    <svg class="img-responsive center-block" style="opacity: 0.75;" xmlns="http://www.w3.org/2000/svg"
                        width="64" height="64" viewBox="0 0 24 24" fill="currentColor"
                        class="icon icon-tabler icons-tabler-filled icon-tabler-bell-ringing">
                        <path stroke="none" d="M0 0h24v24H0z" fill="none" />
                        <path
                            d="M17.451 2.344a1 1 0 0 1 1.41 -.099a12.05 12.05 0 0 1 3.048 4.064a1 1 0 1 1 -1.818 .836a10.05 10.05 0 0 0 -2.54 -3.39a1 1 0 0 1 -.1 -1.41z" />
                        <path
                            d="M5.136 2.245a1 1 0 0 1 1.312 1.51a10.05 10.05 0 0 0 -2.54 3.39a1 1 0 1 1 -1.817 -.835a12.05 12.05 0 0 1 3.045 -4.065z" />
                        <path
                            d="M14.235 19c.865 0 1.322 1.024 .745 1.668a3.992 3.992 0 0 1 -2.98 1.332a3.992 3.992 0 0 1 -2.98 -1.332c-.552 -.616 -.158 -1.579 .634 -1.661l.11 -.006h4.471z" />
                        <path
                            d="M12 2c1.358 0 2.506 .903 2.875 2.141l.046 .171l.008 .043a8.013 8.013 0 0 1 4.024 6.069l.028 .287l.019 .289v2.931l.021 .136a3 3 0 0 0 1.143 1.847l.167 .117l.162 .099c.86 .487 .56 1.766 -.377 1.864l-.116 .006h-16c-1.028 0 -1.387 -1.364 -.493 -1.87a3 3 0 0 0 1.472 -2.063l.021 -.143l.001 -2.97a8 8 0 0 1 3.821 -6.454l.248 -.146l.01 -.043a3.003 3.003 0 0 1 2.562 -2.29l.182 -.017l.176 -.004z" />
                    </svg>
                    <p class="lead">{Lang::T('Get real-time notifications about events and activity.')}</p>
                    <p class="text-muted">{Lang::T('Would you like to enable push notifications?')}</p>
                </div>
                <div class="modal-footer text-center">
                    <button type="button" class="btn btn-primary" id="confirmSubscribe">{Lang::T('Yes,
                        Subscribe!')}</button>
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">{Lang::T('No, Thanks')}</button>
                </div>
            </div>
        </div>
    </div>
    
<div class="page">
    <nav class="nux-mobile-nav d-print-none" aria-label="{Lang::T('Menu')}">
        <div class="nux-mobile-shape" aria-hidden="true">
            <i class="nux-mobile-side nux-mobile-side-start"></i>
            <svg class="nux-mobile-notch" width="140">
                <path class="nux-mobile-notch-fill" d="M0 0H5.5A22 22 0 0 1 27 17.33A44 44 0 0 0 113 17.33A22 22 0 0 1 134.5 0H140V240H0Z" />
                <path class="nux-mobile-notch-line" d="M0 .5H5.5A22 22 0 0 1 27 17.83A44 44 0 0 0 113 17.83A22 22 0 0 1 134.5 .5H140" />
            </svg>
            <i class="nux-mobile-side nux-mobile-side-end"></i>
            <i class="nux-mobile-glow"></i>
        </div>
        <a href="{Text::url('home')}" class="nux-mobile-item {if $_system_menu eq 'home' }active {/if}"{if $_system_menu eq 'home' } aria-current="page"{/if}>
            <span class="nux-mobile-icon"><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                    <path d="M10.2 1.9a2.8 2.8 0 0 1 3.6 0l7.2 6.2a2.8 2.8 0 0 1 1 2.1V19a3 3 0 0 1 -3 3h-2a1.5 1.5 0 0 1 -1.5 -1.500V17a1.5 1.5 0 0 0 -1.5 -1.500h-4A1.5 1.5 0 0 0 8.5 17v3.500A1.5 1.5 0 0 1 7 22H5a3 3 0 0 1 -3 -3v-8.800a2.8 2.8 0 0 1 1 -2.100z" />
                </svg></span>
            <span class="nux-mobile-label">{Lang::T('Home')}</span>
        </a>
        <a href="{Text::url('order/history')}" class="nux-mobile-item {if $_system_menu eq 'history' }active {/if}"{if $_system_menu eq 'history' } aria-current="page"{/if}>
            <span class="nux-mobile-icon"><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                    <circle cx="12" cy="12" r="10" />
                    <path class="nux-mobile-cut" d="M12 7v5.200l3.2 2" />
                </svg></span>
            <span class="nux-mobile-label">{Lang::T('History')}</span>
        </a>
        <div class="nux-mobile-item nux-mobile-fab-slot{if $_system_menu eq 'package' } active {/if}">
            <a href="{Text::url('order/package')}" class="nux-mobile-fab" title="{Lang::T('Buy Package')}"
                aria-label="{Lang::T('Buy Package')}"{if $_system_menu eq 'package' } aria-current="page"{/if}><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                    <path
                        d="M6 2a1 1 0 0 1 .993 .883l.007 .117v1.068l13.071 .935a1 1 0 0 1 .929 1.024l-.01 .114l-1 7a1 1 0 0 1 -.877 .853l-.113 .006h-12v2h10a3 3 0 1 1 -2.995 3.176l-.005 -.176l.005 -.176c.017 -.288 .074 -.564 .166 -.824h-5.342a3 3 0 1 1 -5.824 1.176l-.005 -.176l.005 -.176a3.002 3.002 0 0 1 1.995 -2.654v-12.17h-1a1 1 0 0 1 -.993 -.883l-.007 -.117a1 1 0 0 1 .883 -.993l.117 -.007h2zm0 16a1 1 0 1 0 0 2a1 1 0 0 0 0 -2zm11 0a1 1 0 1 0 0 2a1 1 0 0 0 0 -2z" />
                </svg></a>
        </div>
        {if DataUsage::enabled()}
        <a href="{Text::url('usage')}" class="nux-mobile-item {if $_system_menu eq 'usage' || $_routes[0]|default:'' eq 'usage' }active {/if}"{if $_system_menu eq 'usage' || $_routes[0]|default:'' eq 'usage' } aria-current="page"{/if}>
            <span class="nux-mobile-icon"><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                    <rect x="2" y="2" width="20" height="20" rx="5" />
                    <path class="nux-mobile-cut" d="M7.5 16.500v-3M12 16.500v-9M16.5 16.500v-5.5" />
                </svg></span>
            <span class="nux-mobile-label">{Lang::T('Usage')}</span>
        </a>
        {else}
        <a href="{Text::url('mail')}" class="nux-mobile-item {if $_system_menu eq 'inbox' }active {/if}"{if $_system_menu eq 'inbox' } aria-current="page"{/if}>
            <span class="nux-mobile-icon"><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                    <circle cx="12" cy="12" r="10" />
                    <path class="nux-mobile-cut" d="M9.3 9.300a2.7 2.7 0 1 1 4 2.400c-.9 .5 -1.3 1 -1.3 1.900M12 17v.01" />
                </svg></span>
            <span class="nux-mobile-label">{Lang::T('Support')}</span>
        </a>
        {/if}
        <button type="button" id="nuxMobileMore" class="nux-mobile-item" data-bs-toggle="collapse" data-bs-target="#sidebar-menu" aria-controls="sidebar-menu" aria-expanded="false">
            <span class="nux-mobile-icon"><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                    <circle cx="4" cy="12" r="2.9" />
                    <circle cx="12" cy="12" r="2.9" />
                    <circle cx="20" cy="12" r="2.9" />
                </svg></span>
            <span class="nux-mobile-label">{Lang::T('More')}</span>
        </button>
    </nav>
      <header class="navbar navbar-expand-md d-print-none nux-topbar">
        <div class="container-xl nux-top-container">
          <button class="btn btn-icon btn-ghost-secondary d-lg-none nux-horizontal-toggler" id="nuxSidebarToggle" type="button" data-bs-toggle="collapse" data-bs-target="#sidebar-menu" aria-controls="sidebar-menu" aria-expanded="false" aria-label="{Lang::T('Menu')}"><i class="ti ti-menu-2" aria-hidden="true"></i></button><a class="navbar-brand nux-horizontal-brand" href="{Text::url('home')}"><span class="nux-brand-mark"><i class="ti ti-wifi" aria-hidden="true"></i></span><span>{$_c['CompanyName']|escape:'html'}</span></a>
          <ul class="navbar-nav flex-row align-items-center ms-auto nux-actions">
                        <li>
                            <a class="nav-link toggle-container" role="button" aria-label="{Lang::T('Toggle color mode')}" href="#">
                                <i class="toggle-icon" id="toggleIcon">🌜</i>
                            </a>
                        </li>
                        <li class="dropdown tasks-menu">
                            <a href="#" class="dropdown-toggle" data-toggle="dropdown" data-bs-toggle="dropdown" aria-expanded="false" aria-label="{Lang::T('Default Language')|escape}">
                                <i class="fa fa-flag-o ti ti-language"></i>
                            </a>
                            <ul class="dropdown-menu">
                                <li>
                                    <!-- inner menu: contains the actual data -->
                                    <ul class="menu" api-get-text="{Text::url('autoload_user/language&select=',$user_language)}"></ul>
                                </li>
                            </ul>
                        </li>
                        <li class="dropdown notifications-menu">
                            <a href="#" class="dropdown-toggle" data-toggle="dropdown" data-bs-toggle="dropdown" aria-expanded="false" aria-label="{Lang::T('Inbox')|escape}">
                                <i class="fa fa-envelope-o ti ti-mail nux-inbox-desktop" aria-hidden="true"></i><i class="ti ti-bell nux-inbox-mobile" aria-hidden="true"></i>
                                <span class="label badge label-warning bg-warning text-white"
                                    api-get-text="{Text::url('autoload_user/inbox_unread')}"></span>
                            </a>
                            <ul class="dropdown-menu">
                                <li>
                                    <!-- inner menu: contains the actual data -->
                                    <ul class="menu" api-get-text="{Text::url('autoload_user/inbox')}"></ul>
                                </li>
                                <li class="footer"><a href="{Text::url('mail')}">{Lang::T('Inbox')}</a></li>
                            </ul>
                        </li>
                        <li class="nav-item dropdown user user-menu nux-account-menu">
                            <a href="#" class="nav-link dropdown-toggle nux-account-trigger" data-bs-toggle="dropdown" aria-expanded="false" aria-label="{Lang::T('My Account')}">
                                <span class="avatar avatar-sm nux-account-avatar" aria-hidden="true"><i class="ti ti-user"></i>{if $_user['photo']|default:'' ne ''}<img src="{$app_url|escape}/{$UPLOAD_PATH|escape}{$_user['photo']|escape}.thumb.jpg" alt="" onerror="this.hidden=true">{/if}</span>
                                <span class="nux-account-trigger-name">{if $_c['enable_balance'] == 'yes'}{Lang::moneyFormat($_user['balance'])}{else}{$_user['fullname']|escape:'html'}{/if}</span>
                            </a>
                            <div class="dropdown-menu dropdown-menu-end nux-account-dropdown">
                                <div class="nux-account-heading">
                                    <span class="avatar avatar-md nux-account-avatar" aria-hidden="true"><i class="ti ti-user"></i>{if $_user['photo']|default:'' ne ''}<img src="{$app_url|escape}/{$UPLOAD_PATH|escape}{$_user['photo']|escape}.thumb.jpg" alt="" onerror="this.hidden=true">{/if}</span>
                                    <div class="nux-account-identity">
                                        <div class="fw-semibold">{$_user['fullname']|escape:'html'}</div>
                                        {if $_user['phonenumber']}<small>{$_user['phonenumber']|escape:'html'}</small>{/if}{if $_user['email']}<small>{$_user['email']|escape:'html'}</small>{/if}
                                    </div>
                                </div>
                                <div class="dropdown-divider"></div>
                                <a class="dropdown-item nux-account-item" href="{Text::url('accounts/change-password')}"><i class="ti ti-lock" aria-hidden="true"></i><span>{Lang::T('Change Password')}</span></a>
                                <a class="dropdown-item nux-account-item" href="{Text::url('accounts/profile')}"><i class="ti ti-user-circle" aria-hidden="true"></i><span>{Lang::T('My Account')}</span></a>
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
                    <li {if $_system_menu eq 'home'}class="active" {/if}>
                        <a class="nav-link" href="{Text::url('home')}">
                            <i class="ion ion-monitor ti ti-dashboard"></i>
                            <span>{Lang::T('Dashboard')}</span>
                        </a>
                    </li>
                    {$_MENU_AFTER_DASHBOARD}
{if $_c['enable_balance'] eq 'yes' && $_c['referral_enabled'] ne 'no'}
<li {if $_routes[0] eq 'referrals'}class="active"{/if}><a class="nav-link" href="{Text::url('referrals')}"><i class="ti ti-affiliate" aria-hidden="true"></i>{Lang::T('Referrals')}</a></li>
{/if}
                    <li {if $_system_menu eq 'inbox'}class="active" {/if}>
                        <a class="nav-link" href="{Text::url('mail')}">
                            <i class="fa fa-envelope ti ti-mail"></i>
                            <span>{Lang::T('Inbox')}</span>
                        </a>
                    </li>
                    {$_MENU_AFTER_INBOX}
                    {if $_c['disable_voucher'] != 'yes'}
                        <li {if $_system_menu eq 'voucher'}class="active" {/if}>
                            <a class="nav-link" href="{Text::url('voucher/activation')}">
                                <i class="fa fa-ticket ti ti-ticket"></i>
                                <span>Voucher</span>
                            </a>
                        </li>
                    {/if}
                    {if $_c['payment_gateway'] != 'none' or $_c['payment_gateway'] == '' }
                        {if $_c['enable_balance'] == 'yes'}
                            <li {if $_system_menu eq 'balance'}class="active" {/if}>
                                <a class="nav-link" href="{Text::url('order/balance')}">
                                    <i class="ion ion-ios-cart ti ti-shopping-cart"></i>
                                    <span>{Lang::T('Buy Balance')}</span>
                                </a>
                            </li>
                        {/if}
                        <li {if $_system_menu eq 'package'}class="active" {/if}>
                            <a class="nav-link" href="{Text::url('order/package')}">
                                <i class="ion ion-ios-cart ti ti-shopping-cart"></i>
                                <span>{Lang::T('Buy Package')}</span>
                            </a>
                        </li>
                        <li {if $_system_menu eq 'history'}class="active" {/if}>
                            <a class="nav-link" href="{Text::url('order/history')}">
                                <i class="fa fa-file-text ti ti-file-text"></i>
                                <span>{Lang::T('Payment History')}</span>
                            </a>
                        </li>
                    {/if}
                    {$_MENU_AFTER_ORDER}
                    <li {if $_system_menu eq 'list-activated'}class="active" {/if}>
                        <a class="nav-link" href="{Text::url('voucher/list-activated')}">
                            <i class="fa fa-list-alt ti ti-list-details"></i>
                            <span>{Lang::T('Activation History')}</span>
                        </a>
                    </li>
                    {if DataUsage::enabled()}
<li {if $_routes[0] eq 'usage'}class="active"{/if}><a class="nav-link" href="{Text::url('usage')}"><i class="ti ti-chart-bar" aria-hidden="true"></i>{Lang::T('Data Usage')}</a></li>
{/if}
{$_MENU_AFTER_HISTORY}
                </ul></div>
  </nav>
 </div>
</header>
<script>window.nuxTablerInitNavigation && window.nuxTablerInitNavigation(document.querySelector(".nux-horizontal-nav"));</script>
<div class="page-wrapper">

      <script>window.nuxTablerInitNavigation && window.nuxTablerInitNavigation(document.querySelector(".nux-topbar"));</script>
      <div class="page-header d-print-none">
        <div class="container-xl"><div class="row g-2 align-items-center"><div class="col"><h1 class="page-title">{$_title}</h1></div></div></div>
      </div>
      <section class="page-body" data-nux-motion-content><div class="container-xl">
        
        {if isset($notify) && $notify|trim != ''}
                    <script>
                        // Display SweetAlert toast notification
                        Swal.fire({
                            icon: '{if $notify_t == "s"}success{else}warning{/if}',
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

