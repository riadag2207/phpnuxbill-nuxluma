<div class="panel card panel-info panel-hovered mb20 mb-3 activities">
    <div class="card-header"><h3 class="card-title">{Lang::T('Activity Log')}</h3><div class="card-actions"><a class="btn btn-outline-secondary btn-sm" href="{Text::url('logs')}">{Lang::T('View All')} <i class="ti ti-arrow-right" aria-hidden="true"></i></a></div></div>
    <div class="panel-body card-body">
        <ul class="list-unstyled nux-activity-list">
            {foreach $dlog as $dl}
                <li class="nux-activity-item">
                    <span class="avatar avatar-xs bg-blue-lt text-blue"><i class="ti ti-history" aria-hidden="true"></i></span><div class="nux-activity-body">
                    <span class="time small text-muted">{Lang::timeElapsed($dl['date'],true)}</span>
                    <p>{$dl['description']|escape:'html'}</p></div>
                </li>
            {/foreach}
        </ul>
    </div>
</div>