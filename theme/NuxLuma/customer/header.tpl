<!DOCTYPE html>
<html lang="en" class="has-aside-left has-aside-mobile-transition has-navbar-fixed-top has-aside-expanded">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{$_title} - {$_c['CompanyName']}</title>

    <script>
        var appUrl = '{$app_url}';
    </script>

    <link rel="shortcut icon" href="{$app_url}/ui/ui/images/logo.png" type="image/x-icon" />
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
    <link rel="stylesheet" href="{$_theme|escape}/assets/portal.css?v=12">
    <link rel="stylesheet" href="{$_theme|escape}/assets/motion.css?v=1">
    <script src="{$app_url}/ui/ui/scripts/jquery.min.js"></script>
    <script src="{$_theme|escape}/assets/tabler.min.js"></script>
    <script src="{$_theme|escape}/assets/portal.js?v=10"></script>
    <script src="{$_theme|escape}/assets/motion.js?v=1" defer></script>
{if isset($xheader)}
        {$xheader}
    {/if}
</head>

<body class="nux-tabler nux-customer nux-horizontal-shell">
<div class="page">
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
                                <i class="fa fa-envelope-o ti ti-mail"></i>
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

