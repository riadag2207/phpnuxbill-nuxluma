
{if $_c['disable_voucher'] != 'yes'}
    <div class="box card box-primary box-solid mb30 mb-4">
        <div class="box-header card-header">
            <h3 class="box-title card-title">{Lang::T('Voucher Activation')}</h3>
        </div>
        <div class="box-body card-body">
            <form method="post" role="form" class="form-horizontal" action="{Text::url('voucher/activation-post')}">
                <div class="input-group">
                    <span class="input-group-btn">
                        <a class="btn btn-default btn-outline-secondary"
                            href="{$app_url}/scan/?back={urlencode(Text::url('home&code='))}"><i
                                class="glyphicon glyphicon-qrcode ti ti-qrcode"></i></a>
                    </span>
                    <input type="text" id="code" name="code" class="form-control"
                        placeholder="{Lang::T('Enter voucher code here')}" value="{$code}">
                    <span class="input-group-btn">
                        <button class="btn btn-primary" type="submit">{Lang::T('Recharge')}</button>
                    </span>
                </div>
            </form>
        </div>
        <div class="box-body card-body">
            <div class="btn-group btn-group-justified w-100" role="group">
                <a class="btn btn-default btn-outline-secondary" href="{Text::url('voucher/activation')}">
                    <i class="ion ion-ios-cart ti ti-shopping-cart"></i>
                    {Lang::T('Order Voucher')}
                </a>
                {if $_c['payment_gateway'] != 'none' or $_c['payment_gateway'] == '' }
                    <a href="{Text::url('order/package')}" class="btn btn-default btn-outline-secondary">
                        <i class="ion ion-ios-cart ti ti-shopping-cart"></i>
                        {Lang::T('Order Package')}
                    </a>
                {/if}
            </div>
        </div>
    </div>
{/if}