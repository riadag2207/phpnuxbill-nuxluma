{include file="sections/header.tpl"}

{function showWidget pos=0}
    {foreach $widgets as $w}
        {if $w['position'] == $pos}
            {$w['content']}
        {/if}
    {/foreach}
{/function}

{assign dtipe value="dashboard_`$tipeUser`"}

{assign rows explode(".", $_c[$dtipe])}
{assign pos 1}
<div class="nux-dashboard-layout">
{assign var=nativeTypes value=['cron_monitor','info_payment_gateway','mikrotik_cron_monitor','graph_monthly_sales','graph_monthly_registered_customers','graph_customers_insight','customer_expired','voucher_stocks','activity_log']}
{assign var=typeGroups value=[['cron_monitor','info_payment_gateway'],['graph_monthly_sales','graph_monthly_registered_customers'],['mikrotik_cron_monitor','customer_expired','graph_customers_insight','voucher_stocks','activity_log']]}
{foreach $rows as $cols}
    {assign var=colss value=explode(',', $cols)}
    {assign var=endpos value=$pos+count($colss)-1}
    {* Only adapt a conventional mixed analytics row. Custom widget rows and single columns retain configured positions. *}
    {assign var=standard value=true}
    {assign var=hasSales value=false}
    {assign var=hasRegistrations value=false}
    {foreach $widgets as $w}
        {if $w['position'] >= $pos && $w['position'] <= $endpos && trim($w['content']) != ''}
            {if !in_array($w['widget']|default:'', $nativeTypes)}{assign var=standard value=false}{/if}
            {if $w['widget'] == 'graph_monthly_sales'}{assign var=hasSales value=true}{/if}
            {if $w['widget'] == 'graph_monthly_registered_customers'}{assign var=hasRegistrations value=true}{/if}
        {/if}
    {/foreach}
    {if $standard && $hasSales && $hasRegistrations && count($colss)>1 && in_array($_admin['user_type'],['SuperAdmin','Admin','Report'])}
        <div class="nux-dashboard-native-row">
            {foreach $typeGroups as $group}
                {assign var=groupCount value=0}
                {foreach $widgets as $w}
                    {if $w['position'] >= $pos && $w['position'] <= $endpos && in_array($w['widget']|default:'',$group) && trim($w['content']) != ''}
                        {assign var=groupCount value=$groupCount+1}
                    {/if}
                {/foreach}
                {if $groupCount>0}
                <div class="row row-cards nux-native-widget-group {if $group@first}nux-native-status-row{elseif $group@index==1}nux-native-chart-row{else}nux-native-details-row{/if}">
                    {foreach $group as $widgetType}
                        {foreach $widgets as $w}
                            {if $w['position'] >= $pos && $w['position'] <= $endpos && $w['widget']==$widgetType && trim($w['content']) != ''}
                            <div class="col-12 {if $groupCount>1}col-md-6{/if} nux-native-widget" data-widget-name="{$widgetType|escape:'html'}">{$w['content']}</div>
                            {/if}
                        {/foreach}
                    {/foreach}
                </div>
                {/if}
            {/foreach}
        </div>
        {assign var=pos value=$endpos+1}
    {else}
        <div class="row row-cards nux-dashboard-row">
            {foreach $colss as $c}
                <div class="col-12 col-md-{$c|escape:'html'} nux-dashboard-column">
                    {showWidget widgets=$widgets pos=$pos}
                </div>
                {assign pos value=$pos+1}
            {/foreach}
        </div>
    {/if}
{/foreach}
</div>

{if $_c['new_version_notify'] != 'disable'}
    <script>
        window.addEventListener('DOMContentLoaded', function() {
            $.getJSON("./version.json?" + Math.random(), function(data) {
                var localVersion = data.version;
                $('#version').html('Version: ' + localVersion);
                $.getJSON(
                    "https://raw.githubusercontent.com/hotspotbilling/phpnuxbill/master/version.json?" +
                    Math
                    .random(),
                    function(data) {
                        var latestVersion = data.version;
                        if (localVersion !== latestVersion) {
                            $('#version').html('Latest Version: ' + latestVersion);
                            if (getCookie(latestVersion) != 'done') {
                                Swal.fire({
                                    icon: 'info',
                                    title: "New Version Available\nVersion: " + latestVersion,
                                    toast: true,
                                    position: 'bottom-right',
                                    showConfirmButton: true,
                                    showCloseButton: true,
                                    timer: 30000,
                                    confirmButtonText: '<a href="{Text::url('community')}#latestVersion" style="color: white;">Update Now</a>',
                                    timerProgressBar: true,
                                    didOpen: (toast) => {
                                        toast.addEventListener('mouseenter', Swal.stopTimer)
                                        toast.addEventListener('mouseleave', Swal
                                            .resumeTimer)
                                    }
                                });
                                setCookie(latestVersion, 'done', 7);
                            }
                        }
                    });
            });

        });
    </script>
{/if}

{include file="sections/footer.tpl"}