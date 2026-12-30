{include file="customer/header.tpl"}

<div class="nux-inbox">
    {if $tipe == 'view'}
    <div class="panel panel-default card">
        <div class="panel-body card-body">
            <h3>{$mail.subject|escape:'html':'UTF-8'}</h3>
            <h5>
                <strong>From:</strong> {$mail.from|escape:'html':'UTF-8'}
                <span class="pull-right text-muted float-end text-secondary" data-toggle="tooltip"
                    title="Read at {Lang::dateTimeFormat($mail.date_read)}">
                    {Lang::dateTimeFormat($mail.date_created)}
                </span>
            </h5>
            <hr>
            <div class="mailbox-read-message">
                {if Text::is_html($mail.body)}
                {$mail.body}
                {else}
                {nl2br($mail.body|htmlspecialchars_decode)}
                {/if}
            </div>
        </div>
        <div class="panel-footer clearfix card-footer">
            <div class="pull-left float-start">
                <a href="{Text::url('mail')}" class="btn btn-primary btn-sm"><i class="fa fa-arrow-left"></i>
                    {Lang::T("Back")}</a>
                <a href="{Text::url('mail/delete/')}{$mail.id}" class="btn btn-danger btn-sm"
                    onclick="return ask(this, '{Lang::T(" Delete")}?')"><i class="fa fa-trash-o"></i>
                    {Lang::T("Delete")}</a>
                <a href="https://api.whatsapp.com/send?text={if Text::is_html($mail.body)}{urlencode(strip_tags($mail.body))}{else}{urlencode($mail.body)}{/if}"
                    class="btn btn-success btn-sm"><i class="fa fa-share"></i> {Lang::T("Share")}</a>
            </div>
            <div class="pull-right float-end">
                {if $prev}
                <a href="{Text::url('mail/view/', $prev)}" class="btn btn-default btn-sm btn-outline-secondary"><i
                        class="fa fa-chevron-left"></i> {Lang::T("Previous")}</a>
                {/if}
                {if $next}
                <a href="{Text::url('mail/view/', $next)}" class="btn btn-default btn-sm btn-outline-secondary">{Lang::T("Next")} <i
                        class="fa fa-chevron-right"></i></a>
                {/if}
            </div>
        </div>
    </div>
    {else}
    <div class="card nux-inbox-list">
        <div class="card-header">
            <h3 class="card-title">{Lang::T('Inbox')}</h3>
            <form method="post" class="nux-inbox-search">
                <div class="input-group">
                    <input type="search" name="q" class="form-control" placeholder="{Lang::T('Search')|escape}..." aria-label="{Lang::T('Search')|escape}" value="{$q|escape:'html':'UTF-8'}">
                    <button class="btn btn-primary" type="submit" aria-label="{Lang::T('Search')|escape}"><i class="ti ti-search" aria-hidden="true"></i></button>
                </div>
            </form>
        </div>
        {if $mails}
        <div class="table-responsive">
            <table class="table table-vcenter table-hover mb-0 nux-inbox-table">
                <thead><tr><th>{Lang::T('Subject')}</th><th>{Lang::T('From')}</th><th>{Lang::T('Date')}</th></tr></thead>
                <tbody>
                    {foreach $mails as $mail}
                    <tr>
                        <td><a class="nux-inbox-subject" href="{Text::url('mail/view/')}{$mail.id|escape:'url'}">
                            <i class="ti {if $mail.date_read == null}ti-mail text-primary{else}ti-mail-opened text-secondary{/if}" aria-hidden="true"></i>
                            <span{if $mail.date_read == null} class="fw-semibold"{/if}>{$mail.subject|escape:'html':'UTF-8'}</span>
                        </a></td>
                        <td class="text-secondary">{$mail.from|escape:'html':'UTF-8'}</td>
                        <td class="text-secondary">{Lang::dateTimeFormat($mail.date_created)}</td>
                    </tr>
                    {/foreach}
                </tbody>
            </table>
        </div>
        {else}
        <div class="empty nux-inbox-empty">
            <div class="empty-icon"><span class="avatar avatar-xl bg-blue-lt text-blue"><i class="ti ti-mail-opened" aria-hidden="true"></i></span></div>
            <p class="empty-title">{Lang::T('No email found.')}</p>
            {if $q}<div class="empty-action"><a href="{Text::url('mail')}" class="btn btn-outline-primary btn-sm">{Lang::T('Reset')}</a></div>{/if}
        </div>
        {/if}
        <div class="card-footer nux-inbox-pagination">
            <a href="{Text::url('mail')}" class="btn btn-outline-secondary btn-sm" aria-label="{Lang::T('Refresh')|escape}"><i class="ti ti-refresh" aria-hidden="true"></i> {Lang::T('Refresh')}</a>
            <div class="btn-list">
            {if $p>0}<a href="{Text::url('mail&p=')}{$p-1}&q={urlencode($q)}" class="btn btn-outline-secondary btn-sm"><i class="ti ti-chevron-left" aria-hidden="true"></i> {Lang::T('Previous')}</a>{/if}
            {if count($mails)>=40}<a href="{Text::url('mail&p=')}{$p+1}&q={urlencode($q)}" class="btn btn-outline-secondary btn-sm">{Lang::T('Next')} <i class="ti ti-chevron-right" aria-hidden="true"></i></a>{/if}
            </div>
        </div>
    </div>
    {/if}
</div>
{include file="customer/footer.tpl"}