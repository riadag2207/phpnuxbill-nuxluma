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
<script src="{$app_url}/ui/ui/scripts/custom.js?2026.11.24.5"></script>

<script>{literal}
(function(){const overlay=document.getElementById('searchOverlay'),input=document.getElementById('searchTerm'),results=document.getElementById('searchResults');if(!overlay||!input||!results)return;document.body.appendChild(overlay);let timer,request,generation=0,selected=-1;
function cancel(){clearTimeout(timer);generation++;if(request)request.abort();}
function status(text){results.replaceChildren();let el=document.createElement('p');el.className='text-secondary text-center py-3 mb-0';el.textContent=text;results.append(el);}
function render(data){const doc=new DOMParser().parseFromString(data,'text/html'),list=document.createElement('div');list.className='list-group list-group-flush';selected=-1;for(const row of doc.querySelectorAll('a.search-item[href]')){let url;try{url=new URL(row.getAttribute('href'),document.baseURI)}catch(e){continue}if(url.origin!==location.origin||!/^(https?:)$/.test(url.protocol)||!url.searchParams.get('_route'))continue;let item=document.createElement('a');item.className='list-group-item list-group-item-action nux-search-row';item.href=url.href;let icon=document.createElement('span');icon.className='avatar avatar-sm bg-blue-lt';let i=document.createElement('i');i.className='ti ti-search';i.setAttribute('aria-hidden','true');icon.append(i);let info=document.createElement('span');info.className='nux-search-info';let title=document.createElement('span');title.className='fw-medium';title.textContent=row.querySelector('.search-item-title')?.textContent.trim()||row.textContent.trim();info.append(title);let sub=row.querySelector('.search-item-sub');if(sub){let small=document.createElement('small');small.className='text-secondary';small.textContent=sub.textContent.trim();info.append(small)}let badge=row.querySelector('.search-item-badge');if(badge){let chip=document.createElement('span');chip.className='badge bg-blue-lt';chip.textContent=badge.textContent.trim();item.append(icon,info,chip)}else item.append(icon,info);list.append(item);}results.replaceChildren();if(list.children.length)results.append(list);else status(doc.querySelector('.search-empty-state')?.textContent.trim()||results.dataset.empty);}
function fetchResults(immediate=false){cancel();const n=generation,query=input.value.trim();status('…');timer=setTimeout(()=>{request=$.ajax({url:'{/literal}{Text::url('global_search')}{literal}',type:'GET',data:{query},success(data){if(n===generation)render(data)},error(xhr,state){if(n===generation&&state!=='abort')status(results.dataset.error)}})},immediate?0:180);}
overlay.addEventListener('shown.bs.modal',()=>{input.focus();fetchResults(true)});overlay.addEventListener('hidden.bs.modal',()=>{cancel();input.value='';results.replaceChildren()});input.addEventListener('input',()=>fetchResults());input.addEventListener('keydown',e=>{let items=[...results.querySelectorAll('a.nux-search-row')];if(!items.length)return;if(e.key==='ArrowDown'||e.key==='ArrowUp'){e.preventDefault();selected=(selected+(e.key==='ArrowDown'?1:-1)+items.length)%items.length;items.forEach((el,i)=>el.classList.toggle('active',i===selected));items[selected].scrollIntoView({block:'nearest'})}else if(e.key==='Enter'&&selected>=0){e.preventDefault();items[selected].click()}});document.addEventListener('keydown',e=>{if((e.metaKey||e.ctrlKey)&&e.key.toLowerCase()==='k'){e.preventDefault();document.getElementById('openSearch')?.click()}});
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