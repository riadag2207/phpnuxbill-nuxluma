{include file="customer/header.tpl"}
<!-- user-dashboard -->
<link rel="stylesheet" href="{$_theme|escape}/assets/customer-dashboard.css?v=2.0.8">
<div class="nux-home-dashboard">

{function showWidget pos=0}
    {foreach $widgets as $w}
        {if $w['position'] == $pos && trim($w['content']) != ''}
            <div class="nux-home-widget">{$w['content']}</div>
        {/if}
    {/foreach}
{/function}


{assign rows explode(".", $_c['dashboard_Customer'])}
{assign pos 1}
{foreach $rows as $cols}
    {if $cols == 12}
        <div class="row g-3 nux-home-row">
            <div class="col-12 nux-home-column">
                {showWidget widgets=$widgets pos=$pos}
            </div>
        </div>
        {assign pos value=$pos+1}
    {else}
        {assign colss explode(",", $cols)}
        <div class="row g-3 nux-home-row">
            {foreach $colss as $c}
                <div class="col-12 col-md-{$c} nux-home-column">
                    {showWidget widgets=$widgets pos=$pos}
                </div>
                {assign pos value=$pos+1}
            {/foreach}
        </div>
    {/if}
{/foreach}
</div>

{if isset($hostname) && $hchap == 'true' && $_c['hs_auth_method'] == 'hchap'}
    <script type="text/javascript" src="/ui/ui/scripts/md5.js"></script>
    <script type="text/javascript">
        var hostname = "http://{$hostname|escape:'javascript'}/login";
        var user = "{$_user['username']|escape:'javascript'}";
        var pass = "{$_user['password']|escape:'javascript'}";
        var dst = "{$apkurl|escape:'javascript'}";
        var authdly = "2";
        var key = hexMD5('{$key1|escape:'javascript'}' + pass + '{$key2|escape:'javascript'}');
        var auth = hostname + '?username=' + user + '&dst=' + dst + '&password=' + key;
        document.write('<meta http-equiv="refresh" target="_blank" content="' + authdly + '; url=' + auth + '">');
    </script>
{/if}
{include file="customer/footer.tpl"}