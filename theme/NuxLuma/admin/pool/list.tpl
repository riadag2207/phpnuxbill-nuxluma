{include file="sections/header.tpl"}
<!-- pool -->
<div class="row">
    <div class="col-sm-12">
        <div class="panel card panel-hovered mb20 mb-3 panel-primary">
            <div class="panel-heading card-header">
                <div class="btn-group pull-right float-end">
                    <a class="btn btn-primary btn-xs btn-sm" title="save" href="{Text::url('')}pool/sync"
                        onclick="return ask(this, '{Lang::T('This will sync/send IP Pool to Mikrotik')}?')"><span
                            class="glyphicon glyphicon-refresh ti ti-refresh" aria-hidden="true"></span> {Lang::T('Sync')}</a>
                </div>
                {Lang::T('IP Pool')}
            </div>
            <div class="panel-body card-body">
                <div class="row g-2 align-items-center mb-3 nux-filter-toolbar">
                    <div class="col-md-8">
                        <form id="site-search" method="post" action="{Text::url('')}pool/list/">
                            <div class="input-group">
                                <div class="input-group-addon input-group-text">
                                    <span class="fa fa-search ti ti-search"></span>
                                </div>
                                <input type="text" name="name" class="form-control"
                                    placeholder="{Lang::T('Search by Name')}...">
                                <div class="input-group-btn">
                                    <button class="btn btn-success" type="submit">{Lang::T('Search')}</button>
                                </div>
                            </div>
                        </form>
                    </div>
                    <div class="col-md-4">
                        <a href="{Text::url('')}pool/add" class="btn btn-primary btn-block w-100"><i
                                class="ion ion-android-add ti ti-plus"> </i> {Lang::T('New Pool')}</a>
                    </div>&nbsp;
                </div>
                <div class="table-responsive">
                    <table class="table table-sm table-vcenter table-hover nux-data-table">
                        <thead>
                            <tr>
                                <th>{Lang::T('Name Pool')}</th>
                                <th>{Lang::T('Local IP')}</th>
                                <th>{Lang::T('Range IP')}</th>
                                <th>{Lang::T('Routers')}</th>
                                <th>{Lang::T('Manage')}</th>
                                <th>ID</th>
                            </tr>
                        </thead>
                        <tbody>
                            {foreach $d as $ds}
                                <tr>
                                    <td>{$ds['pool_name']}</td>
                                    <td>{$ds['local_ip']}</td>
                                    <td>{$ds['range_ip']}</td>
                                    <td>{$ds['routers']}</td>
                                    <td align="center">
                                        <a href="{Text::url('')}pool/edit/{$ds['id']}"
                                            class="btn btn-outline-primary btn-xs btn-sm">{Lang::T('Edit')}</a>
                                        <a href="{Text::url('')}pool/delete/{$ds['id']}" id="{$ds['id']}"
                                            onclick="return ask(this, '{Lang::T('Delete')}?')"
                                            class="btn btn-outline-danger btn-xs btn-sm"><i class="glyphicon glyphicon-trash ti ti-trash"></i></a>
                                    </td>
                                    <td>{$ds['id']}</td>
                                </tr>
                            {/foreach}
                        </tbody>
                    </table>
                </div>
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