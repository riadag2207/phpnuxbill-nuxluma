{include file="sections/header.tpl"}

<div class="row">
    <div class="col-sm-12">
        <div class="panel card panel-hovered mb20 mb-3 panel-primary">
            <div class="panel-heading card-header justify-content-between"><span class="card-title">{Lang::T('PPPOE Package')}</span>
                <div class="btn-group ms-auto">
                    <a class="btn btn-primary btn-xs btn-sm" title="save" href="{Text::url('')}services/sync/pppoe"
                        onclick="return ask(this, '{Lang::T('This will sync/send PPPOE plan to Mikrotik')}?')"><span
                            class="glyphicon glyphicon-refresh ti ti-refresh" aria-hidden="true"></span> sync</a>
                </div>
            </div>
            <form id="site-search" method="post" action="{Text::url('')}services/pppoe">
                <div class="panel-body card-body">
                    <div class="nux-plan-filters">
                        <div class="nux-filter-field"><label class="form-label" for="planSearch">{Lang::T('Search by Name')}</label>
                            <div class="input-group">
                                <div class="input-group-btn">
                                    <a class="btn btn-outline-secondary" aria-label="{Lang::T('Clear Search Query')}" title="Clear Search Query"
                                        href="{Text::url('')}services/pppoe"><span
                                            class="glyphicon glyphicon-remove-circle ti ti-circle-x"></span></a>
                                </div>
                                <input type="text" name="name" id="planSearch" class="form-control"
                                    placeholder="{Lang::T('Search by Name')}...">
                            </div>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="type1">{Lang::T('Payment Type')}</label><select class="form-select" id="type1" name="type1">
                                <option value="">{Lang::T('Prepaid')} &amp; {Lang::T('Postpaid')}</option>
                                <option value="yes" {if $type1 eq 'yes' }selected{/if}>{Lang::T('Prepaid')}</option>
                                <option value="no" {if $type1 eq 'no' }selected{/if}>{Lang::T('Postpaid')}</option>
                            </select>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="type2">{Lang::T('Type')}</label><select class="form-select" id="type2" name="type2">
                                <option value="">{Lang::T('Type')}</option>
                                {foreach $type2s as $t}
                                    <option value="{$t}" {if $type2 eq $t }selected{/if}>{Lang::T($t)}
                                    </option>
                                {/foreach}
                            </select>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="bandwidth">{Lang::T('Bandwidth')}</label><select class="form-select" id="bandwidth" name="bandwidth">
                                <option value="">Bandwidth</option>
                                {foreach $bws as $b}
                                    <option value="{$b['id']}" {if $bandwidth eq $b['id'] }selected{/if}>
                                        {$b['name_bw']}
                                    </option>
                                {/foreach}
                            </select>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="type3">{Lang::T('Category')}</label><select class="form-select" id="type3" name="type3">
                                <option value="">{Lang::T('Category')}</option>
                                {foreach $type3s as $t}
                                    <option value="{$t}" {if $type3 eq $t }selected{/if}>{$t}
                                    </option>
                                {/foreach}
                            </select>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="valid">{Lang::T('Validity')}</label><select class="form-select" id="valid" name="valid">
                                <option value="">{Lang::T('Validity')}</option>
                                {foreach $valids as $v}
                                    <option value="{$v}" {if $valid eq $v }selected{/if}>{$v}
                                    </option>
                                {/foreach}
                            </select>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="router">{Lang::T('Location')}</label><select class="form-select" id="router" name="router">
                                <option value="">{Lang::T('Location')}</option>
                                {foreach $routers as $r}
                                    <option value="{$r}" {if $router eq $r }selected{/if}>{$r}</option>
                                {/foreach}
                                <option value="radius" {if $router eq 'radius' }selected{/if}>Radius</option>
                            </select>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="device">{Lang::T('Device')}</label><select class="form-select" id="device" name="device">
                                <option value="">{Lang::T('Device')}</option>
                                {foreach $devices as $r}
                                    <option value="{$r}" {if $device eq $r }selected{/if}>{$r}</option>
                                {/foreach}
                            </select>
                        </div>
                        <div class="nux-filter-field">
                            <label class="form-label" for="status">{Lang::T('Status')}</label><select class="form-select" id="status" name="status">
                                <option value="-">{Lang::T('Status')}</option>
                                <option value="1" {if $status eq '1' }selected{/if}>{Lang::T('Enabled')}</option>
                                <option value="0" {if $status eq '0' }selected{/if}>{Lang::T('Disable')}</option>
                            </select>
                        </div>
                        <div class="nux-filter-field nux-filter-action">
                            <button class="btn btn-primary w-100" type="submit"><i class="ti ti-search" aria-hidden="true"></i> {Lang::T('Search')}</button>
                        </div>
                        <div class="nux-filter-field nux-filter-action">
                            <a href="{Text::url('')}services/pppoe-add" class="btn btn-primary btn-block w-100"
                                title="{Lang::T('New Service Plan')}"><i class="ti ti-plus" aria-hidden="true"></i> {Lang::T('Add')}</a>
                        </div>
                    </div>
                </div>
            </form>
            <div class="table-responsive">
                <div style="margin-left: 5px; margin-right: 5px;">
                    <table class="table table-vcenter table-hover nux-plan-table nux-data-table">
                        <thead><tr><th>{Lang::T('Internet Plan')}</th><th>{Lang::T('Type')}</th><th><a href="{Text::url('bandwidth/list')}">Bandwidth</a> / <a href="{Text::url('pool/list')}">{Lang::T('IP Pool')}</a></th><th>{Lang::T('Price')} / {Lang::T('Validity')}</th><th>{Lang::T('Location')} / {Lang::T('Device')}</th><th>{Lang::T('Expired')}</th><th>{Lang::T('Manage')}</th></tr></thead>
                        <tbody>
                            {foreach $d as $ds}
                                <tr {if $ds['enabled'] !=1}class="danger" title="disabled" {/if}>
                                    <td><strong>{$ds['name_plan']}</strong><div class="text-secondary small nux-plan-subvalue">ID {$ds['id']}</div></td><td>{$ds['plan_type']} {if $ds['prepaid'] !=
                                        'yes'}<b>{Lang::T('Postpaid')}</b>
                                    {else}
                                        {Lang::T('Prepaid')}
                                    {/if}</td><td>{$ds['name_bw']}<div class="text-secondary small nux-plan-subvalue">{Lang::T('IP Pool')}: {$ds['pool']}</div></td><td>{Lang::moneyFormat($ds['price'])}{if !empty($ds['price_old'])}
                                        <sup
                                            style="text-decoration: line-through; color: red">{Lang::moneyFormat($ds['price_old'])}</sup>
                                    {/if}<div class="text-secondary small nux-plan-subvalue">{$ds['validity']} {$ds['validity_unit']}</div></td><td>{if $ds['is_radius']}
                                        <span class="label badge label-primary bg-primary text-white">RADIUS</span>
                                    {else}
                                        {if $ds['routers']!=''}
                                            <a href="{Text::url('routers/edit/0&name=')}{$ds['routers']}">{$ds['routers']}</a>
                                        {/if}
                                    {/if}<div class="text-secondary small nux-plan-subvalue">{$ds['device']}</div></td><td>{if $ds['plan_expired']}<a
                                        href="{Text::url('')}services/pppoe-edit/{$ds['plan_expired']}">{Lang::T('Yes')}</a>{else}{Lang::T('No')}
                                    {/if}<div class="text-secondary small nux-plan-subvalue">{if $ds['prepaid'] == no}{$ds['expired_date']}{/if}</div></td><td><div class="nux-plan-row-actions">
                                    <a href="{Text::url('')}services/pppoe-edit/{$ds['id']}"
                                        class="btn btn-outline-primary btn-sm">{Lang::T('Edit')}</a>
                                    <a href="{Text::url('')}services/pppoe-delete/{$ds['id']}"
                                        onclick="return ask(this, '{Lang::T('Delete')}?')" id="{$ds['id']}"
                                        class="btn btn-outline-danger btn-icon btn-sm" aria-label="{Lang::T('Delete')}"><i class="glyphicon glyphicon-trash ti ti-trash"></i></a>
                                </div></td>
                            </tr>
                            {/foreach}
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="panel-footer card-footer">
                {include file="pagination.tpl"}
                <div class="alert alert-info nux-help-alert" id="callout-navbar-role">
                    <h4>{Lang::T('Create expired Internet Plan')}</h4>
                    <p>{Lang::T('When customer expired, you can move it to Expired Internet Plan')}</p>
                </div>
            </div>
        </div>
    </div>
</div>

{include file="sections/footer.tpl"}