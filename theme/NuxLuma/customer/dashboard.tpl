{include file="customer/header.tpl"}
<!-- user-dashboard -->
<div class="nux-customer-dashboard">

{function showWidget pos=0}
    {foreach $widgets as $w}
        {if $w['position'] == $pos && trim($w['content']) != 'Widget not found'}
            {$w['content']}
        {/if}
    {/foreach}
{/function}


{assign rows explode(".", $_c['dashboard_Customer'])}
{assign pos 1}
{foreach $rows as $cols}
    {if $cols == 12}
        {capture assign=slot}{showWidget widgets=$widgets pos=$pos}{/capture}
        {if trim($slot) ne ""}<div class="row g-3"><div class="col-12 nux-widget-column">{$slot}</div></div>{/if}
        {assign pos value=$pos+1}
    {else}
        {assign colss explode(",", $cols)}
        <div class="row g-3">
            {foreach $colss as $c}
                {capture assign=slot}{showWidget widgets=$widgets pos=$pos}{/capture}
                {if trim($slot) ne ""}<div class="col-md-{$c} nux-widget-column">{$slot}</div>{/if}
                {assign pos value=$pos+1}
            {/foreach}
        </div>
    {/if}
{/foreach}


</div>

{if isset($hostname) && $hchap == 'true' && $_c['hs_auth_method'] == 'hchap'}
    <script type="text/javascript" src="/ui/ui/scripts/md5.js"></script>
    <script type="text/javascript">
        var hostname = "http://{$hostname}/login";
        var user = "{$_user['username']}";
        var pass = "{$_user['password']}";
        var dst = "{$apkurl}";
        var authdly = "2";
        var key = hexMD5('{$key1}' + pass + '{$key2}');
        var auth = hostname + '?username=' + user + '&dst=' + dst + '&password=' + key;
        document.write('<meta http-equiv="refresh" target="_blank" content="' + authdly + '; url=' + auth + '">');
    </script>
{/if}
{include file="customer/footer.tpl"}