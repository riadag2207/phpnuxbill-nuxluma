{assign var=nuxClassicDashboard value=true}
{include file="sections/header.tpl"}

{function showWidget pos=0}
<div class="dash-slot" data-slot="{$pos}">
{foreach $widgets as $w}
{if $w['position'] == $pos}
<div class="dash-block" data-block="{$w['block']|escape}" data-title="{$w['title']|escape}" data-widget-name="{$w['widget']|default:''|escape}"{if trim($w['content']) == ''} data-empty="true"{/if}>
{$w['content']}
</div>
{/if}
{/foreach}
</div>
{/function}

{assign dtipe value="dashboard_`$tipeUser`"}

{assign rows explode(".", $_c[$dtipe])}
{assign pos 1}
<div class="nux-dashboard-layout nux-classic-dashboard">
{foreach $rows as $cols}
{if $cols == 12}
<div class="row row-cards nux-dashboard-row nux-classic-row">
    <div class="col-12 col-md-12 nux-dashboard-column">
        {showWidget widgets=$widgets pos=$pos}
    </div>
</div>
{assign pos value=$pos+1}
{else}
{assign colss explode(",", $cols)}
<div class="row row-cards nux-dashboard-row nux-classic-row">
    {foreach $colss as $c}
    <div class="col-12 col-md-{$c} nux-dashboard-column">
        {showWidget widgets=$widgets pos=$pos}
    </div>
    {assign pos value=$pos+1}
    {/foreach}
</div>
{/if}
{/foreach}

</div>
<script src="{$_theme|escape}/assets/dashboard-classic.js?v=2.0.6"></script>

{include file="admin/update-notice.tpl"}

{include file="sections/footer.tpl"}