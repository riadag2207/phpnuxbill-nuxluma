{if $_bills}
    <div class="box card box-primary box-solid nux-plan-card">
        {foreach $_bills as $_bill}
            {if $_bill['routers'] != 'radius'}
                <div class="box-header card-header">
                    <h3 class="box-title card-title">{$_bill['routers']}</h3>
                    <div class="ms-auto badge bg-primary-lt text-primary">
                        {if $_bill['type'] == 'Hotspot'}
                            {if $_c['hotspot_plan']==''}Hotspot Plan{else}{$_c['hotspot_plan']}{/if}
                        {else if $_bill['type'] == 'PPPOE'}
                            {if $_c['pppoe_plan']==''}PPPOE Plan{else}{$_c['pppoe_plan']}{/if}
                        {else if $_bill['type'] == 'VPN'}
                            {if $_c['pppoe_plan']==''}VPN Plan{else}{$_c['vpn_plan']}{/if}
                        {/if}
                    </div>
                </div>
            {else}
                <div class="box-header card-header">
                    <h3 class="box-title card-title">{if $_c['radius_plan']==''}Radius Plan{else}{$_c['radius_plan']}{/if}</h3>
                </div>
            {/if}
            <div class="table-responsive nux-plan-details">
                <table class="table table-vcenter nux-customer-details-table table-hover nux-data-table" style="margin-bottom: 0px;">
                    <tr>
                        <td class="small text-primary text-uppercase text-normal fw-normal">{Lang::T('Package Name')}</td>
                        <td class="small mb15 mb-3">
                            {$_bill['namebp']}
                            {if $_bill['status'] != 'on'}
                                <a class="label badge label-danger bg-danger text-white pull-right float-end"
                                    href="{Text::url('order/package')}">{Lang::T('Expired')}</a>
                            {/if}
                        </td>
                    </tr>
                    {if $_c['show_bandwidth_plan'] == 'yes'}
                        <tr>
                            <td class="small text-primary text-uppercase text-normal fw-normal">{Lang::T('Bandwidth')}</td>
                            <td class="small mb15 mb-3">
                                {$_bill['name_bw']}
                            </td>
                        </tr>
                    {/if}
                    <tr>
                        <td class="small text-info text-uppercase text-normal fw-normal">{Lang::T('Created On')}</td>
                        <td class="small mb15 mb-3">
                            {if $_bill['time'] ne ''}
                                {Lang::dateAndTimeFormat($_bill['recharged_on'],$_bill['recharged_time'])}
                            {/if}
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td class="small text-danger text-uppercase text-normal fw-normal">{Lang::T('Expires On')}</td>
                        <td class="small mb15 mb-3 text-danger">
                            {if $_bill['time'] ne ''}
                                {Lang::dateAndTimeFormat($_bill['expiration'],$_bill['time'])}
                            {/if}&nbsp;
                        </td>
                    </tr>
                    <tr>
                        <td class="small text-success text-uppercase text-normal fw-normal">{Lang::T('Type')}</td>
                        <td class="small mb15 mb-3 text-success">
                            <b>{if $_bill['prepaid'] eq yes}Prepaid{else}Postpaid{/if}</b>
                            {$_bill['plan_type']}
                        </td>
                    </tr>
                    {if $_bill['type'] == 'VPN' && $_bill['routers'] == $vpn['routers']}
                        <tr>
                            <td class="small text-success text-uppercase text-normal fw-normal">{Lang::T('Public IP')}</td>
                            <td class="small mb15 mb-3">{$vpn['public_ip']} / {$vpn['port_name']}</td>
                        </tr>
                        <tr>
                            <td class="small text-success text-uppercase text-normal fw-normal">{Lang::T('Private IP')}</td>
                            <td class="small mb15 mb-3">{$_user['pppoe_ip']}</td>
                        </tr>
                        {foreach $cf as $tcf}
                            <tr>
                                {if $tcf['field_name'] == 'Winbox' or $tcf['field_name'] == 'Api' or $tcf['field_name'] == 'Web'}
                                    <td class="small text-info text-uppercase text-normal fw-normal">{$tcf['field_name']} - Port</td>
                                    <td class="small mb15 mb-3"><a href="http://{$vpn['public_ip']}:{$tcf['field_value']}"
                                            target="_blank">{$tcf['field_value']}</a></td>
                                </tr>
                            {/if}
                        {/foreach}
                    {/if}

                    {if $nux_ip neq ''}
                        <tr>
                            <td class="small text-primary text-uppercase text-normal fw-normal">{Lang::T('Current IP')}</td>
                            <td class="small mb15 mb-3">{$nux_ip}</td>
                        </tr>
                    {/if}
                    {if $nux_mac neq ''}
                        <tr>
                            <td class="small text-primary text-uppercase text-normal fw-normal">{Lang::T('Current MAC')}</td>
                            <td class="small mb15 mb-3">{$nux_mac}</td>
                        </tr>
                    {/if}
                    {if $_bill['type'] == 'Hotspot' && $_bill['status'] == 'on' && $_bill['routers'] != 'radius' && $_c['hs_auth_method'] != 'hchap'}
                        <tr>
                            <td class="small text-primary text-uppercase text-normal fw-normal">{Lang::T('Login Status')}</td>
                            <td class="small mb15 mb-3" id="login_status_{$_bill['id']}">
                                <img src="{$app_url}/ui/ui/images/loading.gif">
                            </td>
                        </tr>
                    {/if}
                    {if $_bill['type'] == 'Hotspot' && $_bill['status'] == 'on' && $_c['hs_auth_method'] == 'hchap'}
                        <tr>
                            <td class="small text-primary text-uppercase text-normal fw-normal">{Lang::T('Login Status')}</td>
                            <td class="small mb15 mb-3">
                                {if $logged == '1'}
                                    <a href="http://{$hostname}/status" class="btn btn-success btn-xs btn-sm btn-block w-100">
                                        {Lang::T('You are Online, Check Status')}</a>
                                {else}
                                    <a href="{Text::url('home&mikrotik=login')}"
                                        onclick="return ask(this, '{Lang::T('Connect to Internet')}')"
                                        class="btn btn-danger btn-xs btn-sm btn-block w-100">{Lang::T('Not Online, Login now?')}</a>
                                {/if}
                            </td>
                        </tr>
                    {/if}
                    
                </table>
            </div>
            <div class="card-footer nux-plan-actions">{if $_bill['status'] != 'on' && $_bill['prepaid'] != 'yes' && $_c['extend_expired']}
                                <a class="btn btn-outline-warning nux-plan-secondary"
                                    href="{Text::url('home&extend=', $_bill['id'], '&stoken=', App::getToken())}"
                                    onclick="return ask(this, '{Text::toHex($_c['extend_confirmation'])}')">{Lang::T('Extend')}</a>
                            {/if}
                            <a class="btn btn-primary nux-plan-primary"
                                href="{Text::url('home&recharge=', $_bill['id'], '&stoken=', App::getToken())}"
                                onclick="return ask(this, '{Lang::T('Recharge')}?')"><i class="ti ti-receipt" aria-hidden="true"></i> {Lang::T('Recharge')}</a>
                            <a class="btn btn-outline-secondary nux-plan-secondary"
                                href="{Text::url('home&sync=', $_bill['id'], '&stoken=', App::getToken())}"
                                onclick="return ask(this, '{Lang::T('Sync account if you failed login to internet')}?')"
                                data-toggle="tooltip" data-bs-toggle="tooltip" data-placement="top" data-bs-placement="top"
                                title="{Lang::T('Sync account if you failed login to internet')}"><i class="ti ti-refresh" aria-hidden="true"></i> {Lang::T('Sync')}</a>
{if $_bill['status'] == 'on' && $_bill['prepaid'] != 'YES'}
                                <a href="{Text::url('home&deactivate=', $_bill['id'])}"
                                    onclick="return ask(this, '{Lang::T('Deactivate')}?')" class="btn btn-outline-danger nux-plan-secondary"><i class="ti ti-trash" aria-hidden="true"></i> {Lang::T('Deactivate')}</a>
                            {/if}</div>
        {/foreach}
    </div>
    {foreach $_bills as $_bill}
        {if $_bill['type'] == 'Hotspot' && $_bill['status'] == 'on' && $_c['hs_auth_method'] != 'hchap'}
            <script>
                setTimeout(() => {
                    $.ajax({
                        url: "{Text::url('autoload_user/isLogin/')}{$_bill['id']}",
                        cache: false,
                        success: function(msg) {
                            $("#login_status_{$_bill['id']}").html(msg);
                        }
                    });
                }, 2000);
            </script>
        {/if}
    {/foreach}
{/if}