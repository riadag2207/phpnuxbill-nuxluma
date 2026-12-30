{include file="customer/header.tpl"}
<!-- user-profile -->

<div class="row">
    <div class="col-12 nux-profile-edit-column">
        <div class="panel card panel-primary panel-hovered panel-stacked mb30 mb-4">
            <div class="card-header"><h3 class="card-title">{Lang::T('Data Change')}</h3></div>
            <div class="panel-body card-body">
                <form class="nux-profile-edit" enctype="multipart/form-data" method="post" role="form"
                    action="{Text::url('accounts/edit-profile-post')}">
                    <input type="hidden" name="csrf_token" value="{$csrf_token}">
                    <input type="hidden" name="id" value="{$_user['id']}">
                    <div class="nux-edit-avatar-head"><span class="nux-profile-avatar"><i class="ti ti-user" aria-hidden="true"></i>{if $_user['photo']|default:'' ne ''}<img src="{$app_url}/{$UPLOAD_PATH}{$_user['photo']}.thumb.jpg" width="64" height="64" class="profile-user-img" onerror="this.hidden=true" alt="{Lang::T('Photo')}" onclick="return deletePhoto({$d['id']})">{/if}</span><div><h3 class="mb-1">{$_user['fullname']}</h3><div class="text-secondary small">{Lang::T('My Account')}</div></div></div>
                    <div class="form-group nux-profile-photo-field">
                        <label class="form-label" for="profile_photo">{Lang::T('Photo')}</label>
                        <div class="col-md-6 col-xs-8 col-8">
                            <input type="file" class="form-control" name="photo" id="profile_photo" accept="image/*">
                        </div>
                        <div class="form-check mt-2" title="Not always Working">
                            <label class="form-check-label"><input class="form-check-input" type="checkbox" checked name="faceDetect" value="yes">
                                {Lang::T('Face Detect')}</label>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T('Usernames')}</label>
                        <div class="col-md-9">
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
                                <input type="text" class="form-control" name="username" id="username" readonly
                                    value="{$_user['username']}"
                                    placeholder="{if $_c['country_code_phone']!= '' || $_c['registration_username'] == 'phone'}{$_c['country_code_phone']} {Lang::T('Phone Number')}{elseif $_c['registration_username'] == 'email'}{Lang::T('Email')}{else}{Lang::T('Username')}{/if}">
                            </div>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T('Full Name')}</label>
                        <div class="col-md-9">
                            <input type="text" class="form-control" id="fullname" name="fullname"
                                value="{$_user['fullname']}">
                        </div>
                    </div>

                    <div class="form-group nux-profile-wide">
                        <label class="form-label" for="address">{Lang::T('Home Address')}</label>
                        <div class="col-md-9">
                            <textarea name="address" id="address" class="form-control">{$_user['address']}</textarea>
                        </div>
                    </div>
                    {if $_c['allow_phone_otp'] != 'yes'}
                        <div class="form-group mb-3">
                            <label class="col-md-3 control-label form-label">{Lang::T('Phone Number')}</label>
                            <div class="col-md-9">
                                <div class="input-group">
                                    <span class="input-group-addon input-group-text" id="basic-addon1"><i
                                            class="glyphicon glyphicon-phone-alt ti ti-phone"></i></span>
                                    <input type="text" class="form-control" name="phonenumber" id="phonenumber"
                                        value="{$_user['phonenumber']}"
                                        placeholder="{if $_c['country_code_phone']!= ''}{$_c['country_code_phone']}{/if} {Lang::T('Phone Number')}">
                                </div>
                            </div>
                        </div>
                    {else}
                        <div class="form-group mb-3">
                            <label class="col-md-3 control-label form-label">{Lang::T('Phone Number')}</label>
                            <div class="col-md-9">
                                <div class="input-group">
                                    <span class="input-group-addon input-group-text" id="basic-addon1"><i
                                            class="glyphicon glyphicon-phone-alt ti ti-phone"></i></span>
                                    <input type="text" class="form-control" name="phonenumber" id="phonenumber"
                                        value="{$_user['phonenumber']}" readonly
                                        placeholder="{if $_c['country_code_phone']!= ''}{$_c['country_code_phone']}{/if} {Lang::T('Phone Number')}">
                                    <span class="input-group-btn">
                                        <a href="{Text::url('accounts/phone-update')}" type="button"
                                            class="btn btn-info btn-flat">{Lang::T('Change')}</a>
                                    </span>
                                </div>
                            </div>
                        </div>
                    {/if}
                    {if $_c['allow_email_otp'] != 'yes'}
                        <div class="form-group mb-3">
                            <label class="col-md-3 control-label form-label">{Lang::T('Email Address')}</label>
                            <div class="col-md-9">
                                <input type="text" class="form-control" id="email" name="email" value="{$_user['email']}">
                            </div>
                        </div>
                    {else}
                        <div class="form-group mb-3">
                            <label class="col-md-3 control-label form-label">{Lang::T('Email Address')}</label>
                            <div class="col-md-9">
                                <div class="input-group">
                                    <span class="input-group-addon input-group-text"><i class="glyphicon glyphicon-envelope ti ti-mail"></i></span>
                                    <input type="text" class="form-control" name="email" id="email"
                                        value="{$_user['email']}" readonly>
                                    <span class="input-group-btn">
                                        <a href="{Text::url('accounts/email-update')}" type="button"
                                            class="btn btn-info btn-flat">{Lang::T('Change')}</a>
                                    </span>
                                </div>
                            </div>
                        </div>
                    {/if}
                    <div class="nux-profile-wide">{$customFields}</div>
                    <div class="nux-profile-wide nux-edit-profile-actions">
                        <div class="d-flex flex-wrap justify-content-end gap-2">
                            <button class="btn btn-primary" type="submit">
                                {Lang::T('Save Changes')}</button>
                            <a href="{Text::url('home')}" class="btn btn-outline-secondary">{Lang::T('Cancel')}</a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

{include file="customer/footer.tpl"}