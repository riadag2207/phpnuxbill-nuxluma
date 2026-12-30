{include file="sections/header.tpl"}

<div class="nux-legacy-plan card">
    <div class="card-header justify-content-between"><h3 class="card-title">{Lang::T('Hotspot Plans')}</h3><div class="card-actions"><form method="post" action="{Text::url('services/sync/hotspot')}" style="display:contents">
                <input type="hidden" name="csrf_token" value="{$csrf_token}">
                <button type="button" class="btn btn-primary btn-sm" title="{Lang::T('Sync')}"
                    onclick="return ask(this, '{Lang::T('This will sync/send hotspot package to Mikrotik')}?')"><i class="fa fa-refresh" aria-hidden="true"></i> {Lang::T('Sync')}</button>
            </form></div></div>
    <div class="card-body">
        <form id="site-search" class="row g-3 align-items-end nux-plan-filter" method="post" action="{Text::url('services/hotspot/')}">
            <div class="col-12 col-sm-6 col-xl-3"><label class="form-label" for="plan-search">{Lang::T('Search by Name')}</label><div class="input-group"><a href="{Text::url('services/hotspot')}" class="btn btn-outline-secondary btn-icon" title="{Lang::T('Clear Search Query')}" aria-label="{Lang::T('Clear Search Query')}"><i class="ti ti-circle-x" aria-hidden="true"></i></a><input class="form-control" id="plan-search" type="search" autocomplete="off" name="name" value="{$name|escape}" placeholder="{Lang::T('Search by Name')}..." aria-label="{Lang::T('Search by Name')}"></div></div>
            <label class="col-12 col-sm-6 col-xl-3 mb-0"><span class="form-label">{Lang::T('Payment Type')}</span>
                <select class="form-select" id="type1" name="type1">
                    <option value="">{Lang::T('Prepaid')} &amp; {Lang::T('Postpaid')}</option>
                    <option value="yes" {if $type1 eq 'yes' }selected{/if}>{Lang::T('Prepaid')}</option>
                    <option value="no" {if $type1 eq 'no' }selected{/if}>{Lang::T('Postpaid')}</option>
                </select>
            </label>
            <label class="col-12 col-sm-6 col-xl-3 mb-0"><span class="form-label">{Lang::T('Type')}</span>
                <select class="form-select" id="type2" name="type2">
                    <option value="">{Lang::T('All')}</option>
                    {foreach $type2s as $t}
                    <option value="{$t|escape}" {if $type2 eq $t }selected{/if}>{Lang::T($t)}</option>
                    {/foreach}
                </select>
            </label>
            <label class="col-12 col-sm-6 col-xl-3 mb-0"><span class="form-label">{Lang::T('Bandwidth')}</span>
                <select class="form-select" id="bandwidth" name="bandwidth">
                    <option value="">{Lang::T('All')}</option>
                    {foreach $bws as $b}
                    <option value="{$b['id']|escape}" {if $bandwidth eq $b['id'] }selected{/if}>{$b['name_bw']|escape}</option>
                    {/foreach}
                </select>
            </label>
            <label class="col-12 col-sm-6 col-xl-3 mb-0"><span class="form-label">{Lang::T('Category')}</span>
                <select class="form-select" id="type3" name="type3">
                    <option value="">{Lang::T('All')}</option>
                    {foreach $type3s as $t}
                    <option value="{$t|escape}" {if $type3 eq $t }selected{/if}>{$t|escape}</option>
                    {/foreach}
                </select>
            </label>
            <label class="col-12 col-sm-6 col-xl-3 mb-0"><span class="form-label">{Lang::T('Validity')}</span>
                <select class="form-select" id="valid" name="valid">
                    <option value="">{Lang::T('All')}</option>
                    {foreach $valids as $v}
                    <option value="{$v|escape}" {if $valid eq $v }selected{/if}>{$v|escape}</option>
                    {/foreach}
                </select>
            </label>
            <label class="col-12 col-sm-6 col-xl-3 mb-0"><span class="form-label">{Lang::T('Location')}</span>
                <select class="form-select" id="router" name="router">
                    <option value="">{Lang::T('All')}</option>
                    {foreach $routers as $r}
                    <option value="{$r|escape}" {if $router eq $r }selected{/if}>{$r|escape}</option>
                    {/foreach}
                    <option value="radius" {if $router eq 'radius' }selected{/if}>Radius</option>
                </select>
            </label>
            <label class="col-12 col-sm-6 col-xl-3 mb-0"><span class="form-label">{Lang::T('Device')}</span>
                <select class="form-select" id="device" name="device">
                    <option value="">{Lang::T('All')}</option>
                    {foreach $devices as $r}
                    <option value="{$r|escape}" {if $device eq $r }selected{/if}>{$r|escape}</option>
                    {/foreach}
                </select>
            </label>
            <label class="col-12 col-sm-6 col-xl-3 mb-0"><span class="form-label">{Lang::T('Status')}</span>
                <select class="form-select" id="status" name="status">
                    <option value="-">{Lang::T('All')}</option>
                    <option value="1" {if $status eq '1' }selected{/if}>{Lang::T('Active')}</option>
                    <option value="0" {if $status eq '0' }selected{/if}>{Lang::T('Not Active')}</option>
                </select>
            </label>
            <div class="col-12 col-sm-6 col-xl-3"><button class="btn btn-primary w-100" type="submit"><i class="ti ti-search" aria-hidden="true"></i> {Lang::T('Search')}</button></div><div class="col-12 col-sm-6 col-xl-3"><a class="btn btn-primary w-100" href="{Text::url('services/add')}" title="{Lang::T('New Service Package')}"><i class="ti ti-plus" aria-hidden="true"></i> {Lang::T('Add')}</a></div>
        </form>
    </div>
    <div class="table-responsive nux-plan-table-wrap">
        <table class="table table-vcenter card-table table-hover table-mobile-md table-with-loader nux-legacy-plan-table">
        <thead><tr>
            <th>{Lang::T('Internet Package')}</th><th>{Lang::T('Type')} / {Lang::T('Category')}</th><th><a href="{Text::url('bandwidth/list')}">{Lang::T('Bandwidth')}</a> / {Lang::T('Limit')}</th>
            <th>{Lang::T('Price')} / {Lang::T('Validity')}</th><th><a href="{Text::url('routers/list')}">{Lang::T('Location')}</a> / {Lang::T('Device')}</th>
            <th>{Lang::T('Expired')}</th><th>{Lang::T('Manage')}</th>
        </tr></thead><tbody>
            {foreach $d as $ds}<tr>
                <td data-label="{Lang::T('Internet Package')}"><div class="fw-medium">{$ds['name_plan']|escape}</div><div class="text-secondary small">ID {$ds['id']|escape}</div>{if $ds['enabled'] != 1}<span class="badge bg-red-lt text-red">{Lang::T('Disabled')}</span>{/if}</td>
                <td data-label="{Lang::T('Type')} / {Lang::T('Category')}">{if $ds['prepaid'] eq 'yes'}{Lang::T('Prepaid')}{else}{Lang::T('Postpaid')}{/if} {$ds['plan_type']|escape}<div class="text-secondary small">{$ds['typebp']|escape}</div></td>
                <td data-label="{Lang::T('Bandwidth')}">{$ds['name_bw']|escape}<div class="text-secondary small">{Lang::T('Time')}: {$ds['time_limit']|escape} {$ds['time_unit']|escape}</div><div class="text-secondary small">{Lang::T('Data')}: {$ds['data_limit']|escape} {$ds['data_unit']|escape}</div></td>
                <td data-label="{Lang::T('Price')} / {Lang::T('Validity')}">{Lang::moneyFormat($ds['price'])}{if !empty($ds['price_old'])}<div class="text-secondary small text-decoration-line-through">{Lang::moneyFormat($ds['price_old'])}</div>{/if}<div class="text-secondary small">{$ds['validity']|escape} {$ds['validity_unit']|escape}</div>{if $ds['prepaid'] eq 'no'}<div class="text-secondary small">{$ds['expired_date']|escape}</div>{/if}</td>
                <td data-label="{Lang::T('Location')} / {Lang::T('Device')}">{if $ds['is_radius']}RADIUS{elseif $ds['routers'] != ''}<a href="{Text::url('routers/edit/0&name=')}{$ds['routers']|escape:'url'}">{$ds['routers']|escape}</a>{/if}<div class="text-secondary small">{$ds['device']|escape}</div></td>
                <td data-label="{Lang::T('Expired')}">{if $ds['plan_expired']}<a href="{Text::url('services/edit/', $ds['plan_expired'])}">{Lang::T('Yes')}</a>{else}{Lang::T('No')}{/if}</td>
                <td data-label="{Lang::T('Manage')}"><div class="d-inline-flex gap-2">
                    <a href="{Text::url('services/edit/', $ds['id'])}" class="btn btn-outline-primary btn-sm">{Lang::T('Edit')}</a>
                    <a href="{Text::url('services/delete/', $ds['id'])}" class="btn btn-outline-danger btn-sm btn-icon" aria-label="{Lang::T('Delete')}" title="{Lang::T('Delete')}" onclick="return ask(this, '{Lang::T('Delete')}?')"><i class="ti ti-trash" aria-hidden="true"></i></a>
                </div></td>
            </tr>{foreachelse}<tr><td colspan="7"><div class="empty p-4"><div class="empty-title">{Lang::T('No plans found')}</div><a href=+add[0]+ class="btn btn-primary mt-2">{Lang::T('Add')}</a></div></td></tr>{/foreach}
        </tbody></table>
    </div>
    <div class="card-footer">
      {include file="pagination.tpl"}
      <div class="alert alert-info mb-0 mt-2" id="callout-navbar-role"><div class="fw-medium">{Lang::T('Create expired Internet Package')}</div><div>{Lang::T('When customer expired, you can move it to Expired Internet Package')}</div></div>
    </div>
</div>

{include file="sections/footer.tpl"}
