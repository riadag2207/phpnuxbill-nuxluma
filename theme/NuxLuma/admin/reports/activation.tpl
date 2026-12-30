{include file="sections/header.tpl"}
<!-- pool -->
<div class="row">
    <div class="col-sm-12">
        <div class="panel card panel-hovered mb20 mb-3 panel-primary">
            <div class="panel-heading card-header">
                <h3 class="card-title">{Lang::T('Activation History')}</h3>
            </div>
            <div class="panel-body card-body">
                <div class="nux-list-toolbar mb-3">
                    <div class="nux-list-search">
                        <form id="site-search" method="post" action="{Text::url('')}reports/activation">
                            <div class="input-group">
                                <div class="input-group-addon input-group-text">
                                    <span class="fa fa-search ti ti-search"></span>
                                </div>
                                <input type="text" name="q" class="form-control" value="{$q}"
                                    placeholder="{Lang::T('Invoice')}...">
                                <div class="input-group-btn">
                                    <button class="btn btn-primary" type="submit">{Lang::T('Search')}</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
                <div class="table-responsive">
                    <table id="datatable" class="table table-vcenter table-hover nux-data-table">
                        <thead><tr><th>{Lang::T('Invoice')}</th><th>{Lang::T('Customer')}</th><th>{Lang::T('Internet Plan')}</th><th>{Lang::T('Plan Price')}</th><th>{Lang::T('Dates')}</th><th>{Lang::T('Method')}</th></tr></thead>
                        <tbody>
                            {foreach $activation as $ds}
                                <tr>
                                    <td><a href="{Text::url('')}plan/view/{$ds['id']}">{$ds['invoice']}</a></td><td><strong>{$ds['fullname']}</strong><div class="text-secondary small nux-table-sub"><a href="{Text::url('')}customers/viewu/{$ds['username']}">{$ds['username']}</a></div></td><td>{$ds['plan_name']}<div class="text-secondary small nux-table-sub">{$ds['type']}</div></td><td>{Lang::moneyFormat($ds['price'])}</td><td><div class="nux-table-date"><span>{Lang::T('Created')}</span> 
                                        {Lang::dateAndTimeFormat($ds['recharged_on'],$ds['recharged_time'])}
                                    </div><div class="nux-table-date text-danger"><span>{Lang::T('Expires')}</span> {Lang::dateAndTimeFormat($ds['expiration'],$ds['time'])}</div></td><td>{$ds['method']}</td>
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

{include file="sections/footer.tpl"}