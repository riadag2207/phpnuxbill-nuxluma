{include file="sections/header.tpl"}


<div class="row">
    <div class="col-sm-5">
        <div class="panel card panel-hovered mb20 mb-3 panel-primary">
            <div class="panel-heading card-header">
                {$pg['gateway_trx_id']}
            </div>
            <div class="panel-body card-body">
                <ul class="list-group list-group-unbordered">
                    <li class="list-group-item">
                        <b>{Lang::T('TRX ID')}</b> <span class="pull-right float-end">&nbsp;{$pg['id']}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Invoice')}</b> <span class="pull-right float-end">&nbsp;
                            <a href="{Text::url('reports/activation&q=')}{$pg['trx_invoice']}"
                                class="text-black text-body">{$pg['trx_invoice']}</a>
                            &nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Status')}</b> <span
                            class="pull-right float-end">&nbsp;{if $pg['status'] == 1}UNPAID{elseif $pg['status'] == 2}PAID{elseif $pg['status'] == 3}FAILED{else}CANCELED{/if}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Username')}</b>
                        <span class="pull-right float-end">&nbsp;<a href="{Text::url('customers/viewu/')}{$pg['username']}"
                                class="text-black text-body">{$pg['username']}</a>&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Plan Name')}</b> <span class="pull-right float-end">&nbsp;{$pg['plan_name']}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Routers')}</b> <span class="pull-right float-end">&nbsp;{$pg['routers']}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Price')}</b> <span
                            class="pull-right float-end">&nbsp;{Lang::moneyFormat($pg['price'])}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Payment Link')}</b> <span class="pull-right float-end">&nbsp;{if $pg['pg_url_payment']}
                                <a href="{$pg['pg_url_payment']}" target="_blank" class="btn btn-xs btn-sm btn-default btn-outline-secondary"
                                    rel="noopener noreferrer">open</a>
                            {/if}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Channel')}</b> <span class="pull-right float-end">&nbsp;{$pg['payment_method']} -
                            {$pg['payment_channel']}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Created')}</b> <span
                            class="pull-right float-end">&nbsp;{if $pg['created_date'] != null}{Lang::dateTimeFormat($pg['created_date'])}{/if}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Expired')}</b> <span
                            class="pull-right float-end">&nbsp;{if $pg['expired_date'] != null}{Lang::dateTimeFormat($pg['expired_date'])}{/if}&nbsp;</span>
                    </li>
                    <li class="list-group-item">
                        <b>{Lang::T('Paid')}</b> <span
                            class="pull-right float-end">&nbsp;{if $pg['paid_date'] != null}{Lang::dateTimeFormat($pg['paid_date'])}{/if}&nbsp;</span>
                    </li>
                </ul>
            </div>
        </div>
    </div>
</div>

<div class="panel card panel-hovered mb20 mb-3 panel-primary">
    <div class="panel-heading card-header">
        {Lang::T('Response when request payment')}
    </div>
    <div class="table-responsive">
        <table class="table table-sm table-vcenter table-hover nux-data-table">
            {foreach $pg['pg_request'] as $k => $v}
                <tr>
                    <td>{$k}</td>
                    <td>{$v}</td>
                </tr>
            {/foreach}
        </table>
    </div>
</div>
<div class="panel card panel-hovered mb20 mb-3 panel-primary">
    <div class="panel-heading card-header">
        {Lang::T('Response when payment PAID')}
    </div>
    <div class="table-responsive">
        <table class="table table-sm table-vcenter table-hover nux-data-table">
            {foreach $pg['pg_paid_response'] as $k => $v}
                <tr>
                    <td>{$k}</td>
                    <td>{$v}</td>
                </tr>
            {/foreach}
        </table>
    </div>
</div>

{include file="sections/footer.tpl"}