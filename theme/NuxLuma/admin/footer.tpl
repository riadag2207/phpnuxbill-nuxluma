</div></section>
<footer class="footer footer-transparent d-print-none nux-footer">
    <div class="pull-right float-end" id="version" onclick="location.href = '{Text::url('community')}#latestVersion';"></div>
    PHPNuxBill by <a href="https://github.com/hotspotbilling/phpnuxbill" rel="nofollow noreferrer noopener"
        target="_blank">iBNuX</a>, Theme: NuxLuma (based on <a href="https://tabler.io/" rel="nofollow noreferrer noopener"
        target="_blank">Tabler</a>)
</footer>
</div></div>
<script src="{$app_url}/ui/ui/scripts/plugins/select2.min.js"></script>
<script src="{$_theme|escape}/assets/summernote-bs5.min.js"></script>
<script src="{$app_url}/ui/ui/scripts/custom.js?2025.2.5"></script>

<script>{literal}
    (function () {
        const overlay = document.getElementById('searchOverlay');
        const input = document.getElementById('searchTerm');
        const results = document.getElementById('searchResults');
        document.body.appendChild(overlay);
        let timer, request, generation = 0;
        function status(text) {
            results.replaceChildren();
            const item = document.createElement('p');
            item.className = 'text-secondary text-center py-3 mb-0';
            item.textContent = text;
            results.append(item);
        }
        function cancelPending() {
            clearTimeout(timer);
            generation++;
            if(request) request.abort();
        }
        function render(data) {
            const parsed = new DOMParser().parseFromString(data, 'text/html');
            const list = document.createElement('div');
            list.className = 'list-group list-group-flush';
            for (const row of parsed.querySelectorAll('li')) {
                const link = row.querySelector('a[href]');
                if (!link) continue;
                let url;
                try { url = new URL(link.getAttribute('href'), document.baseURI); } catch(e) { continue; }
                if (url.origin !== location.origin || !/^customers\/view\/\d+$/.test(url.searchParams.get('_route') || '')) continue;
                const item = document.createElement('a');
                item.href = url.href;
                item.className = 'list-group-item list-group-item-action nux-search-row';
                const avatar = document.createElement('span');
                avatar.className = 'avatar avatar-sm bg-blue-lt';
                const icon = document.createElement('i');
                icon.className = 'ti ti-user';
                icon.setAttribute('aria-hidden', 'true');
                avatar.append(icon);
                const info = document.createElement('span');
                info.className = 'nux-search-info';
                const name = document.createElement('span');
                name.className = 'fw-medium';
                const username = link.textContent.trim();
                link.remove();
                name.textContent = row.textContent.trim().replace(/^\(|\)$/g, '') || username;
                info.append(name);
                if (name.textContent !== username) {
                    const secondary = document.createElement('small');
                    secondary.className = 'text-secondary';
                    secondary.textContent = username;
                    info.append(secondary);
                }
                const arrow = document.createElement('i');
                arrow.className = 'ti ti-chevron-right text-secondary';
                arrow.setAttribute('aria-hidden', 'true');
                item.append(avatar, info, arrow);
                list.append(item);
            }
            results.replaceChildren();
            if (list.children.length) results.append(list);
            else status(parsed.querySelector('body > p')?.textContent.trim() || results.dataset.empty);
        }
        overlay.addEventListener('shown.bs.modal', function () {
            input.focus();
            if (!input.value.trim()) status(results.dataset.hint);
        });
        overlay.addEventListener('hidden.bs.modal', function () {
            cancelPending();
            input.value = '';
            status(results.dataset.hint);
        });
        input.addEventListener('input', function () {
            cancelPending();
            const query = input.value.trim();
            if (!query) { status(results.dataset.hint); return; }
            const current = generation;
            results.replaceChildren();
            const spinner = document.createElement('div');
            spinner.className = 'spinner-border spinner-border-sm text-primary d-block mx-auto my-3';
            spinner.setAttribute('role', 'status');
            results.append(spinner);
            timer = setTimeout(function () {
                request = $.ajax({
                    url: '{/literal}{Text::url('search_user')}{literal}',
                    type: 'GET',
                    data: { query: query },
                    success: function (data) { if (current === generation) render(data); },
                    error: function (xhr, state) { if (current === generation && state !== 'abort') status(results.dataset.error); }
                });
            }, 200);
        });
    })();
{/literal}</script>



{if isset($xfooter)}
    {$xfooter}
{/if}
{literal}
    <script>
        var listAttApi;
        var posAttApi = 0;
        $(document).ready(function() {
            $('.select2').not('#personSelect').not('.select2-hidden-accessible').select2({width: '100%'});
            $('.select2tag').not('.select2-hidden-accessible').select2({width: '100%', tags: true});
            var listAtts = document.querySelectorAll(`button[type="submit"]`);
            listAtts.forEach(function(el) {
                if (el.addEventListener) { // all browsers except IE before version 9
                    el.addEventListener("click", function() {
                        var txt = $(this).html();
                        $(this).html(
                            `<span class="loading"></span>`
                        );
                        setTimeout(() => {
                            $(this).prop("disabled", true);
                        }, 100);
                        setTimeout(() => {
                            $(this).html(txt);
                            $(this).prop("disabled", false);
                        }, 5000);
                    }, false);
                } else {
                    if (el.attachEvent) { // IE before version 9
                        el.attachEvent("click", function() {
                            var txt = $(this).html();
                            $(this).html(
                                `<span class="loading"></span>`
                            );
                            setTimeout(() => {
                                $(this).prop("disabled", true);
                            }, 100);
                            setTimeout(() => {
                                $(this).html(txt);
                                $(this).prop("disabled", false);
                            }, 5000);
                        });
                    }
                }

            });
            setTimeout(() => {
                listAttApi = document.querySelectorAll(`[api-get-text]`);
                apiGetText();
            }, 500);
        });

        function ask(field, text){
            var txt = field.innerHTML;
            if (confirm(text)) {
                setTimeout(() => {
                    field.innerHTML = field.innerHTML.replace(`<span class="loading"></span>`, txt);
                    field.removeAttribute("disabled");
                }, 5000);
                return true;
            } else {
                setTimeout(() => {
                    field.innerHTML = field.innerHTML.replace(`<span class="loading"></span>`, txt);
                    field.removeAttribute("disabled");
                }, 500);
                return false;
            }
        }

        function apiGetText(){
            var el = listAttApi[posAttApi];
            if(el != undefined){
                $.get(el.getAttribute('api-get-text'), function(data) {
                    el.innerHTML = data;
                    posAttApi++;
                    if(posAttApi < listAttApi.length){
                        apiGetText();
                    }
                });
            }
        }

        function setKolaps() {
            var kolaps = getCookie('kolaps');
            if (kolaps) {
                setCookie('kolaps', false, 30);
            } else {
                setCookie('kolaps', true, 30);
            }
            return true;
        }

        function setCookie(name, value, days) {
            var expires = "";
            if (days) {
                var date = new Date();
                date.setTime(date.getTime() + (days * 24 * 60 * 60 * 1000));
                expires = "; expires=" + date.toUTCString();
            }
            document.cookie = name + "=" + (value || "") + expires + "; path=/";
        }

        function getCookie(name) {
            var nameEQ = name + "=";
            var ca = document.cookie.split(';');
            for (var i = 0; i < ca.length; i++) {
                var c = ca[i];
                while (c.charAt(0) == ' ') c = c.substring(1, c.length);
                if (c.indexOf(nameEQ) == 0) return c.substring(nameEQ.length, c.length);
            }
            return null;
        }

        $(function() {
            $('[data-toggle="tooltip"]').tooltip()
        })
        $("[data-toggle=popover]").popover();
    </script>
{/literal}

</body>

</html>