{include file="sections/header.tpl"}
<div class="card nux-message-log">
    <div class="card-header">
        <h3 class="card-title">{Lang::T('Message Log')}</h3>
        {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
        <div class="card-actions">
            <a class="btn btn-primary btn-sm" title="save" href="{Text::url('logs/message-csv')}" onclick="return ask(this, '{Lang::T('This will export to CSV')}?')"><i class="ti ti-download" aria-hidden="true"></i> CSV</a>
        </div>
        {/if}
    </div>
    <div class="card-body nux-message-log-controls">
        <form id="site-search" method="post" action="{Text::url('logs/message/')}">
            <label for="message-log-search" class="form-label">{Lang::T('Search')}</label>
            <div class="input-group">
                <span class="input-group-text"><i class="ti ti-search" aria-hidden="true"></i></span>
                <input type="text" name="q" id="message-log-search" class="form-control" value="{$q|escape:'html'}" placeholder="{Lang::T('Search')}...">
                <button class="btn btn-primary" type="submit">{Lang::T('Search')}</button>
            </div>
        </form>
        <form class="nux-message-retention" method="post" action="{Text::url('')}logs/message/">
            <div class="nux-message-retention-field">
                <label for="message-log-keep" class="form-label">{Lang::T('Keep Logs')}</label>
                <div class="input-group">
                    <input type="text" inputmode="numeric" id="message-log-keep" name="keep" class="form-control" placeholder="90" value="90">
                    <span class="input-group-text">{Lang::T('Days')}</span>
                </div>
            </div>
            <button type="submit" class="btn btn-outline-danger" onclick="return ask(this, '{Lang::T("Clear old logs?")}')"><i class="ti ti-trash" aria-hidden="true"></i> {Lang::T('Clean up Logs')}</button>
        </form>
    </div>
    <div class="nux-message-log-list list-group list-group-flush">
        <div class="nux-message-log-heading" aria-hidden="true">
            <span>{Lang::T('ID')}</span><span>{Lang::T('Date Sent')}</span><span>{Lang::T('Type')}</span><span>{Lang::T('Status')}</span><span class="text-end">{Lang::T('Details')}</span>
        </div>
        {if $d}
            {foreach $d as $ds}
            <details class="list-group-item nux-message-entry">
                <summary class="nux-message-log-row">
                    <span class="nux-message-id text-secondary">#{$ds['id']|escape:'html'}</span>
                    <span class="nux-message-date">{Lang::dateTimeFormat($ds['sent_at'])}</span>
                    <span class="nux-message-type fw-medium">{$ds['message_type']|escape:'html'}</span>
                    <span class="nux-message-status">
                        {if $ds['status'] == 'Success'}
                        <span class="badge bg-green-lt text-green">{$ds['status']|escape:'html'}</span>
                        {else}
                        <span class="badge bg-red-lt text-red">{$ds['status']|escape:'html'}</span>
                        {/if}
                    </span>
                    <span class="nux-message-expand"><span class="nux-message-more">{Lang::T('View')}</span><i class="ti ti-chevron-down" aria-hidden="true"></i></span>
                </summary>
                <div class="nux-message-log-detail">
                    {if $ds['message_content']}
                    <div class="nux-message-payload">
                        <div class="nux-message-detail-label"><i class="ti ti-message" aria-hidden="true"></i> {Lang::T('Message')}</div>
                        <div class="nux-message-text">{$ds['message_content']|escape:'html'}</div>
                    </div>
                    {/if}
                    {if $ds['error_message']}
                    <div class="nux-message-payload">
                        <div class="nux-message-detail-label"><i class="ti ti-info-circle" aria-hidden="true"></i> {Lang::T('Response')}</div>
                        <pre class="nux-message-response">{$ds['error_message']|escape:'html'}</pre>
                    </div>
                    {/if}
                    {if !$ds['message_content'] && !$ds['error_message']}<span class="text-secondary">-</span>{/if}
                </div>
            </details>
            {/foreach}
        {else}
            <div class="empty py-5">
                <div class="empty-icon"><i class="ti ti-message-off" aria-hidden="true"></i></div>
                <p class="empty-title">{Lang::T('No logs found.')}</p>
            </div>
        {/if}
    </div>
    {include file="pagination.tpl"}
</div>
{include file="sections/footer.tpl"}

