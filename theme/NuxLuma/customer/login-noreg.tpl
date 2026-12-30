{include file="customer/header-public.tpl"}
<div class="hidden-xs d-none d-sm-inline" style="height:100px"></div>
<div class="row">
    <div class="col-sm-8">
        <div class="panel card panel-info">
            <div class="panel-heading card-header">{Lang::T('Announcement')}</div>
            <div class="panel-body card-body">
                {include file="$_path/../pages/Announcement.html"}
            </div>
        </div>
    </div>
    <div class="col-sm-4">
        <div class="panel card panel-primary">
            <div class="panel-heading card-header">{Lang::T('Login / Activate Voucher')}</div>
            <div class="panel-body card-body">
                <form action="{Text::url('login/activation')}" method="post">
                    <input type="hidden" name="csrf_token" value="{$csrf_token}">
                    <div class="form-group mb-3">
                        <label>
                            {if $_c['registration_username'] == 'phone'}
                                {Lang::T('Phone Number')}
                            {elseif $_c['registration_username'] == 'email'}
                                {Lang::T('Email')}
                            {else}
                                {Lang::T('Usernames')}
                            {/if}
                        </label>
                        <div class="input-group">
                            {if $_c['registration_username'] == 'phone'}
                                <span class="input-group-addon input-group-text" id="basic-addon1"><i
                                        class="glyphicon glyphicon-phone-alt ti ti-phone"></i></span>
                            {elseif $_c['registration_username'] == 'email'}
                                <span class="input-group-addon input-group-text" id="basic-addon1"><i
                                        class="glyphicon glyphicon-envelope ti ti-mail"></i></span>
                            {else}
                                <span class="input-group-addon input-group-text" id="basic-addon1"><i
                                        class="glyphicon glyphicon-user ti ti-user"></i></span>
                            {/if}
                            <input type="text" class="form-control" name="username"
                                placeholder="{if $_c['country_code_phone']!= '' || $_c['registration_username'] == 'phone'}{$_c['country_code_phone']} {Lang::T('Phone Number')}{elseif $_c['registration_username'] == 'email'}{Lang::T('Email')}{else}{Lang::T('Usernames')}{/if}">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label>{Lang::T('Enter voucher code here')}</label>
                        <div class="input-group">
                            <input type="text" class="form-control" id="voucher" name="voucher" required value="{$code}"
                                placeholder="{Lang::T('Enter voucher code here')}">
                            <span class="input-group-btn">
                                <a class="btn btn-default btn-outline-secondary"
                                    href="{APP_URL}/scan/?back={urlencode(Text::url('login&code='))}"><i
                                        class="glyphicon glyphicon-qrcode ti ti-qrcode"></i></a>
                            </span>
                        </div>
                    </div>
                    <div class="btn-group btn-group-justified w-100 mb15 mb-3">
                        <div class="btn-group">
                            <button type="submit" class="btn btn-primary">{Lang::T('Login / Activate Voucher')}</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
        <div class="panel card panel-primary">
            <div class="panel-heading card-header">{Lang::T('Activate Voucher')}</div>
            <div class="panel-body card-body">
                <form action="{Text::url('login/activation')}" method="post">
                    <input type="hidden" name="csrf_token" value="{$csrf_token}">
                    <div class="form-group mb-3">
                        <label>{Lang::T('Enter voucher code here')}</label>
                        <div class="input-group">
                            <input type="text" class="form-control" id="voucher_only" name="voucher_only" required
                                value="{$code}" placeholder="{Lang::T('Enter voucher code here')}">
                            <span class="input-group-btn">
                                <a class="btn btn-default btn-outline-secondary"
                                    href="{APP_URL}/scan/?back={urlencode(Text::url('login&code='))}"><i
                                        class="glyphicon glyphicon-qrcode ti ti-qrcode"></i></a>
                            </span>
                        </div>
                    </div>
                    {if $_c['turnstile_client_enabled']=='1' && $_c['turnstile_site_key'] ne ''}
                        <div class="form-group mb-3">
                            <div class="cf-turnstile" data-sitekey="{$_c['turnstile_site_key']}" data-theme="auto" data-action="client_login"></div>
                        </div>
                        <script src="https://challenges.cloudflare.com/turnstile/v0/api.js" async defer></script>
                    {/if}
                    <div class="btn-group btn-group-justified w-100 mb15 mb-3">
                        <div class="btn-group">
                            <button type="submit" class="btn btn-primary">{Lang::T('Activate Voucher')}</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
        <br>
        <center>
            <a href="./pages/Privacy_Policy.html" target="_blank">Privacy</a>
            &bull;
            <a href="./pages/Terms_of_Conditions.html" target="_blank">ToC</a>
        </center>
    </div>
</div>
{include file="customer/footer-public.tpl"}
