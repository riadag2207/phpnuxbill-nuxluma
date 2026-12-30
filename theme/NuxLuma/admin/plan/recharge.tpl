{include file="sections/header.tpl"}

<div class="row">
    <div class="col-sm-12 col-md-12">
        <div class="panel card panel-primary panel-hovered panel-stacked mb30 mb-4">
            <div class="panel-heading card-header">{Lang::T('Recharge Account')}</div>
            <div class="panel-body card-body">
                <form class="form-horizontal nux-recharge-form" method="post" role="form" action="{Text::url('')}plan/recharge-confirm">
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label" for="{if $cust}personSelected{else}personSelect{/if}">{Lang::T('Select Account')}</label>
                        <div class="col-md-6">
                            <select {if $cust}id="personSelected"{else}id="personSelect"{/if} class="form-control select2"
                                name="id_customer" style="width: 100%"
                                data-placeholder="{Lang::T('Select a customer')}...">
                                {if $cust}
                                    <option value="{$cust['id']}">{$cust['username']} &bull; {$cust['fullname']} &bull;
                                        {$cust['email']}</option>
                                {/if}
                            </select>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Type')}</label>
                        <div class="col-md-6 nux-radio-options">
                            <label class="form-check form-check-inline"><input class="form-check-input" type="radio" id="Hot" name="type" value="Hotspot">
                                {Lang::T('Hotspot Plans')}</label>
                            <label class="form-check form-check-inline"><input class="form-check-input" type="radio" id="POE" name="type" value="PPPOE">
                                {Lang::T('PPPOE Plans')}</label>
                            <label class="form-check form-check-inline"><input class="form-check-input" type="radio" id="VPN" name="type" value="VPN"> {Lang::T('VPN Plans')}</label>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Routers')}</label>
                        <div class="col-md-6">
                            <select id="server" data-type="server" name="server" class="form-control select2">
                                <option value=''>{Lang::T('Select Routers')}</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Service Plan')}</label>
                        <div class="col-md-6">
                            <select id="plan" name="plan" class="form-control select2">
                                <option value=''>{Lang::T('Select Plans')}</option>
                            </select>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Using')}</label>
                        <div class="col-md-6">
                            <select name="using" class="form-select">
                                {foreach $usings as $using}
                                    <option value="{trim($using)}">{trim(ucWords($using))}</option>
                                {/foreach}
                                {if $_c['enable_balance'] eq 'yes'}
                                    <option value="balance">{Lang::T('Customer Balance')}</option>
                                {/if}
                                {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                                    <option value="zero">{$_c['currency_code']} 0</option>
                                {/if}
                            </select>
                        <p class="form-hint mt-2 mb-0">{Lang::T('Postpaid Recharge for the first time use')}
                            {$_c['currency_code']} 0</p>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <div class="offset-md-2 col-md-10 nux-form-actions">
                            <button class="btn btn-success"
                                onclick="return ask(this, '{Lang::T('Continue the Recharge process')}?')"
                                type="submit">{Lang::T('Recharge')}</button>
                            <a class="btn btn-outline-secondary" href="{Text::url('')}customers/list">{Lang::T('Cancel')}</a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

{include file="sections/footer.tpl"}