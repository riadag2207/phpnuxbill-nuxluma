<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>{ucwords(Lang::T($type))} - {$_c['CompanyName']}</title>
    <meta content="width=device-width, initial-scale=1, " name="viewport">
    <link rel="shortcut icon" href="{$app_url}/ui/ui/images/logo.png" type="image/x-icon" />
    <meta http-equiv="refresh" content="{$time}; url={$url}">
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

<body class="hold-transition lockscreen">
    <div class="lockscreen-wrapper">
        <div class="panel card panel-{$type}">
            <div class="panel-heading card-header">{ucwords(Lang::T($type))}</div>
            <div class="panel-body card-body">
                {$text}
            </div>
            <div class="panel-footer card-footer">
                <a href="{$url}" id="button" class="btn btn-{$type} btn-block w-100 btn-block w-100">{Lang::T('Click Here')} ({$time})</a>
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