<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{Lang::T('Login')} - {$_c['CompanyName']}</title>
    <link rel="shortcut icon" href="{$app_url}/ui/ui/images/logo.png" type="image/x-icon" />


    
<link rel="stylesheet" href="{$_theme|escape}/assets/tabler.min.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui/fonts/font-awesome/css/font-awesome.min.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui/fonts/ionicons/css/ionicons.min.css">
    <link rel="stylesheet" href="{$app_url}/ui/ui/styles/select2.min.css">
    <link rel="stylesheet" href="{$_theme|escape}/assets/summernote-bs5.min.css">
    <link rel="stylesheet" href="{$_theme|escape}/assets/icons/tabler-icons.min.css">
    <link rel="stylesheet" href="{$_theme|escape}/assets/portal.css?v=12">
    <script src="{$app_url}/ui/ui/scripts/jquery.min.js"></script>
    <script src="{$_theme|escape}/assets/tabler.min.js"></script>
    <script src="{$_theme|escape}/assets/portal.js?v=10"></script>
</head>

<body class="nux-tabler nux-login">
    <div class="container container-tight py-4">
        <div class="text-center mb-4 h1">
            {$_c['CompanyName']}
        </div>
        <div class="card card-md"><div class="card-body">
            <p class="h2 mb-4 text-center">{Lang::T('Enter Admin Area')}</p>
            {if isset($notify)}
                {$notify}
            {/if}
            <form action="{Text::url('admin/post')}" method="post">
                <input type="hidden" name="csrf_token" value="{$csrf_token}">
                <div class="form-group mb-3 has-feedback">
                    <input type="text" required class="form-control" name="username" placeholder="{Lang::T('Username')}">
                    <span class="glyphicon glyphicon-user form-control-feedback ti ti-user"></span>
                </div>
                <div class="form-group mb-3 has-feedback">
                    <input type="password" required class="form-control" name="password" placeholder="{Lang::T('Password')}">
                    <span class="glyphicon glyphicon-lock form-control-feedback ti ti-lock"></span>
                </div>
                {if $_c['turnstile_admin_enabled']=='1' && $_c['turnstile_site_key'] ne ''}
                    <div class="form-group mb-3">
                        <div class="cf-turnstile" data-sitekey="{$_c['turnstile_site_key']}" data-theme="auto" data-action="admin_login"></div>
                    </div>
                    <script src="https://challenges.cloudflare.com/turnstile/v0/api.js" async defer></script>
                {/if}
                <button type="submit" class="btn btn-primary btn-block w-100 btn-flat">{Lang::T('Login')}</button>
                <a href="{Text::url('login')}" class="back-link">{Lang::T('Go Back')}</a>
            </form>
        </div></div>
    </div>
</body>

</html>
