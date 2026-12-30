<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Error - PHPNuxBill</title>
    <link rel="shortcut icon" href="{$app_url}/ui/ui/images/logo.png" type="image/x-icon" />




    <style>
        ::-moz-selection {
            /* Code for Firefox */
            color: red;
            background: yellow;
        }

        ::selection {
            color: red;
            background: yellow;
        }
    </style>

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

<body class="hold-transition skin-blue">
    <div class="container">

        <section class="content">
            <div class="row">
                <div class="col-md-10 col-md-offset-1 offset-md-1">
                    <div class="box card box-danger box-solid">
                        <section class="content-header">
                            <h1 class="text-center">
                                {$error_title}
                            </h1>
                        </section>
                        <div class="box-body card-body" style="font-size: larger;">
                            <center>
                            <img src="{$app_url}/ui/ui/images/error.png" class="img-responsive img-fluid hidden-sm d-sm-none d-md-inline hidden-xs d-none d-sm-inline"></center>
                            <br>
                            {$error_message}
                            <br>
                            Mikrotik troubleshooting: <br>
                            <ul>
                                <li>{Lang::T('Make sure you use API Port, Default 8728')}</li>
                                <li>{Lang::T('Make sure Username and Password are correct')}</li>
                                <li>{Lang::T('Make sure your hosting not blocking port to external')}</li>
                                <li>{Lang::T('Make sure your Mikrotik accessible from PHPNuxBill')}</li>
                            </ul>
                            {Lang::T('If you just update PHPNuxBill from upload files, try click Update')} Database
                        </div>
                        <div class="box-footer card-footer">
                            <div class="btn-group btn-group-justified w-100" role="group" aria-label="...">
                                <a href="./update.php?step=4" style="color: black;" class="btn btn-info btn-sm btn-block w-100">{Lang::T('Update')} Database</a>
                                <a href="{Text::url('community#update')}" style="color: black;" class="btn btn-success btn-sm btn-block w-100">{Lang::T('Update PHPNuxBill')}</a>
                            </div>
                            <br>
                            <div class="btn-group btn-group-justified w-100" role="group" aria-label="...">
                            <a href="https://github.com/hotspotbilling/phpnuxbill/discussions" target="_blank"
                            class="btn btn-success btn-sm btn-block w-100" style="color: black;">{Lang::T('Ask Github Community')}</a>
                                <a href="https://t.me/phpnuxbill" target="_blank"
                                    class="btn btn-primary btn-sm btn-block w-100">{Lang::T('Ask Telegram Community')}</a>
                            </div>
                            <br><br>
                            <a href="javascript::history.back()" onclick="history.back()"
                                class="btn btn-warning btn-block w-100">{Lang::T('Back')}</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <img src="{$app_url}/ui/ui/images/error.png" class="img-responsive img-fluid hidden-md d-md-none d-lg-inline hidden-lg d-lg-none">
                </div>
            </div>
        </section>
    </div>
</body>

</html>
