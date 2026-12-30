<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>{ucwords(Lang::T("Error"))} - {$_c['CompanyName']}</title>
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <link rel="icon" href="{$_favicon}" />
    <link rel="stylesheet" href="{$_theme|escape}/assets/tabler.min.css">
<link rel="stylesheet" href="{$_theme|escape}/assets/portal.css?v=2.0.3">
<link rel="stylesheet" href="{$_theme|escape}/assets/ultimate-components.css?v=2.0.5">
<link rel="stylesheet" href="{$_theme|escape}/assets/icons/tabler-icons.min.css">
<link rel="stylesheet" href="{$app_url}/ui/ui/styles/fontawesome.css">
<script src="{$app_url}/ui/ui/scripts/jquery.min.js"></script>
<script src="{$_theme|escape}/assets/tabler.min.js"></script>
<script src="{$_theme|escape}/assets/portal.js?v=11"></script>
</head>

<body class="nux-tabler hold-transition lockscreen">
    <div class="lockscreen-wrapper">
        <div class="panel panel-danger card">
            <div class="panel-heading card-header">{ucwords(Lang::T("Internal Error"))}</div>
            <div class="panel-body card-body">
                {Lang::T("Sorry, the software failed to process the request, if it still happening, please tell")}
                {$_c['CompanyName']}
            </div>
            <div class="panel-footer card-footer">
                <a href="{$url}" id="button" class="btn btn-danger btn-block">{Lang::T('Try Again')}</a>
            </div>
        </div>
        <div class="lockscreen-footer text-center">
            {$_c['CompanyName']}
        </div>
    </div>

    {if $_c['tawkto'] != ''}
    <!--Start of Tawk.to Script-->
    <script type="text/javascript">
        var Tawk_API = Tawk_API || {},
            Tawk_LoadStart = new Date();
        (function () {
            var s1 = document.createElement("script"),
                s0 = document.getElementsByTagName("script")[0];
            s1.async = true;
            s1.src = 'https://embed.tawk.to/{$_c['tawkto']}';
            s1.charset = 'UTF-8';
            s1.setAttribute('crossorigin', '*');
            s0.parentNode.insertBefore(s1, s0);
        })();
    </script>
    <!--End of Tawk.to Script-->
    {/if}

</body>

</html>