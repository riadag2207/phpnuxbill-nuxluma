<div class="box card box-primary box-solid">
    <div class="box-header card-header">
        <h3 class="box-title card-title">{Lang::T('Your Account Information')}</h3>
    </div>
    <div class="table-responsive nux-plan-details">
        <table class="table table-vcenter nux-customer-details-table mb-0 table-hover nux-data-table" style="margin-bottom: 0px;">
            <tr>
                <td class="small text-success text-uppercase text-normal fw-normal">{Lang::T('Usernames')}</td>
                <td class="small mb15 mb-3">{$_user['username']}</td>
            </tr>
            <tr>
                <td class="small text-success text-uppercase text-normal fw-normal">{Lang::T('Password')}</td>
                <td class="small mb15 mb-3"><input type="password" value="{$_user['password']}"
                        style="width:100%; border: 0px;" onmouseleave="this.type = 'password'"
                        onmouseenter="this.type = 'text'" onclick="this.select()"></td>
            </tr>
            <tr>
                <td class="small text-success text-uppercase text-normal fw-normal">{Lang::T('Service Type')}</td>
                <td class="small mb15 mb-3">
                    {if $_user.service_type == 'Hotspot'}
                        Hotspot
                    {elseif $_user.service_type == 'PPPoE'}
                        PPPoE
                    {elseif $_user.service_type == 'VPN'}
                        VPN
                    {elseif $_user.service_type == 'Others' || $_user.service_type == null}
                        Others
                    {/if}
                </td>
            </tr>

            {if $_c['enable_balance'] == 'yes'}
                <tr>
                    <td class="small text-warning text-uppercase text-normal fw-normal">{Lang::T('Yours Balances')}</td>
                    <td class="small mb15 mb-3 text-bold fw-bold">
                        {Lang::moneyFormat($_user['balance'])}
                        {if $_user['auto_renewal'] == 1}
                            <a class="label badge label-success bg-success text-white pull-right float-end" href="{Text::url('home&renewal=0')}"
                                onclick="return ask(this, '{Lang::T('Disable auto renewal?')}')">{Lang::T('Auto Renewal
                                On')}</a>
                        {else}
                            <a class="label badge label-danger bg-danger text-white pull-right float-end" href="{Text::url('home&renewal=1')}"
                                onclick="return ask(this, '{Lang::T('Enable auto renewal?')}')">{Lang::T('Auto Renewal
                                Off')}</a>
                        {/if}
                    </td>
                </tr>
            {/if}
        </table>
    </div>
    {if $abills && count($abills)>0}
        <div class="box-header card-header">
            <h3 class="box-title card-title">{Lang::T('Additional Billing')}</h3>
        </div>

        <div class="table-responsive nux-plan-details">
            <table class="table table-vcenter nux-customer-details-table mb-0 table-hover nux-data-table" style="margin-bottom: 0px;">
                {assign var="total" value=0}
                {foreach $abills as $k => $v}
                    <tr>
                        <td class="small text-success text-uppercase text-normal fw-normal">{str_replace(' Bill', '', $k)}</td>
                        <td class="small mb15 mb-3">
                            {if strpos($v, ':') === false}
                                {Lang::moneyFormat($v)}
                                <sup title="recurring">∞</sup>
                                {assign var="total" value=$v+$total}
                            {else}
                                {assign var="exp" value=explode(':',$v)}
                                {Lang::moneyFormat($exp[0])}
                                <sup title="{$exp[1]} more times">{if $exp[1]==0}{Lang::T('paid
                                off')}{else}{$exp[1]}x{/if}</sup>
                                {if $exp[1]>0}
                                    {assign var="total" value=$exp[0]+$total}
                                {/if}
                            {/if}
                        </td>
                    </tr>
                {/foreach}
                <tr>
                    <td class="small text-success text-uppercase text-normal fw-normal"><b>{Lang::T('Total')}</b></td>
                    <td class="small mb15 mb-3"><b>
                            {if $total==0}
                                {ucwords(Lang::T('paid off'))}
                            {else}
                                {Lang::moneyFormat($total)}
                            {/if}
                        </b></td>
                </tr>
            </table>
        </div> &nbsp;&nbsp;
    {/if}
</div>
