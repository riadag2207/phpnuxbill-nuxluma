{$Announcement_Customer = "{$PAGES_PATH}/Announcement_Customer.html"}
{if file_exists($Announcement_Customer)}
    {capture assign=announcement}{include file=$Announcement_Customer}{/capture}
    {if trim($announcement) ne ""}
<div class="card">
    <div class="card-header"><h3 class="card-title">{Lang::T('Announcement')}</h3></div>
    <div class="card-body">{$announcement}</div>
</div>
    {/if}
{/if}
