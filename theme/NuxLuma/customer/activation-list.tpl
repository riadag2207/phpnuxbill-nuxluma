{include file="customer/header.tpl"}
<!-- user-activation-list -->

<div class="row">
    <div class="col-sm-12">
        <div class="panel card mb20 mb-3 panel-hovered panel-primary">
            <div class="panel-heading card-header">{Lang::T('Transaction History List')}</div>
            <div class="panel-body card-body">
                <div class="table-responsive">
                    <table id="datatable" class="table table-vcenter table-hover nux-data-table nux-customer-history-table">
                        <thead><tr><th>{Lang::T('Invoice')}</th><th>{Lang::T('Package Name')}</th><th>{Lang::T('Package Price')}</th><th>{Lang::T('Dates')}</th><th>{Lang::T('Method')}</th></tr></thead>
                        <tbody>
                            {foreach $d as $ds}
                                <tr onclick="window.location.href = '{Text::url('voucher/invoice/')}{$ds.id|escape:'html'}'" style="cursor: pointer;">
                                    <td>{$ds.invoice|escape:'html'}</td><td>{$ds.plan_name|escape:'html'}<div class="small text-secondary">{$ds.type|escape:'html'}</div></td><td>{Lang::moneyFormat($ds.price)}</td><td><div class="nux-table-date"><span>{Lang::T('Created')}</span> {Lang::dateAndTimeFormat($ds.recharged_on, $ds.recharged_time)}</div><div class="nux-table-date"><span>{Lang::T('Expires')}</span> {Lang::dateAndTimeFormat($ds.expiration, $ds.time)}</div></td><td>{$ds.method|escape:'html'}</td>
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
