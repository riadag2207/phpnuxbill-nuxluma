{include file="sections/header.tpl"}

<div class="card nux-device-library">
    <div class="card-header">
        <h3 class="card-title">{Lang::T('Installed Devices')}</h3>
    </div>
    <div class="panel-body card-body">
        <div class="row row-cards row-deck g-3">
            {foreach $devices  as $d}
                <div class="col-12 col-sm-6 col-xl-4">
                    <div class="card nux-device-card">
                        <div class="card-header nux-device-header"><span class="avatar avatar-sm bg-blue-lt text-blue"><i class="ti ti-router" aria-hidden="true"></i></span><div><h3 class="card-title mb-1">{$d['title']}</h3><div class="small text-secondary">by {$d['author']}</div></div></div>
                        <div class="card-body">
                            <div class="text-secondary nux-device-description">{nl2br(strip_tags($d['description']))}</div>
                        </div>
                        <div class="card-footer"><div class="nux-device-links">
                                <span class="badge bg-secondary-lt text-secondary">{$d['file']}</span>
                                {foreach $d['url']  as $name => $url}
                                    <a href="{$url}" target="_blank" rel="noopener noreferrer" class="btn btn-outline-secondary btn-sm"><i class="ti ti-external-link" aria-hidden="true"></i> {$name}</a>
                                {/foreach}
                            </div>
                        </div>
                    </div>
                </div>
            {/foreach}
        </div>
    </div>
</div>

{include file="sections/footer.tpl"}
