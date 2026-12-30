<div class="row row-deck row-cards g-3 nux-overview nux-dashboard-v11">
    {if in_array($_admin['user_type'],['SuperAdmin','Admin','Report'])}
    <div class="col-12 col-lg-6">
        <div class="card nux-dashboard-welcome">
            <div class="card-body">
                <div class="nux-welcome-copy"><h2 class="card-title">{Lang::T('Welcome')}, {$_admin['fullname']|default:$_admin['username']|escape:'html'}</h2><p class="text-secondary mb-0">{Lang::T('Dashboard')} · {$_c['CompanyName']|escape:'html'}</p></div>
                <svg class="nux-welcome-graphic" viewBox="0 0 184 138" fill="none" role="presentation" aria-hidden="true">
                    <circle cx="100" cy="68" r="52" fill="currentColor" opacity=".06"/>
                    <circle cx="100" cy="68" r="37" stroke="currentColor" stroke-width="1.5" stroke-dasharray="3 5" opacity=".25"/>
                    <path d="M62 59c21-20 55-20 76 0M73 71c15-14 39-14 54 0M85 83c8-7 22-7 30 0" stroke="currentColor" stroke-width="4" stroke-linecap="round"/>
                    <circle cx="100" cy="94" r="3.8" fill="currentColor"/>
                    <rect x="49" y="105" width="102" height="19" rx="6" fill="var(--nux-surface)" stroke="currentColor" stroke-width="2"/>
                    <path d="M60 105V85m80 20V85" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"/>
                    <circle cx="62" cy="114.5" r="2" fill="#2fb344"/><circle cx="70" cy="114.5" r="2" fill="currentColor" opacity=".55"/>
                    <path d="M117 115h22" stroke="currentColor" stroke-width="2.8" stroke-linecap="round" opacity=".35"/>
                    <circle cx="141" cy="40" r="15" fill="var(--tblr-primary)" stroke="var(--nux-surface)" stroke-width="3"/>
                    <path d="m135 40 4 4 8-9" stroke="white" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
                <div class="nux-welcome-metrics">
                    <div class="nux-welcome-metric">
                        <div class="subheader">{Lang::T('Income Today')}</div>
                        <div class="h2"><span class="text-secondary fw-normal small">{$_c['currency_code']|escape}</span> {number_format($iday,0,$_c['dec_point'],$_c['thousands_sep'])}</div>
                        <a href="{Text::url('reports/by-date')}" class="small">{Lang::T('View Report')} <i class="ti ti-chevron-right" aria-hidden="true"></i></a>
                    </div>
                    <div class="nux-welcome-metric">
                        <div class="subheader">{Lang::T('Income This Month')}</div>
                        <div class="h2"><span class="text-secondary fw-normal small">{$_c['currency_code']|escape}</span> {number_format($imonth,0,$_c['dec_point'],$_c['thousands_sep'])}</div>
                        <a href="{Text::url('reports/by-period')}" class="small">{Lang::T('View Report')} <i class="ti ti-chevron-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    {/if}
    <div class="col-6 {if in_array($_admin['user_type'],['SuperAdmin','Admin','Report'])}col-lg-3{else}col-md-6{/if}">
        <div class="card nux-overview-kpi">
            <div class="card-body">
                <div class="subheader">{Lang::T('Customers')}</div>
                <div class="h1 nux-stat-value">{$c_all|escape}</div>
                {if $c_all>0 && $u_act>=0 && $u_all>=$u_act && $c_all>=$u_all}
                <div class="nux-customer-breakdown">
                    <div class="progress progress-sm" aria-hidden="true">
                        <div class="progress-bar bg-green" style="width:{round($u_act*100/$c_all,2)}%"></div>
                        <div class="progress-bar bg-red" style="width:{round(($u_all-$u_act)*100/$c_all,2)}%"></div>
                        <div class="progress-bar bg-secondary" style="width:{round(($c_all-$u_all)*100/$c_all,2)}%"></div>
                    </div>
                    <div class="nux-distribution">
                        <div><span><i class="status-dot bg-green me-1" aria-hidden="true"></i>{Lang::T('Active Users')}</span><strong>{$u_act|escape}</strong></div>
                        <div><span><i class="status-dot bg-red me-1" aria-hidden="true"></i>{Lang::T('Expired Users')}</span><strong>{$u_all-$u_act}</strong></div>
                        <div><span><i class="status-dot bg-secondary me-1" aria-hidden="true"></i>{Lang::T('Inactive Users')}</span><strong>{$c_all-$u_all}</strong></div>
                    </div>
                </div>
                {else}<div class="nux-dashboard-plain-metric"><i class="ti ti-users fs-1 text-primary" aria-hidden="true"></i></div>{/if}
                <a href="{Text::url('customers/list')}" class="nux-stat-link">{Lang::T('View Customers')}<i class="ti ti-chevron-right" aria-hidden="true"></i></a>
            </div>
        </div>
    </div>
    <div class="col-6 {if in_array($_admin['user_type'],['SuperAdmin','Admin','Report'])}col-lg-3{else}col-md-6{/if}">
        <div class="card nux-overview-kpi">
            <div class="card-body">
                <div class="subheader">{Lang::T('Active Customers')}</div>
                <div class="h1 nux-stat-value">{$u_act|escape}</div>
                {if $c_all>0 && $u_act>=0 && $u_act<=$c_all}
                    {assign var=activeRatio value=round($u_act*100/$c_all)}
                    <div class="nux-dashboard-gauge" role="img" aria-label="{Lang::T('Active Customers')|escape}: {$activeRatio}%">
                        <svg viewBox="0 0 160 88" focusable="false" aria-hidden="true">
                            <path class="gauge-track" d="M10,80 A70,70 0 0 1 150,80" fill="none" stroke-width="9" stroke-linecap="round"/>
                            {if $activeRatio>0}<path class="gauge-fill" d="M10,80 A70,70 0 0 1 150,80" fill="none" stroke-width="9" stroke-linecap="round" pathLength="100" stroke-dasharray="{$activeRatio} 100"/>{/if}
                        </svg>
                        <div class="gauge-label">{$activeRatio}%<small>{Lang::T('Active Customers')}</small></div>
                    </div>
                {else}<div class="nux-dashboard-plain-metric">{Lang::T('Active Customers')}</div>{/if}
                <a href="{Text::url('plan/list')}" class="nux-stat-link"><span class="badge bg-red-lt text-red">{if $u_all >= $u_act}{$u_all-$u_act} {Lang::T('Expired')}{else}&mdash;{/if}</span><i class="ti ti-chevron-right" aria-hidden="true"></i></a>
            </div>
        </div>
    </div>
</div>
