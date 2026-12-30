{include file="sections/header.tpl"}

<div class="nux-customer-native nux-customer-legacy">
<div class="card">
    <div class="card-header justify-content-between flex-wrap gap-2">
        <h3 class="card-title">{Lang::T('Manage Contact')}</h3>
        <div class="card-actions d-flex align-items-center gap-2">
            {if $online_check}<span class="text-secondary small"><span class="status-dot status-dot-animated bg-green"></span> {Lang::T('Online')}: <span data-online-count>{$status_counts['Online']|default:'-'}</span></span>{/if}
            {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
            <a class="btn btn-primary btn-sm" href="{Text::url('customers/csv&token=', $csrf_token)}" title="{Lang::T('This will export to CSV')}" onclick="return ask(this, '{Lang::T('This will export to CSV')}?')"><i class="ti ti-download" aria-hidden="true"></i> CSV</a>
            {/if}
        </div>
    </div>
    <div class="card-body">
        <form id="site-search" method="post" action="{Text::url('customers')}">
            <input type="hidden" name="csrf_token" value="{$csrf_token}">
            <div class="row g-2 align-items-center nux-legacy-filters">
                <div class="col-12 col-lg-4">
                    <div class="input-group nux-legacy-order">
                        <span class="input-group-text">{Lang::T('Order')}</span>
                        <select class="form-select" id="order" name="order" aria-label="{Lang::T('Order')}">
                            <option value="username" {if $order eq 'username'}selected{/if}>{Lang::T('Username')}</option>
                            <option value="fullname" {if $order eq 'fullname'}selected{/if}>{Lang::T('First Name')}</option>
                            <option value="lastname" {if $order eq 'lastname'}selected{/if}>{Lang::T('Last Name')}</option>
                            <option value="created_at" {if $order eq 'created_at'}selected{/if}>{Lang::T('Created Date')}</option>
                            <option value="balance" {if $order eq 'balance'}selected{/if}>{Lang::T('Balance')}</option>
                            <option value="status" {if $order eq 'status'}selected{/if}>{Lang::T('Status')}</option>
                        </select>
                        <select class="form-select" id="orderby" name="orderby" aria-label="{Lang::T('Order')}">
                            <option value="asc" {if $orderby eq 'asc'}selected{/if}>{Lang::T('Ascending')}</option>
                            <option value="desc" {if $orderby eq 'desc'}selected{/if}>{Lang::T('Descending')}</option>
                        </select>
                    </div>
                </div>
                <div class="col-12 col-lg-3">
                    <div class="input-group">
                        <span class="input-group-text">{Lang::T('Status')}</span>
                        <select class="form-select" id="filter" name="filter" aria-label="{Lang::T('Status')}">
                            <option value="All" {if $filter eq 'All'}selected{/if}>{Lang::T('All')}</option>
                            {if $online_check}<option value="Online" {if $filter eq 'Online'}selected{/if}>{Lang::T('Online')}</option>{/if}
                            {foreach $statuses as $status}<option value="{$status|escape}" {if $filter eq $status}selected{/if}>{Lang::T($status)}</option>{/foreach}
                        </select>
                    </div>
                </div>
                <div class="col-12 col-lg-4"><div class="d-flex align-items-stretch gap-2">
                    <div class="input-group flex-fill">
                        <input type="search" name="search" value="{$search|escape}" class="form-control" placeholder="{Lang::T('Search')}..." aria-label="{Lang::T('Search')}" autocomplete="off">
                        <button type="submit" class="btn btn-primary"><i class="ti ti-search" aria-hidden="true"></i> {Lang::T('Search')}</button>
                    </div>
                    <button type="submit" class="btn btn-primary" name="export" value="csv" title="{Lang::T('This will export to CSV')}"><i class="ti ti-download" aria-hidden="true"></i> CSV</button>
                </div></div>
                <div class="col-12 col-lg-1"><a href="{Text::url('customers/add')}" class="btn btn-primary w-100" aria-label="{Lang::T('Add')}" title="{Lang::T('Add')}"><i class="ti ti-user-plus" aria-hidden="true"></i><span class="d-lg-none">{Lang::T('Add')}</span></a></div>
            </div>
            <div class="d-flex align-items-center flex-wrap gap-2 my-3">
                <label for="per_page" class="mb-0">{Lang::T('Show')}</label>
                <select class="form-select w-auto" id="per_page" name="per_page" onchange="changePerPage(this)">
                    {foreach $per_page_options as $n}<option value="{$n}" {if $cookie eq $n}selected{/if}>{$n}</option>{/foreach}
                </select>
                <span>{Lang::T('entries')}</span>
                <span class="text-secondary ms-auto small">{$total_customers|number_format} {Lang::T('customers')}{if $filter neq 'All'} · {Lang::T($filter)}{/if}</span>
            </div>
        </form>
        <div class="py-2 px-3 mb-2 border rounded bg-primary-lt d-flex gap-3 align-items-center justify-content-between" id="clBulk" hidden>
            <span><b id="clBulkN">0</b> {Lang::T('selected')}</span>
            <button type="button" id="sendMessageToSelected" class="btn btn-primary btn-sm"><i class="ti ti-send" aria-hidden="true"></i> {Lang::T('Send Message')}</button>
        </div>
        <div class="d-md-none py-2"><label class="form-check mb-0"><input class="form-check-input" type="checkbox" id="select-all-mobile"><span class="form-check-label">{Lang::T('Select all')}</span></label></div>
        <div class="table-responsive nux-customer-table-wrap">
        <table id="customerTable" class="table table-vcenter table-hover table-with-loader table-mobile-md nux-customer-table"{if $online_check} data-online-url="{Text::url('autoload/customers_online')}" data-online-none="{Lang::T('No active plan')|escape}"{/if}>
            <thead><tr>
                <th class="w-1"><input class="form-check-input m-0 align-middle" type="checkbox" id="select-all" aria-label="{Lang::T('Select all')}"></th>
                <th class="nux-customer-name">{Lang::T('Customer')}</th>
                <th>{Lang::T('Balance')}</th>
                <th class="nux-contact-column">{Lang::T('Contact')}</th>
                <th>{Lang::T('Package')}</th>
                <th class="nux-service-column">{Lang::T('Service Type')}</th>
                <th>{Lang::T('Status')}</th>
                {if $online_check}<th>{Lang::T('Connection')}</th>{/if}
                <th>{Lang::T('Created On')}</th>
                <th class="nux-manage-column">{Lang::T('Manage')}</th>
            </tr></thead>
            <tbody>
            {foreach $d as $ds}
            <tr>
                <td class="w-1"><input class="form-check-input m-0 align-middle" type="checkbox" name="customer_ids[]" value="{$ds['id']|escape}" aria-label="{$ds['username']|escape}"></td>
                <td class="nux-customer-name" data-label="{Lang::T('Customer')}">
                    <div class="nux-customer-identity">
                    {if !empty($ds['photo']) && strpos($ds['photo'], 'default') === false}<a class="nux-customer-photo" href="{$app_url}/{$UPLOAD_PATH}{$ds['photo']|escape}" target="photo" rel="noopener" aria-label="{Lang::T('Photo')}"><img src="{$app_url}/{$UPLOAD_PATH}{$ds['photo']|escape}.thumb.jpg" width="28" height="28" alt="" onerror="this.parentElement.hidden=true"></a>{/if}
                    <div class="nux-customer-details">
                        <a class="text-reset fw-semibold nux-customer-primary nux-customer-link" href="{Text::url('customers/view/', $ds['id'])}">{$ds['fullname']|escape}</a>
                        <a class="text-secondary nux-customer-secondary" href="{Text::url('customers/view/', $ds['id'])}">{$ds['username']|escape}</a>
                        {if $ds['account_type']}<span class="text-secondary nux-customer-secondary">{$ds['account_type']|escape}</span>{/if}
                    </div></div>
                </td>
                <td data-label="{Lang::T('Balance')}" class="text-nowrap">{Lang::moneyFormat($ds['balance'])}</td>
                <td class="nux-contact-column" data-label="{Lang::T('Contact')}"><div class="nux-contact-actions">
                    {if strlen(preg_replace('/\D/', '', $ds['phonenumber'])) >= 5}<a href="tel:{$ds['phonenumber']|escape}" class="btn btn-outline-secondary btn-sm btn-icon" title="{Lang::T('Phone Number')}: {$ds['phonenumber']|escape}" aria-label="{Lang::T('Phone Number')}"><i class="ti ti-phone" aria-hidden="true"></i></a>{/if}
                    {if strpos($ds['email'], '@') !== false}<a href="mailto:{$ds['email']|escape}" class="btn btn-outline-secondary btn-sm btn-icon" title="{Lang::T('Email')}: {$ds['email']|escape}" aria-label="{Lang::T('Email')}"><i class="ti ti-mail" aria-hidden="true"></i></a>{/if}
                    {if $ds['coordinates']}<a href="https://www.google.com/maps/dir//{$ds['coordinates']|escape:'url'}/" target="_blank" rel="noopener" class="btn btn-outline-secondary btn-sm btn-icon" title="{Lang::T('Location')}" aria-label="{Lang::T('Location')}"><i class="ti ti-map-pin" aria-hidden="true"></i></a>{/if}
                </div></td>
                <td data-label="{Lang::T('Package')}" class="nux-plan-cell nux-customer-package" api-get-text="{Text::url('autoload/plan_is_active/')}{$ds['id']}"><span class="text-secondary">&bull;</span></td>
                <td data-label="{Lang::T('Service Type')}" class="nux-service-column"><span class="fw-medium">{$ds['service_type']|escape}</span>{if !empty($ds['pppoe_username']) || !empty($ds['pppoe_ip'])}<div class="text-secondary small">{$ds['pppoe_username']|escape}{if !empty($ds['pppoe_username']) && !empty($ds['pppoe_ip'])}:{/if}{$ds['pppoe_ip']|escape}</div>{/if}</td>
                <td data-label="{Lang::T('Status')}" class="{if in_array($ds['status']|lower,['banned','suspended','expired'])}text-danger{elseif $ds['status']|lower eq 'limited'}text-yellow{elseif $ds['status']|lower eq 'disabled'}text-secondary{/if}">{Lang::T($ds['status'])}</td>
                {if $online_check}<td data-label="{Lang::T('Connection')}" class="cust-online-cell" data-online-for="{$ds['id']}"><span class="text-secondary">.</span></td>{/if}
                <td data-label="{Lang::T('Created On')}" class="text-nowrap">{Lang::dateTimeFormat($ds['created_at'])}</td>
                <td data-label="{Lang::T('Manage')}" class="nux-manage-column"><div class="nux-row-actions">
                    <a href="{Text::url('customers/view/', $ds['id'])}" class="btn btn-outline-primary btn-sm"><i class="ti ti-eye" aria-hidden="true"></i> {Lang::T('View')}</a>
                    <a href="{Text::url('customers/edit/', $ds['id'], '&token=', $csrf_token)}" class="btn btn-outline-secondary btn-sm"><i class="ti ti-pencil" aria-hidden="true"></i> {Lang::T('Edit')}</a>
                    <a href="{Text::url('customers/sync/', $ds['id'], '&token=', $csrf_token)}" class="btn btn-outline-secondary btn-sm"><i class="ti ti-refresh" aria-hidden="true"></i> {Lang::T('Sync')}</a>
                    <a href="{Text::url('plan/recharge/', $ds['id'], '&token=', $csrf_token)}" class="btn btn-primary btn-sm"><i class="ti ti-receipt" aria-hidden="true"></i> {Lang::T('Recharge')}</a>
                </div></td>
            </tr>
            {foreachelse}<tr class="nux-customer-empty"><td colspan="{if $online_check}10{else}9{/if}"><div class="empty p-4"><div class="empty-title">{if $filter eq 'Online' && $search eq ''}{Lang::T('Nobody is online right now')}{else}{Lang::T('No customers found')}{/if}</div>{if $search neq ''}<div class="empty-subtitle text-secondary">{Lang::T('Nothing matches your search in this status.')}</div><a href="{Text::url('customers', '&filter=All')}" class="btn mt-2">{Lang::T('Search all statuses')}</a>{else}<a class="btn btn-primary mt-2" href="{Text::url('customers/add')}">{Lang::T('Add')}</a>{/if}</div></td></tr>
            {/foreach}
            </tbody>
        </table>
        </div>
        {include file="pagination.tpl"}
    </div>
</div>
</div>

<!-- Modal for Sending Messages -->
<div id="sendMessageModal" class="modal fade cm-modal" tabindex="-1" role="dialog" aria-labelledby="sendMessageModalLabel"
    aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <span class="cm-ico"><i class="fa fa-paper-plane" aria-hidden="true"></i></span>
                <div class="cm-head__text">
                    <h5 class="cm-title" id="sendMessageModalLabel">{Lang::T('Send Message')}</h5>
                    <p class="cm-sub"><b id="cmCount">0</b> {Lang::T('customers selected')}</p>
                </div>
                <button type="button" class="btn btn-icon btn-ghost-secondary ms-auto" data-bs-dismiss="modal" aria-label="{Lang::T('Close')}"><i class="fa fa-times" aria-hidden="true"></i></button>
            </div>
            <div class="modal-body">
                <fieldset class="cm-group">
                    <legend>{Lang::T('Send through')}</legend>
                    <div class="cm-chips" id="via">
                        <label class="cm-chip"><input type="checkbox" id="sms" name="sms" value="1"><span><i class="fa fa-mobile" aria-hidden="true"></i> {Lang::T('SMS')}</span></label>
                        <label class="cm-chip"><input type="checkbox" id="wa" name="wa" value="1"><span><i class="fa fa-comment" aria-hidden="true"></i> {Lang::T('WA')}</span></label>
                        <label class="cm-chip"><input type="checkbox" id="email" name="email" value="1"><span><i class="fa fa-envelope" aria-hidden="true"></i> {Lang::T('Email')}</span></label>
                        <label class="cm-chip"><input type="checkbox" id="inbox" name="inbox" value="1"><span><i class="fa fa-inbox" aria-hidden="true"></i> {Lang::T('Inbox')}</span></label>
                        <label class="cm-chip"><input type="checkbox" id="push" name="push" value="1"><span><i class="fa fa-bell" aria-hidden="true"></i> {Lang::T('Push')}</span></label>
                    </div>
                </fieldset>
                <div class="cm-field" id="cmSubjectBox" hidden>
                    <label for="subject-content">{Lang::T('Subject')}</label>
                    <input type="text" class="form-control" id="subject-content" autocomplete="off"
                        placeholder="{Lang::T('Enter message subject here')}">
                </div>
                <div class="cm-field">
                    <label for="messageContent">{Lang::T('Message')}</label>
                    <textarea id="messageContent" class="form-control" rows="5"
                        placeholder="{Lang::T('Enter your message here...')}"></textarea>
                    <small class="cm-hint"><span id="cmChars">0</span> {Lang::T('characters')}</small>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn" data-bs-dismiss="modal"><i class="fa fa-times" aria-hidden="true"></i> {Lang::T('Close')}</button>
                <button type="button" id="sendMessageButton" class="btn btn-primary"><i class="fa fa-paper-plane" aria-hidden="true"></i> {Lang::T('Send Message')}</button>
            </div>
        </div>
    </div>
</div>
<script src="{$app_url}/ui/ui/scripts/jquery.min.js"></script>
{if $online_check}<script src="{$app_url}/ui/ui/scripts/customer-online.js?2026.12.22" defer></script>{/if}

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const emailCheckbox = document.getElementById('email');
        const inboxCheckbox = document.getElementById('inbox');
        const pushCheckbox = document.getElementById('push');
        const subjectInput = document.getElementById('subject-content');
        const subjectBox = document.getElementById('cmSubjectBox');
        const content = document.getElementById('messageContent');
        const chars = document.getElementById('cmChars');

        function toggleSubjectField() {
            if (emailCheckbox.checked || inboxCheckbox.checked || pushCheckbox.checked) {
                subjectBox.hidden = false;
                subjectInput.required = true;
            } else {
                subjectBox.hidden = true;
                subjectInput.required = false;
                subjectInput.value = '';
            }
        }
        content.addEventListener('input', function () { chars.textContent = content.value.length; });

        emailCheckbox.addEventListener('change', toggleSubjectField);
        inboxCheckbox.addEventListener('change', toggleSubjectField);
        pushCheckbox.addEventListener('change', toggleSubjectField);

    });
</script>
<script>
    // Select or deselect all checkboxes
    (function () {
        var bulk = document.getElementById('clBulk'), n = document.getElementById('clBulkN'), all = document.getElementById('select-all'), mobile = document.getElementById('select-all-mobile');
        function boxes() { return document.querySelectorAll('input[name="customer_ids[]"]'); }
        function sync() {
            var c = 0, total = 0;
            boxes().forEach(function (b) { total++; if (b.checked) { c++; } });
            n.textContent = c;
            bulk.hidden = c === 0;
            all.checked = total > 0 && c === total;
            all.indeterminate = c > 0 && c < total; if (mobile) { mobile.checked=all.checked; mobile.indeterminate=all.indeterminate; }
        }
        all.addEventListener('change', function () {
            boxes().forEach(function (b) { b.checked = all.checked; });
            sync();
        });
        if (mobile) { mobile.addEventListener('change',function() { boxes().forEach(function(b) { b.checked=mobile.checked; }); sync(); }); }
        boxes().forEach(function (b) { b.addEventListener('change', sync); });
        // a click on the row (not on a link, a button or a box) opens the customer
        document.querySelectorAll('#customerTable tbody tr').forEach(function (tr) {
            tr.addEventListener('click', function (e) {
                if (e.target.closest('a, button, input, .dropdown, .label')) { return; }
                var a = tr.querySelector('.nux-customer-link');
                if (a) { window.location.href = a.href; }
            });
        });
    })();

    $(document).ready(function () {
        // Move modal to body to prevent stacking context or transform trapping issues
        $('#sendMessageModal').appendTo('body');

        // Initialize variables
        let selectedCustomerIds = [];

        // Collect selected customer IDs when the button is clicked
        $('#sendMessageToSelected').on('click', function () {
            selectedCustomerIds = $('input[name="customer_ids[]"]:checked').map(function () {
                return $(this).val();
            }).get();

            if (selectedCustomerIds.length === 0) {
                Swal.fire({
                    title: 'Error!',
                    text: "{Lang::T('Please select at least one customer to send a message.')}",
                    icon: 'error',
                    confirmButtonText: 'OK'
                });
                return;
            }

            $('#cmCount').text(selectedCustomerIds.length);
            $('#sendMessageModal').modal('show');
        });
        // Handle sending the message
        $('#sendMessageButton').on('click', function () {
            const message = $('#messageContent').val().trim();
            const sms = $('#sms').is(':checked') ? '1' : '0';
            const wa = $('#wa').is(':checked') ? '1' : '0';
            const email = $('#email').is(':checked') ? '1' : '0';
            const push = $('#push').is(':checked') ? '1' : '0';
            const inbox = $('#inbox').is(':checked') ? '1' : '0';
            const subject = $('#subject-content').val().trim();

            if (sms === '0' && wa === '0' && email === '0' && push === '0' && inbox === '0') {
                Swal.fire({
                    title: 'Error!',
                    text: "{Lang::T('Please select at least one channel type.')}",
                    icon: 'error',
                    confirmButtonText: 'OK'
                });
                return;
            }

            if ((email === '1' || inbox === '1' || push === '1') && !subject) {
                Swal.fire({
                    title: 'Error!',
                    text: "{Lang::T('Please enter a subject for the message.')}",
                    icon: 'error',
                    confirmButtonText: 'OK'
                });
                return;
            }

            if (!message) {
                Swal.fire({
                    title: 'Error!',
                    text: "{Lang::T('Please enter a message to send.')}",
                    icon: 'error',
                    confirmButtonText: 'OK'
                });
                return;
            }



            // Disable the button and show loading text
            $(this).prop('disabled', true).text('{Lang::T('Sending...')}');

            $.ajax({
                url: '?_route=message/send_bulk_selected',
                method: 'POST',
                data: {
                    csrf_token: '{$csrf_token}',
                    customer_ids: selectedCustomerIds,
                    sms: sms,
                    wa: wa,
                    push: push,
                    email: email,
                    inbox: inbox,
                    subject: subject,
                    message: message
                },
                dataType: 'json',
                success: function (response) {
                    // Handle success response
                    if (response.status === 'success') {
                        const failed = response.totalFailed || 0, skipped = response.totalSkipped || 0;
                        Swal.fire({
                            title: failed > 0 ? 'Done, with problems' : 'Success!',
                            text: "{Lang::T('Message sent successfully.')}" + ' ' + response.totalSent + ' sent, ' + failed + ' failed, ' + skipped + ' skipped.',
                            icon: failed > 0 ? 'warning' : 'success',
                            confirmButtonText: 'OK'
                        });
                    } else {
                        Swal.fire({
                            title: 'Error!',
                            text: "{Lang::T('Error sending message: ')}" + response.message,
                            icon: 'error',
                            confirmButtonText: 'OK'
                        });
                    }
                    $('#sendMessageModal').modal('hide');
                    $('#messageContent').val('').trigger('input'); // Clear the message content
                },
                error: function () {
                    Swal.fire({
                        title: 'Error!',
                        text: "{Lang::T('The request ended before a result came back. Sending may still be running, so check the message logs before trying again.')}",
                        icon: 'error',
                        confirmButtonText: 'OK'
                    });
                },
                complete: function () {
                    // Re-enable the button and reset text
                    $('#sendMessageButton').prop('disabled', false).html('<i class="fa fa-paper-plane" aria-hidden="true"></i> ' + $('<div>').text('{Lang::T('Send Message')}').html());
                }
            });
        });
    });

    $(document).ready(function () {
        $('#sendMessageModal').on('shown.bs.modal', function () {
            $('#messageContent').focus();
        });
    });
</script>
{include file = "sections/footer.tpl" }