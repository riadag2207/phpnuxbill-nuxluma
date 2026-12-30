<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>{ucwords(Lang::T($type))} - {$_c['CompanyName']}</title>
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <link rel="icon" href="{$_favicon}" />
    <meta http-equiv="refresh" content="{$time}; url={$url}">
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
        <div class="panel panel-{$type}">
            <div class="panel-heading card-header">{ucwords(Lang::T($type))}</div>
            <div class="panel-body card-body">
                {$text}
            </div>
            <div class="panel-footer card-footer">
                <a href="{$url}" id="button" class="btn btn-{$type} btn-block btn-block">{Lang::T('Click Here')} ({$time})</a>
            </div>
        </div>
        <div class="lockscreen-footer text-center">
            {$_c['CompanyName']}
        </div>
    </div>

    <script>
        var time = {$time};
        timer();

        function timer() {
            setTimeout(() => {
                time--;
                if (time > -1) {
                    document.getElementById("button").innerHTML = "{Lang::T('Click Here')} (" + time + ")";
                    timer();
                }
            }, 1000);
        }
    </script>
</body>

</html>