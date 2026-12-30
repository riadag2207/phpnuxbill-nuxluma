{include file="customer/header.tpl"}
<!-- user-orderHistory -->

<div class="row">
    <div class="col-sm-12">
        <div class="panel card mb20 mb-3 panel-hovered panel-primary">
            <div class="panel-heading card-header">{Lang::T('Order History')}</div>
            <div class="panel-body card-body">
                <div class="table-responsive">
                    <table id="datatable" class="table table-vcenter table-hover nux-data-table nux-customer-history-table">
                        <thead><tr><th>{Lang::T('Package Name')} / {Lang::T('Location')}</th><th>{Lang::T('Payment Method')}</th><th>{Lang::T('Package Price')}</th><th>{Lang::T('Dates')}</th><th>{Lang::T('Status')}</th></tr></thead>
                        <tbody>
                            {foreach $d as $ds}
                                <tr>
                                    <td><a href="{Text::url('order/view/')}{$ds['id']}">{$ds['plan_name']}</a><div class="small text-secondary">{$ds['routers']}</div></td><td>{$ds['gateway']}<div class="small text-secondary">{$ds['payment_channel']}</div></td><td>{Lang::moneyFormat($ds['price'])}</td><td><div class="nux-table-date"><span>{Lang::T('Created')}</span> {date("{$_c['date_format']} H:i",
                                        strtotime($ds['created_date']))}</div><div class="nux-table-date"><span>{Lang::T('Expires')}</span> {if strtotime($ds['expired_date']) > 0}{date("{$_c['date_format']} H:i",
                                        strtotime($ds['expired_date']))}{else}—{/if}</div><div class="nux-table-date"><span>{Lang::T('Paid')}</span> {if strtotime($ds['paid_date']) > 0 && $ds['status']!=1}{if $ds['status']!=1}{date("{$_c['date_format']} H:i",
                                        strtotime($ds['paid_date']))}{/if}{else}—{/if}</div></td><td><span class="badge {if $ds['status']==2}bg-green-lt text-green{elseif $ds['status']==1}bg-yellow-lt text-yellow{elseif $ds['status']==3 || $ds['status']==4}bg-red-lt text-red{else}bg-secondary-lt text-secondary{/if}">{if $ds['status']==1}{Lang::T('UNPAID')}
                                        {elseif $ds['status']==2}{Lang::T('PAID')}
                                        {elseif $ds['status']==3}{$_L['FAILED']}
                                        {elseif $ds['status']==4}{Lang::T('CANCELED')}
                                        {elseif $ds['status']==5}{Lang::T('UNKNOWN')}
                                        {/if}</span></td>
                                </tr>
                            {/foreach}
                        </tbody>
                    </table>
                </div>
                {include file="pagination.tpl"}
            </div>
        </div>
    </div>
</div>


{include file="customer/footer.tpl"}