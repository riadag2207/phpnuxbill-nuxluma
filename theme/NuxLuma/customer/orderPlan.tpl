{include file="customer/header.tpl"}
<!-- user-orderPlan -->
<div class="nux-order-plans">
    <div>
        <p class="text-secondary">{Lang::T('Order Internet Package')}</p>
        {if $_c['radius_enable']}
            {if $_user['service_type'] == 'PPPoE'}
                {if Lang::arrayCount($radius_pppoe)>0}
                    <ol class="breadcrumb">
                        {if Package::plansLabel()}<li>{Package::plansLabel()|escape}</li>{/if}
                        <li>{if $_c['pppoe_plan']==''}PPPOE Plan{else}{$_c['pppoe_plan']}{/if}</li>
                    </ol>
                    <div class="nux-price-grid">
                        {foreach $radius_pppoe as $plan}
                            <div class="nux-price-col">
                                
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                        <a href="{Text::url('order/gateway/radius/',$plan['id'],'&stoken=',App::getToken())}"
                                            onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwrite')}')"
                                            class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                        {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' && $_user['balance']>=$plan['price']}
                                            <a href="{Text::url('order/send/radius/',$plan['id'],'&stoken=',App::getToken())}"
                                                onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                                class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                        {/if}
                                    </div>
                                </div>
                            </div>
                        {/foreach}
                    </div>
                {/if}
            {elseif $_user['service_type'] == 'Hotspot'}
                {if Lang::arrayCount($radius_hotspot)>0}
                    <ol class="breadcrumb">
                        {if Package::plansLabel()}<li>{Package::plansLabel()|escape}</li>{/if}
                        <li>{if $_c['hotspot_plan']==''}Hotspot Plan{else}{$_c['hotspot_plan']}{/if}</li>
                    </ol>
                    <div class="nux-price-grid">
                        {foreach $radius_hotspot as $plan}
                            <div class="nux-price-col">
                                
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                        <a href="{Text::url('order/gateway/radius/',$plan['id'],'&stoken=',App::getToken())}"
                                            onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwrite')}')"
                                            class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                        {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' && $_user['balance']>=$plan['price']}
                                            <a href="{Text::url('order/send/radius/', $plan['id'], '&stoken=', App::getToken())}"
                                                onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                                class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                        {/if}
                                    </div>
                                </div>
                            </div>
                        {/foreach}
                    </div>
                {/if}
                {elseif $_user['service_type'] == 'Others' || $_user['service_type'] == '' && (Lang::arrayCount($radius_pppoe)>0
                                                                                                                    || Lang::arrayCount($radius_hotspot)>0)}
                <ol class="breadcrumb">
                    {if Package::plansLabel()}<li>{Package::plansLabel()|escape}</li>{/if}
                    <li>{if $_c['pppoe_plan']==''}PPPOE Plan{else}{$_c['pppoe_plan']}{/if}</li>
                </ol>
                {if Lang::arrayCount($radius_pppoe)>0}
                    <div class="nux-price-grid">
                        {foreach $radius_pppoe as $plan}
                            <div class="nux-price-col">
                                
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                        <a href="{Text::url('order/gateway/pppoe/',$plan['id'],'&stoken=',App::getToken())}"
                                            onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwritten')}')"
                                            class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                        {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' && $_user['balance']>=$plan['price']}
                                            <a href="{Text::url('order/send/pppoe/', $plan['id'],'&stoken=',App::getToken())}"
                                                onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                                class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                        {/if}
                                    </div>
                                </div>
                            </div>
                        {/foreach}
                    </div>
                {/if}
                {if Lang::arrayCount($radius_hotspot)>0}
                    <ol class="breadcrumb">
                        {if Package::plansLabel()}<li>{Package::plansLabel()|escape}</li>{/if}
                        <li>{if $_c['hotspot_plan']==''}Hotspot Plan{else}{$_c['hotspot_plan']}{/if}</li>
                    </ol>
                    <div class="nux-price-grid">
                        {foreach $radius_hotspot as $plan}
                            <div class="nux-price-col">
                                
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                        <a href="{Text::url('order/gateway/hotspot/',$plan['id'],'&stoken=',App::getToken())}"
                                            onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwritten')}')"
                                            class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                        {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' &&
                                                                                                                                                                                                                                                                                                                                        $_user['balance']>=$plan['price']}
                                        <a href="{Text::url('order/send/hotspot/', $plan['id'], '&stoken=', App::getToken())}"
                                            onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                            class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                    {/if}
                                </div>
                            </div>
                        </div>
                    {/foreach}
                </div>
            {/if}
        {/if}
        {/if}
        {foreach $routers as $router}
            {if Validator::isRouterHasPlan($plans_hotspot, $router['name']) || Validator::isRouterHasPlan($plans_pppoe,
                                                                                                                $router['name']) || Validator::isRouterHasPlan($plans_vpn,
                                                                                                                $router['name'])}
            <div class="card nux-price-section">
                <div class="card-header nux-price-location fw-semibold">{$router['name']|escape:'html'}</div>
                {if $router['description'] != ''}
                    <div class="box-body card-body">
                        {$router['description']|escape:'html'}
                    </div>
                {/if}
                {if $_user['service_type'] == 'Hotspot' && Validator::countRouterPlan($plans_hotspot, $router['name'])>0}
                    <div class="card-header nux-price-section-heading fw-semibold">{if $_c['hotspot_plan']==''}Hotspot Plan{else}{$_c['hotspot_plan']}{/if}
                    </div>
                    <div class="nux-price-grid">
                        {foreach $plans_hotspot as $plan}
                            {if $router['name'] eq $plan['routers']}
                                <div class="nux-price-col">
                                    
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                            <a href="{Text::url('order/gateway/', $router['id'],'/',$plan['id'], '&stoken=', App::getToken())}"
                                                onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwrite')}')"
                                                class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                            {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' && $_user['balance']>=$plan['price']}
                                                <a href="{Text::url('order/send/', $router['id'], '/', $plan['id'], '&stoken=', App::getToken())}"
                                                    onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                                    class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                            {/if}
                                        </div>
                                    </div>
                                </div>
                            {/if}
                        {/foreach}
                    </div>
                {/if}
                {if $_user['service_type'] == 'PPPoE' && Validator::countRouterPlan($plans_pppoe,$router['name'])>0}
                    <div class="card-header nux-price-section-heading fw-semibold">{if $_c['pppoe_plan']==''}PPPOE Plan{else}{$_c['pppoe_plan']}{/if}</div>
                    <div class="nux-price-grid">
                        {foreach $plans_pppoe as $plan}
                            {if $router['name'] eq $plan['routers']}
                                <div class="nux-price-col">
                                    
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                            <a href="{Text::url('order/gateway/', $router['id'], '/', $plan['id'], '&stoken=', App::getToken())}"
                                                onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwrite')}')"
                                                class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                            {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' && $_user['balance']>=$plan['price']}
                                                <a href="{Text::url('order/send/', $router['id'], '/', $plan['id'],'&stoken=', App::getToken())}"
                                                    onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                                    class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                            {/if}
                                        </div>
                                    </div>
                                </div>
                            {/if}
                        {/foreach}
                    </div>
                {/if}
                {if $_user['service_type'] == 'VPN' && Validator::countRouterPlan($plans_vpn,$router['name'])>0}
                    <div class="card-header nux-price-section-heading fw-semibold">{if $_c['vpn_plan']==''}VPN Plan{else}{$_c['vpn_plan']}{/if}</div>
                    <div class="nux-price-grid">
                        {foreach $plans_vpn as $plan}
                            {if $router['name'] eq $plan['routers']}
                                <div class="nux-price-col">
                                    
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                            <a href="{Text::url('order/gateway/',$router['id'],'/',$plan['id'],'&stoken=', App::getToken())}"
                                                onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwrite')}')"
                                                class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                            {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' && $_user['balance']>=$plan['price']}
                                                <a href="{Text::url('order/send/',$router['id'],'/', $plan['id'], '&stoken=', App::getToken())}"
                                                    onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                                    class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                            {/if}
                                        </div>
                                    </div>
                                </div>
                            {/if}
                        {/foreach}
                    </div>
                {/if}
                {if $_user['service_type'] == 'Others' || $_user['service_type'] == '' &&
                                                            (Validator::countRouterPlan($plans_hotspot, $router['name'])>0 || Validator::countRouterPlan($plans_pppoe,
                                                            $router['name'])>0 || Validator::countRouterPlan($plans_vpn,
                                                            $router['name'])>0)}
                <div class="card-header nux-price-section-heading fw-semibold">{if $_c['hotspot_plan']==''}Hotspot Plan{else}{$_c['hotspot_plan']}{/if}
                </div>
                <div class="nux-price-grid">
                    {foreach $plans_hotspot as $plan}
                        {if $router['name'] eq $plan['routers']}
                            <div class="nux-price-col">
                                
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                        <a href="{Text::url('order/gateway/', $router['id'],'/', $plan['id'], '&stoken=',App::getToken())}"
                                            onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwrite')}')"
                                            class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                        {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' && $_user['balance']>=$plan['price']}
                                            <a href="{Text::url('order/send/', $router['id'],'/', $plan['id'],'&stoken=',App::getToken())}"
                                                onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                                class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                        {/if}
                                    </div>
                                </div>
                            </div>
                        {/if}
                    {/foreach}
                </div>
                <div class="card-header nux-price-section-heading fw-semibold">{if $_c['pppoe_plan']==''}PPPOE Plan{else}{$_c['pppoe_plan']}{/if}</div>
                <div class="nux-price-grid">
                    {foreach $plans_pppoe as $plan}
                        {if $router['name'] eq $plan['routers']}
                            <div class="nux-price-col">
                                
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                        <a href="{Text::url('order/gateway/', $router['id'], '/', $plan['id'], '&stoken=', App::getToken())}"
                                            onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwrite')}')"
                                            class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                        {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' && $_user['balance']>=$plan['price']}
                                            <a href="{Text::url('order/send/',$router['id'],'/',$plan['id'],'&stoken=',App::getToken())}"
                                                onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                                class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                        {/if}
                                    </div>
                                </div>
                            </div>
                        {/if}
                    {/foreach}
                </div>
                <div class="card-header nux-price-section-heading fw-semibold">{if $_c['vpn_plan']==''}VPN Plan{else}{$_c['vpn_plan']}{/if}</div>
                <div class="nux-price-grid">
                    {foreach $plans_vpn as $plan}
                        {if $router['name'] eq $plan['routers']}
                            <div class="nux-price-col">
                                
<div class="card nux-price-card">
 <div class="card-body nux-price-hero">
  <div class="d-flex justify-content-between align-items-start flex-wrap gap-2"><h3 class="card-title">{$plan['name_plan']|escape:'html'}</h3><span class="badge bg-blue-lt text-blue">{$plan['type']|escape:'html'}</span></div>
  <div class="nux-price-amount">{Lang::moneyFormat($plan['price'])}{if !empty($plan['price_old'])}<sup class="text-secondary"><del>{Lang::moneyFormat($plan['price_old'])}</del></sup>{/if}</div>
  <div class="text-secondary small"><i class="ti ti-clock" aria-hidden="true"></i> {$plan['validity']|escape:'html'} {$plan['validity_unit']|escape:'html'}</div>
  {if $_c['show_bandwidth_plan'] == 'yes'}<div class="nux-price-bandwidth mt-2"><span class="text-secondary">{Lang::T('Bandwidth')}</span><strong api-get-text="{Text::url('autoload_user/bw_name/')}{$plan['id_bw']|escape:'url'}"></strong></div>{/if}
 </div>
 <div class="card-footer nux-price-actions">
                                        <a href="{Text::url('order/gateway/',$router['id'],'/', $plan['id'], '&stoken=', App::getToken())}"
                                            onclick="return ask(this, '{Lang::T('Buy this? your active package will be overwrite')}')"
                                            class="btn btn-primary w-100">{Lang::T('Buy')}</a>
                                        {if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes' && $_user['balance']>=$plan['price']}
                                            <a href="{Text::url('order/send/',$router['id'], '/',$plan['id'],'&stoken=', App::getToken())}"
                                                onclick="return ask(this, '{Lang::T('Buy this for friend account?')}')"
                                                class="btn btn-outline-secondary w-100">{Lang::T('Buy for friend')}</a>
                                        {/if}
                                    </div>
                                </div>
                            </div>
                        {/if}
                    {/foreach}
                </div>
            {/if}
        </div>
        {/if}
        {/foreach}
    </div>
</div>
{include file="customer/footer.tpl"}