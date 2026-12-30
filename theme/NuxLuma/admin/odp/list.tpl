{include file="sections/header.tpl"}
<!-- odp -->
<div class="row">
    <div class="col-sm-12">
        <div class="panel card panel-hovered mb20 mb-3 panel-primary">
            <div class="panel-heading card-header">
                {Lang::T('Optical Distribution Point List')}
            </div>
            <div class="panel-body card-body">
                <div class="row g-2 align-items-center mb-3 nux-filter-toolbar">
                    <div class="col-md-8">
                        <form id="site-search" method="post" action="{Text::url('')}odp/list/">
                            <div class="input-group">
                                <div class="input-group-addon input-group-text">
                                    <span class="fa fa-search ti ti-search"></span>
                                </div>
                                <input type="text" name="name" class="form-control"
                                    placeholder="{Lang::T('Search by Name')|escape}..." aria-label="{Lang::T('Search by Name')|escape}" value="{$name|default:''|escape:'html'}">
                                <div class="input-group-btn">
                                    <button class="btn btn-success" type="submit">{Lang::T('Search')}</button>
                                </div>
                            </div>
                        </form>
                    </div>
                    <div class="col-md-4">
                        <a href="{Text::url('')}odp/add" class="btn btn-primary btn-block w-100"><i
                                class="ion ion-android-add ti ti-plus"> </i> {Lang::T('New odp')}</a>
                    </div>&nbsp;
                </div>
                <div class="table-responsive">
                    <table class="table table-sm table-vcenter table-hover nux-data-table">
                        <thead>
                            <tr>
                                <th>{Lang::T('Name')}</th>
                                <th>{Lang::T('Port Amount')}</th>
                                <th>{Lang::T('Attenuation')}</th>
                                <th>{Lang::T('Address')}</th>
                                <th>{Lang::T('Covarage')}</th>
                                <th>{Lang::T('Coordinates')}</th>
                                <th>{Lang::T('Action')}</th>
                                <th>ID</th>
                            </tr>
                        </thead>
                        <tbody>
                            {foreach $d as $ds}
                                <tr>
                                    <td>{$ds['name']}</td>
                                    <td>{$ds['port_amount']}</td>
                                    <td>{$ds['attenuation']}</td>
                                    <td>{$ds['address']}</td>
                                    <td>{$ds['coverage']} m</td>
                                    <td align="center">
                                        {if $ds['coordinates']}
                                        <a href="https://www.google.com/maps/dir//{$ds['coordinates']}/" target="_blank"
                                            class="btn btn-default btn-outline-secondary btn-xs btn-sm" title="{$ds['coordinates']}"><i
                                                class="glyphicon glyphicon-map-marker ti ti-map-pin"></i></a>
                                        {/if}
                                    </td>
                                    <td align="center">
                                        <a href="{Text::url('')}odp/edit/{$ds['id']}" class="btn btn-primary btn-xs btn-sm"
                                            title="{Lang::T('Edit')}"><i class="glyphicon glyphicon-edit ti ti-pencil"></i></a>
                                        <a href="{Text::url('')}odp/delete/{$ds['id']}" class="btn btn-outline-danger btn-xs btn-sm"
                                            onclick="return ask(this, '{Lang::T('Are you sure you want to delete this ODP?')}')" title="{Lang::T('Delete')}"><i
                                                class="glyphicon glyphicon-trash ti ti-trash"></i></a>
                                    </td>
                                    <td>{$ds['id']}</td>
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