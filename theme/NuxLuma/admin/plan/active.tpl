{include file="sections/header.tpl"}

<div class="row">
    <div class="col-sm-12">
        <div class="panel card panel-hovered mb20 mb-3 panel-primary">
            <div class="panel-heading card-header"><h3 class="card-title">{Lang::T('Active Customers')}</h3>
                {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                    <div class="btn-group pull-right float-end">
                        <a class="btn btn-primary btn-xs btn-sm" title="save" href="{Text::url('')}plan/sync"
                            onclick="return ask(this, '{Lang::T("This will sync dan send Customer active package to Mikrotik")}?')"><span
                                class="glyphicon glyphicon-refresh ti ti-refresh" aria-hidden="true"></span> {Lang::T("Sync")}</a>
                    </div>
                    {* <div class="btn-group pull-right float-end">
                    <a class="btn btn-info btn-xs btn-sm" title="save" href="{Text::url('plan/csv',$append_url)}"
                        onclick="return ask(this, '{Lang::T("This will export to CSV?")}')"><span class="glyphicon glyphicon-download ti ti-download"
                            aria-hidden="true"></span> CSV</a>
                </div> *}
                {/if}
            </div>
            <form id="site-search" method="post" action="{Text::url('')}plan/list/">
                <div class="panel-body card-body">
                    <div class="nux-active-filters">
                        <div class="nux-filter-field"><label class="form-label" for="activeSearch">{Lang::T('Search')}</label>
                            <div class="input-group">
                                <div class="input-group-btn">
                                    <a class="btn btn-outline-secondary" aria-label="{Lang::T('Clear Search Query')}" title="Clear Search Query"
                                        href="{Text::url('')}plan/list"><span
                                            class="glyphicon glyphicon-remove-circle ti ti-circle-x"></span></a>
                                </div>
                                <input type="text" name="search" id="activeSearch" class="form-control"
                                    placeholder="{Lang::T("Search")}..." value="{$search}">
                            </div>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="router">{Lang::T('Location')}</label><select class="form-control form-select" id="router" name="router">
                                <option value="">{Lang::T("Location")}</option>
                                {foreach $routers as $r}
                                    <option value="{$r}" {if $router eq $r }selected{/if}>{$r}
                                    </option>
                                {/foreach}
                            </select>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="plan">{Lang::T('Plan Name')}</label><select class="form-control form-select" id="plan" name="plan">
                                <option value="">{Lang::T("Plan Name")}</option>
                                {foreach $plans as $p}
                                    <option value="{$p['id']}" {if $plan eq $p['id'] }selected{/if}>{$p['name_plan']}
                                    </option>
                                {/foreach}
                            </select>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="status">{Lang::T('Status')}</label><select class="form-control form-select" id="status" name="status">
                                <option value="-">{Lang::T("Status")}</option>
                                <option value="on" {if $status eq 'on' }selected{/if}>{Lang::T("Active")}</option>
                                <option value="off" {if $status eq 'off' }selected{/if}>{Lang::T("Expired")}</option>
                            </select>
                        </div>
                        <div class="nux-filter-field nux-filter-action">
                            <button class="btn btn-primary w-100" type="submit"><i class="ti ti-search" aria-hidden="true"></i> {Lang::T('Search')}</button>
                        </div>
                        <div class="nux-filter-field nux-filter-action">
                            <a href="{Text::url('')}plan/recharge" class="btn btn-primary btn-block w-100"><i
                                    class="ion ion-android-add ti ti-plus">
                                </i> {Lang::T("Recharge Account")}</a>
                        </div>
                    </div>
                </div>
            </form>
            <div class="table-responsive">
                <div>
                    <table id="datatable" class="table table-vcenter table-hover nux-data-table nux-active-table">
                        <thead><tr><th>{Lang::T('Customer')}</th><th>{Lang::T('Internet Plan')}</th><th>{Lang::T('Created On')}</th><th>{Lang::T('Expires On')}</th><th>{Lang::T('Method')} / <a href="{Text::url('')}routers/list">{Lang::T('Location')}</a></th><th>{Lang::T('Manage')}</th></tr></thead>
                        <tbody>
                            {foreach $d as $ds}
                                <tr {if $ds['status']=='off' }class="danger" {/if}>
                                    <td><strong>{$ds['fullname']|escape:'html'}</strong><div class="text-secondary small nux-table-sub">{if $ds['customer_id'] == '0'}
                                            <a
                                                href="{Text::url('plan/voucher/&search=')}{$ds['username']}">{$ds['username']}</a>
                                        {else}
                                            <a href="{Text::url('customers/viewu/')}{$ds['username']}">{$ds['username']}</a>
                                        {/if}</div></td><td>{if $ds['type'] == 'Hotspot'}
                                            <a href="{Text::url('')}services/edit/{$ds['plan_id']}">{$ds['namebp']}</a>
                                            <span
                                                class="nux-live-status" data-online="{Lang::T('Online')}" data-offline="{Lang::T('Offline')}" data-error="{Lang::T('Check failed')}" api-get-text="{Text::url('')}autoload/customer_is_active/{$ds['username']}/{$ds['plan_id']}"></span>
                                        {elseif $ds['type'] == 'PPPOE'}
                                            <a href="{Text::url('')}services/pppoe-edit/{$ds['plan_id']}">{$ds['namebp']}</a>
                                            <span
                                                class="nux-live-status" data-online="{Lang::T('Online')}" data-offline="{Lang::T('Offline')}" data-error="{Lang::T('Check failed')}" api-get-text="{Text::url('')}autoload/customer_is_active/{$ds['username']}/{$ds['plan_id']}"></span>
                                        {elseif $ds['type'] == 'VPN'}
                                            <a href="{Text::url('')}services/vpn-edit/{$ds['plan_id']}">{$ds['namebp']}</a>
                                        {/if}

                                    <div class="text-secondary small nux-table-sub">{$ds['type']}</div></td><td>{Lang::dateAndTimeFormat($ds['recharged_on'],$ds['recharged_time'])}</td><td>{Lang::dateAndTimeFormat($ds['expiration'],$ds['time'])}</td><td>{$ds['method']}<div class="text-secondary small nux-table-sub">{$ds['routers']}</div></td><td><div class="nux-row-buttons">
                                        <a href="{Text::url('')}plan/edit/{$ds['id']}" class="btn btn-outline-primary btn-xs btn-sm">{Lang::T("Edit")}</a>
                                        {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                                            <a href="{Text::url('')}plan/delete/{$ds['id']}" id="{$ds['id']}"
                                                onclick="return ask(this, '{Lang::T("Delete")}?')"
                                                class="btn btn-outline-danger btn-xs btn-sm"><i class="glyphicon glyphicon-trash ti ti-trash"></i></a>
                                        {/if}
                                        {if $ds['status']=='off' && $_c['extend_expired']}
                                            <a href="javascript:extend('{$ds['id']}')"
                                                class="btn btn-info btn-xs btn-sm">{Lang::T("Extend")}</a>
                                        {/if}
                                    </div></td>
                                </tr>
                            {/foreach}
                        </tbody>
                    </table>
                </div>
            </div>
            {include file="pagination.tpl"}
        </div>
    </div>
</div>

<script>
    function extend(idP) {
        var res = prompt("Extend for many days?", "3");
        if (res) {
            if (confirm("Extend for " + res + " days?")) {
                window.location.href = "{Text::url('plan/extend/')}" + idP + "/" + res + "{Text::isQA('? or &')}stoken={App::getToken()}";
            }
        }
    }
</script>

{include file="sections/footer.tpl"}
