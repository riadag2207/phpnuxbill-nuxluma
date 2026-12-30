{include file="sections/header.tpl"}
<!-- users -->

<div class="row">
    <div class="col-sm-12">
        <div class="panel card panel-hovered mb20 mb-3 panel-primary">
            <div class="card-header"><h3 class="card-title">{Lang::T('Manage Administrator')}</h3></div>
            <div class="panel-body card-body">
                <div class="nux-list-toolbar">
                    <div class="nux-list-search">
                        <form id="site-search" method="post" action="{Text::url('settings/users/')}">
                            <input type="hidden" name="csrf_token" value="{$csrf_token}">
                            <div class="input-group">
                                <div class="input-group-addon input-group-text">
                                    <span class="fa fa-search ti ti-search"></span>
                                </div>
                                <input type="text" name="search" value="{$search}" class="form-control"
                                    placeholder="Search by Username...">
                                <div class="input-group-btn">
                                    <button class="btn btn-primary" type="submit">{Lang::T('Search')}</button>
                                </div>
                            </div>
                        </form>
                    </div>
                    <div class="nux-list-add">
                        <a href="{Text::url('settings/users-add')}" class="btn btn-primary"><i
                                class="ion ion-android-add ti ti-plus"> </i> {Lang::T('Add New Administrator')}</a>
                    </div>
                </div>
                <div class="table-responsive">
                    <table class="table table-sm table-vcenter table-hover nux-data-table">
                        <thead><tr><th>{Lang::T('Administrator')}</th><th>{Lang::T('Contact')}</th><th>{Lang::T('Type')}</th><th>{Lang::T('Location')} / {Lang::T('Agent')}</th><th>{Lang::T('Last Login')}</th><th>{Lang::T('Manage')}</th></tr></thead>
                        <tbody>
                            {foreach $d as $ds}
                                <tr {if $ds['status'] != 'Active'}class="danger"{/if}>
                                    <td><strong>{$ds['fullname']}</strong><div class="text-secondary small nux-table-sub">{$ds['username']} · ID {$ds['id']}</div></td><td>{$ds['phone']}<div class="text-secondary small nux-table-sub">{$ds['email']}</div></td><td><span class="badge bg-blue-lt text-blue">{$ds['user_type']}</span></td><td>{$ds['city']}, {$ds['subdistrict']}, {$ds['ward']}<div class="text-secondary small nux-table-sub">{if $ds['root']}
                                    <a href="{Text::url('settings/users-view/', $ds['root'])}">
                            {$admins[$ds['root']]}</a>{/if}</div></td><td>{if $ds['last_login']}{Lang::timeElapsed($ds['last_login'])}{/if}</td><td><div class="nux-row-buttons">
                                        <a href="{Text::url('settings/users-view/',$ds['id'])}"
                                            class="btn btn-outline-primary btn-xs btn-sm">{Lang::T('View')}</a>
                                        <a href="{Text::url('settings/users-edit/',$ds['id'])}"
                                            class="btn btn-outline-primary btn-xs btn-sm">{Lang::T('Edit')}</a>
                                        {if ($_admin['id']) neq ($ds['id'])}
                                            <a href="{Text::url('settings/users-delete/',$ds['id'])}" id="{$ds['id']}"
                                                class="btn btn-outline-danger btn-icon btn-sm" aria-label="{Lang::T('Delete')}" onclick="return ask(this, '{Lang::T('Delete')}?')"><i class="glyphicon glyphicon-trash ti ti-trash"></i></a>
                                        {/if}
                                    </div></td>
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