{include file="sections/header.tpl"}

<div class="row g-3 nux-customer-detail">
    <div class="col-12 col-lg-4 nux-profile-column">
        <div class="box card box-{if $d['status']=='Active'}primary{else}danger{/if}">
            <div class="box-body card-body box-profile nux-profile-card">
                <div class="nux-profile-head"><span class="nux-profile-avatar"><i class="ti ti-user" aria-hidden="true"></i>{if $d['photo']|default:'' ne ''}<img class="profile-user-img" width="64" height="64"
                    onclick="window.location.href = '{$app_url}/{$UPLOAD_PATH}{$d['photo']}'"
                    src="{$app_url}/{$UPLOAD_PATH}{$d['photo']}.thumb.jpg"
                    onerror="this.hidden=true" alt="avatar">{/if}</span>
                <h3 class="profile-username">{$d['fullname']}</h3></div>
                <ul class="list-group list-group-unbordered">
                    <li class="list-group-item">
                        <b>{Lang::T('Status')}</b> <span
                            class="pull-right float-end {if $d['status'] !='Active'}bg-red{/if}">&nbsp;{Lang::T($d['status'])}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Username')}</b> <span class="pull-right float-end">{$d['username']}</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Phone Number')}</b> <span class="pull-right float-end">{$d['phonenumber']}</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Email')}</b> <span class="pull-right float-end">{$d['email']}</span>
                    </li>
                    {if $d['address']|default:'' ne ''}<li class="list-group-item nux-profile-address">{Lang::nl2br($d['address'])}</li>{/if}
                    {if $d['city']|default:'' ne ''}<li class="list-group-item">
                        <b>{Lang::T('City')}</b> <span class="pull-right float-end">{$d['city']}</span>
                    </li>{/if}
                    {if $d['district']|default:'' ne ''}<li class="list-group-item">
                        <b>{Lang::T('District')}</b> <span class="pull-right float-end">{$d['district']}</span>
                    </li>{/if}
                    {if $d['state']|default:'' ne ''}<li class="list-group-item">
                        <b>{Lang::T('State')}</b> <span class="pull-right float-end">{$d['state']}</span>
                    </li>{/if}
                    {if $d['zip']|default:'' ne ''}<li class="list-group-item">
                        <b>{Lang::T('Zip')}</b> <span class="pull-right float-end">{$d['zip']}</span>
                    </li>{/if}
                    {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                        <li class="list-group-item">
                            <b>{Lang::T('Password')}</b> <input type="password" value="{$d['password']}"
                                style=" border: 0px; text-align: right;" class="pull-right float-end"
                                onmouseleave="this.type = 'password'" onmouseenter="this.type = 'text'"
                                onclick="this.select()">
                        </li>
                    {/if}
                    {if $d['pppoe_username'] != ''}
                        <li class="list-group-item">
                            <b>PPPOE {Lang::T('Username')}</b> <span class="pull-right float-end">{$d['pppoe_username']}</span>
                        </li>
                    {/if}
                    {if $d['pppoe_password'] != '' && in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                        <li class="list-group-item">
                            <b>PPPOE {Lang::T('Password')}</b> <input type="password" value="{$d['pppoe_password']}"
                                style=" border: 0px; text-align: right;" class="pull-right float-end"
                                onmouseleave="this.type = 'password'" onmouseenter="this.type = 'text'"
                                onclick="this.select()">
                        </li>
                    {/if}
                    {if $d['pppoe_ip'] != ''}
                        <li class="list-group-item">
                            <b>{Lang::T('PPPoE Remote IP')}</b> <span class="pull-right float-end">{$d['pppoe_ip']}</span>
                        </li>
                    {/if}
                    <!--Customers Attributes view start -->
                    {if $customFields}
                        {foreach $customFields as $customField}
                            <li class="list-group-item">
                                <b>{$customField.field_name}</b> <span class="pull-right float-end">
                                    {if strpos($customField.field_value, ':0') === false}
                                        {$customField.field_value}
                                    {else}
                                        <b>{Lang::T('Paid')}</b>
                                    {/if}
                                </span>
                            </li>
                        {/foreach}
                    {/if}
                    <!--Customers Attributes view end -->
                    <li class="list-group-item">
                        <b>{Lang::T('Service Type')}</b> <span class="pull-right float-end">{Lang::T($d['service_type'])}</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Account Type')}</b> <span class="pull-right float-end">{Lang::T($d['account_type'])}</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Balance')}</b> <span class="pull-right float-end">{Lang::moneyFormat($d['balance'])}</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Auto Renewal')}</b> <span class="pull-right float-end">{if
                            $d['auto_renewal']}yes{else}no
                            {/if}</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Created On')}</b> <span
                            class="pull-right float-end">{Lang::dateTimeFormat($d['created_at'])}</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Last Login')}</b> <span
                            class="pull-right float-end">{Lang::dateTimeFormat($d['last_login'])}</span>
                    </li>
                    {if $d['coordinates']}
                        <li class="list-group-item">
                            <b>{Lang::T('Coordinates')}</b> <span class="pull-right float-end">
                                <i class="glyphicon glyphicon-road ti ti-road"></i> <a style="color: black;"
                                    href="https://www.google.com/maps/dir//{$d['coordinates']}/"
                                    target="_blank">{Lang::T('Get Directions')}</a>
                            </span>
                            <div id="map" style="width: '100%'; height: 100px;"></div>
                        </li>
                    {/if}
                </ul>
                <div class="row">
                    <div class="col-xs-4 col-4">
                        <a href="{Text::url('customers/delete/', $d['id'], '&token=', $csrf_token)}" id="{$d['id']}"
                            class="btn btn-outline-danger w-100 btn-sm"
                            onclick="return ask(this, '{Lang::T('Delete')}?')"><i class="ti ti-trash" aria-hidden="true"></i> {Lang::T('Delete')}</a>
                    </div>
                    <div class="col-xs-8 col-8">
                        <a href="{Text::url('customers/edit/', $d['id'], '&token=', $csrf_token)}"
                            class="btn btn-outline-primary btn-sm w-100"><i class="ti ti-pencil" aria-hidden="true"></i> {Lang::T('Edit')}</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-lg-8 nux-profile-main">
        <div class="row g-3 nux-package-grid">
            {foreach $packages as $package}
                <div class="col-12 col-xl-6 nux-package-item">
                    <div class="box card box-{if $package['status']=='on'}success{else}danger{/if}">
                        <div class="box-body card-body nux-package-card">
                            <h4 class="card-title mb-3">{$package['type']} - {$package['namebp']} <span
                                    class="nux-live-status" data-online="{Lang::T('Online')}" data-offline="{Lang::T('Offline')}" data-error="{Lang::T('Check failed')}" api-get-text="{Text::url('autoload/customer_is_active/')}{$package['username']}/{$package['plan_id']}"></span>
                            </h4>
                            <ul class="list-group list-group-unbordered">
                                <li class="list-group-item">
                                    {Lang::T('Active')} <span class="pull-right float-end">{if
                        $package['status']=='on'}yes{else}no
                                    {/if}</span>
                            </li>
                            <li class="list-group-item">
                                {Lang::T('Type')} <span class="pull-right float-end">
                                    {if $package['prepaid'] eq yes}Prepaid{else}<b>{Lang::T('Postpaid')}</b>{/if}</span>
                            </li>
                            <li class="list-group-item">
                                {Lang::T('Bandwidth')} <span class="pull-right float-end">
                                    {$package['name_bw']}</span>
                            </li>
                            <li class="list-group-item">
                                {Lang::T('Created On')} <span
                                    class="pull-right float-end">{Lang::dateAndTimeFormat($package['recharged_on'],$package['recharged_time'])}</span>
                            </li>
                            <li class="list-group-item">
                                {Lang::T('Expires On')} <span class="pull-right float-end">{Lang::dateAndTimeFormat($package['expiration'],
                        $package['time'])}</span>
                            </li>
                            <li class="list-group-item">
                                {$package['routers']} <span class="pull-right float-end">{$package['method']}</span>
                            </li>
                        </ul>
                        <div class="row g-2 mt-2">
                            <div class="col-xs-6 col-6">
                                <a href="{Text::url('customers/deactivate/', $d['id'],'/',$package['plan_id'], '&token=', $csrf_token)}"
                                    id="{$d['id']}" class="btn btn-outline-danger w-100 btn-sm"
                                    onclick="return ask(this, '{Lang::T('This will deactivate Customer Plan, and make it expired')}')">{Lang::T('Deactivate')}</a>
                            </div>
                            <div class="col-xs-6 col-6">
                                <a href="{Text::url('customers/recharge/', $d['id'], '/', $package['plan_id'], '&token=', $csrf_token)}"
                                    class="btn btn-primary btn-sm w-100">{Lang::T('Recharge')}</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            {/foreach}
        </div>
        <div class="box card box-info">
            <ul class="nav nav-tabs">
                <li role="presentation" {if $v=='order' }class="active" {/if}><a
                        href="{Text::url('customers/view/', $d['id'], '/order')}">30 {Lang::T('Order History')}</a></li>
                <li role="presentation" {if $v=='activation' }class="active" {/if}><a
                        href="{Text::url('customers/view/', $d['id'], '/activation')}">30
                        {Lang::T('Activation History')}</a></li>
            </ul>
            <div class="table-responsive" >
                <table id="datatable" class="table table-vcenter table-hover nux-history-table nux-data-table">
                    {if Lang::arrayCount($activation)}
                        <thead>
                            <tr>
                                <th>{Lang::T('Invoice')}</th>
                                <th>{Lang::T('Plan Name')}</th>
                                <th>{Lang::T('Plan Price')}</th>
                                <th>{Lang::T('Dates')}</th>
                                <th>{Lang::T('Method')}</th>
                            </tr>
                        </thead>
                        <tbody>
                            {foreach $activation as $ds}
                                <tr onclick="window.location.href = '{Text::url('plan/view/', $ds['id'])}'"
                                    style="cursor:pointer;">
                                    <td><strong>{$ds['invoice']}</strong><div class="text-secondary small">{$ds['username']}</div></td>
                                    <td><strong>{$ds['plan_name']}</strong><div class="text-secondary small">{$ds['type']}</div></td>
                                    <td>{Lang::moneyFormat($ds['price'])}</td>
                                    <td><div class="nux-date-line"><span class="text-secondary">{Lang::T('Created')}</span>{Lang::dateAndTimeFormat($ds['recharged_on'],$ds['recharged_time'])}</div><div class="nux-date-line text-danger"><span class="text-secondary">{Lang::T('Expires')}</span>{Lang::dateAndTimeFormat($ds['expiration'],$ds['time'])}</div></td>
                                    <td>{$ds['method']}</td>
                                </tr>
                            {/foreach}
                        </tbody>
                    {/if}
                    {if Lang::arrayCount($order)}
                        <thead>
                            <tr>
                                <th>{Lang::T('Plan Name')}</th>
                                <th>{Lang::T('Gateway')} / {Lang::T('Routers')}</th>
                                <th>{Lang::T('Plan Price')}</th>
                                <th>{Lang::T('Dates')}</th>
                                <th>{Lang::T('Method')}</th>
                            </tr>
                        </thead>
                        <tbody>
                            {foreach $order as $ds}
                                <tr>
                                    <td><strong>{$ds['plan_name']}</strong><div class="small text-secondary">{$ds['payment_channel']}</div></td>
                                    <td>{$ds['gateway']}<div class="small text-secondary">{$ds['routers']}</div></td>
                                    <td>{Lang::moneyFormat($ds['price'])}</td>
                                    <td><div class="nux-date-line"><span class="text-secondary">{Lang::T('Created')}</span>{Lang::dateTimeFormat($ds['created_date'])}</div><div class="nux-date-line text-danger"><span class="text-secondary">{Lang::T('Expires')}</span>{Lang::dateTimeFormat($ds['expired_date'])}</div>{if $ds['status']!=1}<div class="nux-date-line text-success"><span class="text-secondary">{Lang::T('Paid')}</span>{Lang::dateTimeFormat($ds['paid_date'])}</div>{/if}</td>
                                    <td>{if $ds['status']==1}{Lang::T('UNPAID')}
                                        {elseif $ds['status']==2}{Lang::T('PAID')}
                                        {elseif $ds['status']==3}{$_L['FAILED']}
                                        {elseif $ds['status']==4}{Lang::T('CANCELED')}
                                        {elseif $ds['status']==5}{Lang::T('UNKNOWN')}
                                        {/if}</td>
                                </tr>
                            {/foreach}
                        </tbody>
                    {/if}
                </table>
            </div>
            {include file="pagination.tpl"}
        </div>
    </div>
</div>
<div class="row g-2 mt-3">
    <div class="col-xs-6 col-6 col-md-3">
        <a href="{Text::url('customers/list')}" class="btn btn-primary btn-sm btn-block w-100">{Lang::T('Back')}</a>
    </div>
    <div class="col-xs-6 col-6 col-md-3">
        <a href="{Text::url('customers/sync/', $d['id'], '&token=', $csrf_token)}"
            onclick="return ask(this, '{Lang::T('This will sync Customer to Mikrotik')}?')"
            class="btn btn-info btn-sm btn-block w-100">{Lang::T('Sync')}</a>
    </div>
    <div class="col-xs-6 col-6 col-md-3">
        <a href="{Text::url('message/send/', $d['id'], '&token=', $csrf_token)}"
            class="btn btn-success btn-sm btn-block w-100">
            {Lang::T('Send Message')}
        </a>
    </div>
    <div class="col-xs-6 col-6 col-md-3">
        <a href="{Text::url('customers/login/', $d['id'], '&token=', $csrf_token)}" target="_blank"
            class="btn btn-warning btn-sm btn-block w-100">
            {Lang::T('Login as Customer')}
        </a>
    </div>
</div>

{if $d['coordinates']}
    {literal}
        <script src="https://unpkg.com/leaflet@1.9.3/dist/leaflet.js"></script>
        <script>
            function setupMap(lat, lon) {
                var map = L.map('map').setView([lat, lon], 17);
                L.tileLayer('https://{s}.google.com/vt/lyrs=m&hl=en&x={x}&y={y}&z={z}&s=Ga', {
                subdomains: ['mt0', 'mt1', 'mt2', 'mt3'],
                    maxZoom: 20
            }).addTo(map);
            var marker = L.marker([lat, lon]).addTo(map);
            }
            window.onload = function() {
                {/literal}setupMap({$d['coordinates']});{literal}
            }
        </script>
    {/literal}
{/if}
{include file="sections/footer.tpl"}
