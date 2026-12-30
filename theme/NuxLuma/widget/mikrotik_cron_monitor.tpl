{if $_c['router_check'] && count($routeroffs)> 0}
    <div class="panel card panel-danger">
        <div class="panel-heading card-header text-bold fw-bold">{Lang::T('Routers Offline')}</div>
        <div class="table-responsive">
            <table class="table table-sm table-vcenter table-hover nux-data-table">
                <tbody>
                    {foreach $routeroffs as $ros}
                        <tr>
                            <td><a href="{Text::url('routers/edit/',$ros['id'])}" class="text-bold fw-bold text-red">{$ros['name']}</a></td>
                            <td data-toggle="tooltip" data-bs-toggle="tooltip" data-placement="top" data-bs-placement="top" class="text-red"
                                    title="{Lang::dateTimeFormat($ros['last_seen'])}">{Lang::timeElapsed($ros['last_seen'])}
                            </td>
                        </tr>
                    {/foreach}
                </tbody>
            </table>
        </div>
    </div>
{/if}