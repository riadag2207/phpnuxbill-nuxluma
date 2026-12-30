{include file="customer/header-public.tpl"}

<div class="hidden-xs d-none d-sm-inline" style="height:100px"></div>
<form action="{Text::url('forgot&step=')}{$step+1}" method="post">
    <div class="row">
        <div class="col-sm-4 col-sm-offset-4 offset-sm-4">
            {if $step == 1}
                <div class="panel card panel-primary">
                    <div class="panel-heading card-header">{Lang::T('Verification Code')}</div>
                    <div class="panel-body card-body">
                        <div class="form-group mb-3">
                            <div class="input-group">
                                {if $_c['country_code_phone']!= ''}
                                    <span class="input-group-addon input-group-text"><i class="glyphicon glyphicon-phone-alt ti ti-phone"></i></span>
                                {else}
                                    <span class="input-group-addon input-group-text"><i class="glyphicon glyphicon-user ti ti-user"></i></span>
                                {/if}
                                <input type="text" readonly class="form-control" name="username" value="{$username}"
                                    placeholder="{if $_c['country_code_phone']!= ''}{$_c['country_code_phone']} {Lang::T('Phone Number')}{else}{Lang::T('Usernames')}{/if}">
                            </div>
                        </div>
                        <div class="form-group mb-3">
                            <div class="input-group">
                                <span class="input-group-addon input-group-text"><i class="glyphicon glyphicon-asterisk ti ti-asterisk"></i></span>
                                <input type="text" required class="form-control" id="otp_code"
                                    placeholder="{Lang::T('Verification Code')}" name="otp_code">
                            </div>
                        </div>
                    </div>
                    <div class="panel-footer card-footer">
                        <button type="submit" class="btn btn-block w-100 btn-primary">{Lang::T('Validate')}</button>
                        <a href="{Text::url('forgot&step=-1')}" class="btn btn-block w-100 btn-link">{Lang::T('Cancel')}</a>
                    </div>
                </div>
            {elseif $step == 2}
                <div class="panel card panel-primary">
                    <div class="panel-heading card-header">{Lang::T('Success')}</div>
                    <div class="panel-body card-body">
                        <div class="form-group mb-3">
                            <label>{if $_c['country_code_phone']!= ''}{Lang::T('Phone Number')}{else}{Lang::T('Usernames')}{/if}</label>
                            <div class="input-group">
                                {if $_c['country_code_phone']!= ''}
                                    <span class="input-group-addon input-group-text"><i class="glyphicon glyphicon-phone-alt ti ti-phone"></i></span>
                                {else}
                                    <span class="input-group-addon input-group-text"><i class="glyphicon glyphicon-user ti ti-user"></i></span>
                                {/if}
                                <input type="text" readonly class="form-control" name="username" value="{$username}"
                                    placeholder="{if $_c['country_code_phone']!= ''}{$_c['country_code_phone']} {Lang::T('Phone Number')}{else}{Lang::T('Usernames')}{/if}">
                            </div>
                        </div>
                        <label>{Lang::T('Your Password has been change to')}</label>
                        <input type="text" readonly class="form-control" value="{$passsword}" onclick="this.select()">
                        <p class="help-block form-hint">
                            {Lang::T('Use the password to login, and change the password from password change page')}</p>
                    </div>
                    <div class="panel-footer card-footer">
                        <a href="{Text::url('login')}" class="btn btn-block w-100 btn-primary">{Lang::T('Back')}</a>
                    </div>
                </div>
            {elseif $step == 6}
                <div class="panel card panel-primary">
                    <div class="panel-heading card-header">{Lang::T('Forgot Username')}</div>
                    <div class="panel-body card-body">
                        <label>{Lang::T('Please input your Email or Phone number')}</label>
                        <input type="text" name="find" class="form-control" required value="">
                    </div>
                    <div class="panel-footer card-footer">
                        <button type="submit" class="btn btn-block w-100 btn-primary">{Lang::T('Validate')}</button>
                        <a href="{Text::url('forgot')}" class="btn btn-block w-100 btn-link">{Lang::T('Back')}</a>
                    </div>
                </div>
            {else}
                <div class="panel card panel-primary">
                    <div class="panel-heading card-header">{Lang::T('Forgot Password')}</div>
                    <div class="panel-body card-body">
                        <div class="form-group mb-3">
                            <label>{if $_c['country_code_phone']!= ''}{Lang::T('Phone Number')}{else}{Lang::T('Usernames')}{/if}</label>
                            <div class="input-group">
                                {if $_c['country_code_phone']!= ''}
                                    <span class="input-group-addon input-group-text"><i class="glyphicon glyphicon-phone-alt ti ti-phone"></i></span>
                                {else}
                                    <span class="input-group-addon input-group-text"><i class="glyphicon glyphicon-user ti ti-user"></i></span>
                                {/if}
                                <input type="text" class="form-control" name="username" required
                                    placeholder="{if $_c['country_code_phone']!= ''}{$_c['country_code_phone']} {Lang::T('Phone Number')}{else}{Lang::T('Usernames')}{/if}">
                            </div>
                        </div>
                    </div>
                    <div class="panel-footer card-footer">
                        <button type="submit" class="btn btn-block w-100 btn-primary">{Lang::T('Validate')}</button>
                        <a href="{Text::url('forgot&step=6')}"
                            class="btn btn-block w-100 btn-link">{Lang::T('Forgot Usernames')}</a>
                        <a href="{Text::url('login')}" class="btn btn-block w-100 btn-link">{Lang::T('Back')}</a>
                    </div>
                </div>
            {/if}
        </div>
    </div>
</form>
{include file="customer/footer-public.tpl"}