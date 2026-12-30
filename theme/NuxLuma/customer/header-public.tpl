<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <title>{$_title} - {$_c['CompanyName']}</title>
    <link rel="icon" href="{$_favicon}" />
    <link rel="apple-touch-icon" href="{$_apple_touch_icon}" />
    <link rel="manifest" href="{$_manifest}" />
    {include file="theme-color.tpl"}
    {include file="sw-register.tpl"}

    <script>
        var appUrl = '{$app_url}';
    </script>

    <link rel="stylesheet" href="{$app_url}/ui/ui/styles/fontawesome.css">
<link rel="stylesheet" href="{$_theme|escape}/assets/tabler.min.css">
<link rel="stylesheet" href="{$_theme|escape}/assets/portal.css?v=2.0.3">
<link rel="stylesheet" href="{$_theme|escape}/assets/ultimate-components.css?v=2.0.5">
<link rel="stylesheet" href="{$_theme|escape}/assets/icons/tabler-icons.min.css">
<link rel="stylesheet" href="{$app_url}/ui/ui/styles/fontawesome.css">
<script src="{$app_url}/ui/ui/scripts/jquery.min.js"></script>
<script src="{$_theme|escape}/assets/tabler.min.js"></script>
<script src="{$_theme|escape}/assets/portal.js?v=11"></script>
</head>

<body class="nux-tabler nux-public" >
    <div class="background"></div>
    {if isset($notify) && $notify neq ''}
        <div class="public-notice public-notice--{if $notify_t eq 's'}ok{elseif $notify_t eq 'e' or $notify_t eq 'd'}bad{else}info{/if}" role="alert">{$notify|escape|replace:'&lt;br&gt;':'<br>'}</div>
    {/if}