{include file="sections/header.tpl"}
<!-- pool -->
<div class="row">
    <div class="col-sm-12">
        <div class="panel card panel-hovered mb20 mb-3 panel-primary">
            <div class="panel-heading card-header">
                Radius
            </div>
            <div class="panel-body card-body">
                <div class="row g-2 align-items-center mb-3 nux-filter-toolbar">
                    <div class="col-md-8">
                        <form id="site-search" method="post" action="{Text::url('')}radius/nas-list">
                            <div class="input-group">
                                <div class="input-group-addon input-group-text">
                                    <span class="fa fa-search ti ti-search"></span>
                                </div>
                                <input type="text" name="name" class="form-control" value="{$name}"
                                    placeholder="{Lang::T('Search by Name')}...">
                                <div class="input-group-btn">
                                    <button class="btn btn-success" type="submit">{Lang::T('Search')}</button>
                                </div>
                            </div>
                        </form>
                    </div>
                    <div class="col-md-4">
                        <a href="{Text::url('')}radius/nas-add" class="btn btn-primary btn-block w-100"><i
                                class="ion ion-android-add ti ti-plus"> </i> {Lang::T('New NAS')}</a>
                    </div>&nbsp;
                </div>
                <div class="table-responsive">
                    <table class="table table-sm table-vcenter table-hover nux-data-table">
                        <thead>
                            <tr>
                                <th>{Lang::T('Name')}</th>
                                <th>IP</th>
                                <th>{Lang::T('Type')}</th>
                                <th>Port</th>
                                <th>Server</th>
                                <th>Community</th>
                                <th>Routers</th>
                                <th>{Lang::T('Manage')}</th>
                                <th>ID</th>
                            </tr>
                        </thead>
                        <tbody>
                            {foreach $nas as $ds}
                                <tr>
                                    <td>{$ds['shortname']}</td>
                                    <td>{$ds['nasname']}</td>
                                    <td>{$ds['type']}</td>
                                    <td>{$ds['ports']}</td>
                                    <td>{$ds['server']}</td>
                                    <td>{$ds['community']}</td>
                                    <td>{$ds['routers']}</td>
                                    <td align="center">
                                        <a href="{Text::url('')}radius/nas-edit/{$ds['id']}"
                                            class="btn btn-outline-primary btn-xs btn-sm">{Lang::T('Edit')}</a>
                                        <a href="{Text::url('')}radius/nas-delete/{$ds['id']}" id="{$ds['id']}"
                                            onclick="return ask(this, '{Lang::T('Delete')}?')"
                                            class="btn btn-outline-danger btn-xs btn-sm"><i class="glyphicon glyphicon-trash ti ti-trash"></i></a>
                                    </td>
                                    <td align="center">{$ds['id']}</td>
                                </tr>
                            {/foreach}
                        </tbody>
                    </table>
                </div>
                {include file="pagination.tpl"}
                <div class="alert alert-info nux-help-alert" id="callout-navbar-role">
                    <h4>RADIUS REST</h4>
                    <p>{Lang::T("For Radius REST, you don't need to add NAS, NAS need to add to client.conf manually")}
                    </p>
                </div>
            </div>
        </div>
    </div>
</div>

{include file="sections/footer.tpl"}