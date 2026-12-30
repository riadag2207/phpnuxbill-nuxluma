{if $paginator && $paginator['count'] > 1}
<div class="nux-pagination" aria-label="{Lang::T('Pagination')}">
    <span class="small text-secondary">{Lang::T('Page')} {$paginator['page']} / {$paginator['count']}</span>
    <nav aria-label="{Lang::T('Page navigation')}">
        <ul class="pagination pagination-sm mb-0">
            <li class="page-item {if empty($paginator['prev'])}disabled{/if}">
                {if empty($paginator['prev'])}<span class="page-link" aria-disabled="true"><i class="ti ti-chevron-left" aria-hidden="true"></i> {Lang::T('Prev')}</span>
                {else}<a class="page-link" href="{$paginator['url']}{$paginator['prev']}" aria-label="{Lang::T('Previous')}"><i class="ti ti-chevron-left" aria-hidden="true"></i> {Lang::T('Prev')}</a>{/if}
            </li>
            {foreach $paginator['pages'] as $page}
                {if $page == '...'}<li class="page-item disabled"><span class="page-link">…</span></li>
                {elseif $paginator['page'] == $page}<li class="page-item active"><span class="page-link" aria-current="page">{$page}</span></li>
                {else}<li class="page-item"><a class="page-link" href="{$paginator['url']}{$page}">{$page}</a></li>{/if}
            {/foreach}
            <li class="page-item {if $paginator['page'] >= $paginator['count']}disabled{/if}">
                {if $paginator['page'] >= $paginator['count']}<span class="page-link" aria-disabled="true">{Lang::T('Next')} <i class="ti ti-chevron-right" aria-hidden="true"></i></span>
                {else}<a class="page-link" href="{$paginator['url']}{$paginator['next']}" aria-label="{Lang::T('Next')}">{Lang::T('Next')} <i class="ti ti-chevron-right" aria-hidden="true"></i></a>{/if}
            </li>
        </ul>
    </nav>
</div>
{/if}
