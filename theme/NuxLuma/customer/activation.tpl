{include file="customer/header.tpl"}
<!-- user-activation -->

<div class="row">
    <div class="col-md-8">
        <div class="box card box-primary box-solid">
            <div class="box-header card-header">
                <h3 class="box-title card-title">{Lang::T('Order Voucher')}</h3>
            </div>
            <div class="box-body card-body">
                {include file="$PAGES_PATH/Order_Voucher.html"}
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="box card box-primary box-solid">
            <div class="box-header card-header">{Lang::T('Voucher Activation')}</div>
            <div class="box-body card-body">
                <form method="post" role="form" action="{Text::url('voucher/activation-post')}">
                    <div class="form-group mb-3">
                        <div class="input-group">
                            <input type="text" class="form-control" id="code" name="code" value="{$code|escape:'html'}"
                                placeholder="{Lang::T('Enter voucher code here')}">
                            <span class="input-group-btn">
                                <a class="btn btn-default btn-outline-secondary"
                                    href="{$app_url|escape:'html'}/scan/?back={urlencode(Text::url('voucher/activation&code='))}"><i
                                        class="glyphicon glyphicon-qrcode ti ti-qrcode"></i></a>
                            </span>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <div class="col-lg-offset-2 offset-lg-2 col-lg-10">
                            <button class="btn btn-success" type="submit">{Lang::T('Recharge')}</button>
                            Or <a href="{Text::url('home')}">{Lang::T('Cancel')}</a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

{include file="customer/footer.tpl"}
