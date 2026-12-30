{include file="sections/header.tpl"}



{if empty($_c['github_token'])}
    <div class="alert alert-info nux-help-alert">
        <i class="glyphicon glyphicon-info-sign ti ti-info-circle"></i> {Lang::T('To download from private/paid repository')}, 
        <a href="{Text::url('')}settings/app#GithubAuthentication">{Lang::T('Set your Github Authentication first')}</a>
    </div>
{/if}

<div class="card mb-3 nux-plugin-installer">
    <div class="panel-heading card-header">
        <h3 class="panel-title card-title">{Lang::T('Plugin Installer')}</h3>
    </div>
    <div class="panel-body card-body">
        <form method="post" enctype="multipart/form-data" action="{Text::url('')}pluginmanager/dlinstall">
            <div class="row g-3 align-items-end">
                <div class="col-lg-5">
                    <label class="form-label" for="zip_plugin">File ZIP</label>
                    <input type="file" id="zip_plugin" name="zip_plugin" accept="application/zip" class="form-control input-sm" onchange="this.submit()">
                </div>
                <div class="col-lg-5">
                    <label class="form-label" for="gh_url">GitHub URL</label>
                    <input type="url" class="form-control input-sm" id="gh_url" name="gh_url" placeholder="https://github.com/...">
                </div>
                <div class="col-lg-2">
                    <button type="submit" class="btn btn-primary w-100"><i class="ti ti-download" aria-hidden="true"></i> {Lang::T('Install')}</button>
                </div>
            </div>
        </form>
    </div>
</div>

<ul class="nav nav-tabs nux-plugin-tabs mb-3" role="tablist">
    <li class="nav-item"><a class="nav-link active" href="#tab-plugin" data-toggle="tab" data-bs-toggle="tab">Plugin</a></li>
    <li class="nav-item"><a class="nav-link" href="#tab-pg" data-toggle="tab" data-bs-toggle="tab">Payment Gateway</a></li>
    <li class="nav-item"><a class="nav-link" href="#tab-device" data-toggle="tab" data-bs-toggle="tab">Devices</a></li>
</ul>

<div class="tab-content">
    {function name="render_grid" items=[] type="" id=""}
        <div role="tabpanel" class="tab-pane {if $id == 'tab-plugin'}active{/if}" id="{$id}">
            <div class="row row-cards row-deck g-3 list-container">
                {foreach $items as $item}
                    <div class="col-12 col-md-6 col-xl-4 item-card">
                        <div class="card nux-plugin-card">
                            <div class="card-header nux-plugin-header">
                                <span class="badge {if $item['ispaid']}bg-yellow-lt text-yellow{else}bg-green-lt text-green{/if}">
                                    {if $item['ispaid']}Premium{else}Free{/if}
                                </span>
                                <h3 class="card-title">{$item['name']}</h3>
                            </div>
                            <div class="card-body nux-plugin-description">{$item['description']}</div>
                            <div class="card-footer nux-plugin-footer">
                                <a href="{$item['url']}" target="_blank" class="btn btn-outline-secondary btn-icon btn-sm" title="Web" aria-label="Web"><i class="glyphicon glyphicon-globe ti ti-world"></i></a>
                                <a href="{$item['github']}" target="_blank" class="btn btn-outline-secondary btn-icon btn-sm" title="Source" aria-label="Source"><i class="ti ti-brand-github"></i></a>
                                <a href="{Text::url('')}pluginmanager/delete/{$type}/{$item['id']}" onclick="return ask(this, 'Delete?')" class="btn btn-outline-danger"><i class="glyphicon glyphicon-trash ti ti-trash"></i></a>
                                <a href="{Text::url('')}pluginmanager/install/{$type}/{$item['id']}" class="btn btn-primary ms-auto btn-sm"><i class="ti ti-download" aria-hidden="true"></i> {Lang::T('Install')}</a>
                            </div>
                        </div>
                    </div>
                {/foreach}
            </div>
            <div class="pagination-area nux-plugin-pagination"></div>
        </div>
    {/function}

    {call name="render_grid" items=$plugins type="plugin" id="tab-plugin"}
    {call name="render_grid" items=$pgs type="payment" id="tab-pg"}
    {call name="render_grid" items=$dvcs type="device" id="tab-device"}
</div>

{literal}
<script>
document.addEventListener("DOMContentLoaded", function() {
    const itemsPerPage = 6;

    function setupPagination(tabId) {
        const container = document.querySelector('#' + tabId);
        const items = Array.from(container.querySelectorAll('.item-card'));
        const paginationWrapper = container.querySelector('.pagination-area');paginationWrapper.classList.add("pagination","pagination-sm");paginationWrapper.setAttribute("role","navigation");
        const totalPages = Math.ceil(items.length / itemsPerPage);

        if (totalPages <= 1) return;

        function renderPagination(currentPage) {
            paginationWrapper.innerHTML = '';
            
            // Logika Pagination Dinamis (Maks 5 angka)
            let startPage = Math.max(1, currentPage - 2);
            let endPage = Math.min(totalPages, startPage + 4);
            
            if (endPage - startPage < 4) {
                startPage = Math.max(1, endPage - 4);
            }

            // Tombol First/Prev <<
            if (currentPage > 1) {
                createBtn('<<', 1);
            }

            for (let i = startPage; i <= endPage; i++) {
                if (i > 0) createBtn(i, i, i === currentPage);
            }

            // Tombol Next/Last >>
            if (currentPage < totalPages) {
                createBtn('>>', totalPages);
            }
        }

        function createBtn(text, page, isActive = false) {
            let btn = document.createElement('button');
            btn.innerText = text;
            btn.type="button";btn.className = "page-link " + (isActive ? "active" : ""); if(isActive)btn.setAttribute("aria-current","page");
            btn.onclick = function() {
                showPage(page);
                renderPagination(page);
                // Scroll ke atas container
                window.scrollTo({ top: container.offsetTop - 70, behavior: 'smooth' });
            };
            const li=document.createElement("li");li.className="page-item"+(isActive?" active":"");li.appendChild(btn);paginationWrapper.appendChild(li);
        }

        function showPage(page) {
            items.forEach((item, idx) => {
                item.style.display = (idx >= (page-1)*itemsPerPage && idx < page*itemsPerPage) ? "block" : "none";
            });
        }

        renderPagination(1);
        showPage(1);
    }

    setupPagination('tab-plugin');
    setupPagination('tab-pg');
    setupPagination('tab-device');
});
</script>
{/literal}

{include file="sections/footer.tpl"}
