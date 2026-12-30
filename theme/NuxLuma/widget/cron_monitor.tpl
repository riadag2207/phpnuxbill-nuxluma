<div class="card nux-dashboard-status-card">
    <div class="card-body nux-system-status">
        {if $run_date && strtotime($run_date) && $smarty.now >= strtotime($run_date) && $smarty.now-strtotime($run_date)<=3600}
            <span class="avatar bg-green-lt text-green"><i class="ti ti-circle-check" aria-hidden="true"></i></span>
            <div><div class="fw-medium">{Lang::T('Cron Job last ran on')}</div><div class="text-secondary small">{$run_date|escape:'html'}</div></div>
        {elseif $run_date && strtotime($run_date) && $smarty.now-strtotime($run_date)>3600}
            <span class="avatar bg-yellow-lt text-yellow"><i class="ti ti-clock-exclamation" aria-hidden="true"></i></span>
            <div><div class="fw-medium">{Lang::T('Cron has not run for over 1 hour. Please check your setup.')}</div><div class="text-secondary small">{$run_date|escape:'html'}</div></div>
        {elseif $run_date}
            <span class="avatar bg-secondary-lt text-secondary"><i class="ti ti-clock" aria-hidden="true"></i></span>
            <div><div class="fw-medium">{if $_c['language']=='indonesia'}Waktu cron tidak dapat diverifikasi{else}Cron time could not be verified{/if}</div><div class="text-secondary small">{$run_date|escape:'html'}</div></div>
        {else}
            <span class="avatar bg-red-lt text-red"><i class="ti ti-alert-triangle" aria-hidden="true"></i></span>
            <div><div class="fw-medium">{Lang::T('Cron appear not been setup, please check your cron setup.')}</div></div>
        {/if}
    </div>
</div>
