{include file="sections/header.tpl"}


<div class="row">
    <div class="col-sm-12">
        <div class="panel card panel-hovered mb20 mb-3 panel-primary">
            <div class="panel-heading card-header justify-content-between"><span class="card-title">{Lang::T('Manage Contact')}</span>
                {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                <div class="btn-group pull-right float-end">
                    <a class="btn btn-primary btn-xs btn-sm" title="save"
                        href="{Text::url('customers/csv&token=', $csrf_token)}" onclick="return ask(this, '{Lang::T("
                        This will export to CSV")}?')"><span class="glyphicon glyphicon-download ti ti-download"
                            aria-hidden="true"></span> CSV</a>
                </div>
                {/if}
            </div>
            <div class="panel-body card-body">
                <form id="site-search" method="post" action="{Text::url('customers')}">
                    <input type="hidden" name="csrf_token" value="{$csrf_token}">
                    <div class="row g-2 align-items-center mb-3 nux-filter-toolbar">
                        <div class="col-lg-4">
                            <div class="input-group">
                                <span class="input-group-addon input-group-text">{Lang::T('Order ')}&nbsp;&nbsp;</span>
                                <div class="row row-no-gutters g-0">
                                    <div class="col-7">
                                        <select class="form-select" id="order" name="order">
                                            <option value="username" {if $order eq 'username' }selected{/if}>
                                                {Lang::T('Username')}</option>
                                            <option value="fullname" {if $order eq 'fullname' }selected{/if}>
                                                {Lang::T('First Name')}</option>
                                            <option value="lastname" {if $order eq 'lastname' }selected{/if}>
                                                {Lang::T('Last Name')}</option>
                                            <option value="created_at" {if $order eq 'created_at' }selected{/if}>
                                                {Lang::T('Created Date')}</option>
                                            <option value="balance" {if $order eq 'balance' }selected{/if}>
                                                {Lang::T('Balance')}</option>
                                            <option value="status" {if $order eq 'status' }selected{/if}>
                                                {Lang::T('Status')}</option>
                                        </select>
                                    </div>
                                    <div class="col-5">
                                        <select class="form-select" id="orderby" name="orderby">
                                            <option value="asc" {if $orderby eq 'asc' }selected{/if}>
                                                {Lang::T('Ascending')}</option>
                                            <option value="desc" {if $orderby eq 'desc' }selected{/if}>
                                                {Lang::T('Descending')}</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-3">
                            <div class="input-group">
                                <span class="input-group-addon input-group-text">{Lang::T('Status')}</span>
                                <select class="form-control form-select" id="filter" name="filter">
                                    {foreach $statuses as $status}
                                    <option value="{$status}" {if $filter eq $status }selected{/if}>{Lang::T($status)}
                                    </option>
                                    {/foreach}
                                </select>
                            </div>
                        </div>
                        <div class="col-lg-4">
                            <div class="input-group">
                                <input type="text" name="search" class="form-control"
                                    placeholder="{Lang::T('Search')}..." value="{$search}">
                                <div class="input-group-btn">
                                    <button class="btn btn-primary" type="submit"><span class="fa fa-search ti ti-search"></span>
                                        {Lang::T('Search')}</button>
                                    <button class="btn btn-info" type="submit" name="export" value="csv">
                                        <span class="glyphicon glyphicon-download ti ti-download" aria-hidden="true"></span> CSV
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-1">
                            <a href="{Text::url('customers/add')}" class="btn btn-primary w-100"
                                title="{Lang::T('Add')}">
                                <i class="ti ti-user-plus" aria-hidden="true"></i>
                            </a>
                        </div>
                    </div>
                </form>
                <div class="table-responsive table_mobile">
                    <div class="d-flex flex-wrap gap-2 align-items-center mb-3">
                        <span>Show</span>
                        <select class="form-select w-auto" id="per_page" name="per_page" onchange="changePerPage(this)">
                            <option value="10" {if $cookie eq 10}selected{/if}>10</option>
                            <option value="25" {if $cookie eq 25}selected{/if}>25</option>
                            <option value="50" {if $cookie eq 50}selected{/if}>50</option>
                            <option value="100" {if $cookie eq 100}selected{/if}>100</option>
                            <option value="200" {if $cookie eq 200}selected{/if}>200</option>
                            <option value="500" {if $cookie eq 500}selected{/if}>500</option>
                            <option value="1000" {if $cookie eq 1000}selected{/if}>1000</option>
                        </select>
                        <span>entries</span>
                    </div>
                    <table id="customerTable" class="table table-vcenter table-hover nux-customer-table nux-data-table">
                        <thead>
                            <tr>
                                <th><input type="checkbox" id="select-all"></th>
                                <th class="nux-customer-name">{Lang::T('Customer')}</th>
                                <th>{Lang::T('Balance')}</th>
                                <th class="nux-contact-column">{Lang::T('Contact')}</th>
                                <th>{Lang::T('Package')}</th>
                                <th class="nux-service-column">{Lang::T('Service Type')}</th>
                                <th>{Lang::T('Status')}</th>
                                <th>{Lang::T('Created On')}</th>
                                <th class="nux-manage-column">{Lang::T('Manage')}</th>
                            </tr>
                        </thead>
                        <tbody>
                            {foreach $d as $ds}
                            <tr {if $ds['status'] !='Active' }class="danger" {/if}>
                                <td><input type="checkbox" name="customer_ids[]" value="{$ds['id']}"></td>
                                <td class="nux-customer-name"><div class="nux-customer-identity">{if $ds['photo']}<a href="{$app_url}/{$UPLOAD_PATH}{$ds['photo']}" target="photo" class="nux-customer-photo" aria-label="{Lang::T('Photo')}"><img src="{$app_url}/{$UPLOAD_PATH}{$ds['photo']}.thumb.jpg" width="28" height="28" alt="" onerror="this.parentElement.hidden=true"></a>{/if}<div class="nux-customer-details"><a class="text-reset fw-semibold nux-customer-primary" href="{Text::url('customers/view/', $ds['id'])}">{$ds['fullname']}</a><a class="text-secondary nux-customer-secondary" href="{Text::url('customers/view/', $ds['id'])}">{$ds['username']}</a><span class="text-secondary nux-customer-secondary">{$ds['account_type']}</span></div></div></td>
                                <td>{Lang::moneyFormat($ds['balance'])}</td>
                                <td class="nux-contact-column"><div class="nux-contact-actions">
                                    {if $ds['phonenumber']}
                                    <a href="tel:{$ds['phonenumber']}" class="btn btn-default btn-outline-secondary btn-xs btn-sm"
                                        title="{Lang::T('Phone Number')}: {$ds['phonenumber']}" aria-label="{Lang::T('Phone Number')}"><i class="ti ti-phone" aria-hidden="true"></i></a>
                                    {/if}
                                    {if $ds['email']}
                                    <a href="mailto:{$ds['email']}" class="btn btn-default btn-outline-secondary btn-xs btn-sm"
                                        title="{Lang::T('Email')}: {$ds['email']}" aria-label="{Lang::T('Email')}"><i class="ti ti-mail" aria-hidden="true"></i></a>
                                    {/if}
                                    {if $ds['coordinates']}
                                    <a href="https://www.google.com/maps/dir//{$ds['coordinates']}/" target="_blank"
                                        class="btn btn-default btn-outline-secondary btn-xs btn-sm" title="{Lang::T('Location')}" aria-label="{Lang::T('Location')}"><i class="ti ti-map-pin" aria-hidden="true"></i></a>
                                    {/if}
                                </div></td>
                                <td class="nux-plan-cell" data-online="{Lang::T('Online')}" data-offline="{Lang::T('Offline')}" data-error="{Lang::T('Check failed')}" api-get-text="{Text::url('autoload/plan_is_active/')}{$ds['id']}">
                                    <span class="label badge label-default bg-secondary text-white">&bull;</span>
                                </td>
                                <td class="nux-service-column"><span class="fw-medium">{$ds['service_type']}</span><div class="text-secondary small">
                                    {$ds['pppoe_username']}
                                    {if !empty($ds['pppoe_username']) && !empty($ds['pppoe_ip'])}:{/if}
                                    {$ds['pppoe_ip']}</div>
                                </td>
                                <td>{Lang::T($ds['status'])}</td>
                                <td>{Lang::dateTimeFormat($ds['created_at'])}</td>
                                <td class="nux-manage-column"><div class="nux-row-actions">
                                    <a href="{Text::url('customers/view/')}{$ds['id']}" id="{$ds['id']}"
                                        style="margin: 0px"
                                        class="btn btn-outline-primary btn-sm"><i class="ti ti-eye" aria-hidden="true"></i> {Lang::T('View')}</a>
                                    <a href="{Text::url('customers/edit/', $ds['id'], '&token=', $csrf_token)}"
                                        id="{$ds['id']}" style="margin: 0px"
                                        class="btn btn-outline-secondary btn-sm"><i class="ti ti-pencil" aria-hidden="true"></i> {Lang::T('Edit')}</a>
                                    <a href="{Text::url('customers/sync/', $ds['id'], '&token=', $csrf_token)}"
                                        id="{$ds['id']}" class="btn btn-outline-secondary btn-sm"><i class="ti ti-refresh" aria-hidden="true"></i> {Lang::T('Sync')}</a>
                                    <a href="{Text::url('plan/recharge/', $ds['id'], '&token=', $csrf_token)}"
                                        id="{$ds['id']}" style="margin: 0px;"
                                        class="btn btn-primary btn-sm"><i class="ti ti-receipt" aria-hidden="true"></i> {Lang::T('Recharge')}</a>
                                </div></td>
                            </tr>
                            {/foreach}
                        </tbody>
                    </table>
                    <div class="row" style="padding: 5px">
                        <div class="col-lg-3 col-lg-offset-9 offset-lg-9">
                            <div class="btn-group btn-group-justified w-100" role="group">
                                <!-- <div class="btn-group" role="group">
                                    {if in_array($_admin['user_type'],['SuperAdmin','Admin'])}
                                    <button id="deleteSelectedTokens" class="btn btn-danger">{Lang::T('Delete
                                        Selected')}</button>
                                    {/if}
                                </div> -->
                                <div class="btn-group" role="group">
                                    <button id="sendMessageToSelected" class="btn btn-success">{Lang::T('Send
                                        Message')}</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                {include file="pagination.tpl"}
            </div>
        </div>
    </div>
</div>
<!-- Modal for Sending Messages -->
<div id="sendMessageModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="sendMessageModalLabel"
    aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="sendMessageModalLabel">{Lang::T('Send Message')}</h5>
                <button type="button" class="close" data-dismiss="modal" data-bs-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <select style="margin-bottom: 10px;" id="messageType" class="form-control form-select">
                    <option value="all">{Lang::T('All')}</option>
                    <option value="email">{Lang::T('Email')}</option>
                    <option value="inbox">{Lang::T('Inbox')}</option>
                    <option value="sms">{Lang::T('SMS')}</option>
                    <option value="wa">{Lang::T('WhatsApp')}</option>
                </select>
                <input type="text" style="margin-bottom: 10px;" class="form-control" id="subject-content" value=""
                    placeholder="{Lang::T('Enter message subject here')}">
                <textarea id="messageContent" class="form-control" rows="4"
                    placeholder="{Lang::T('Enter your message here...')}"></textarea>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal" data-bs-dismiss="modal">{Lang::T('Close')}</button>
                <button type="button" id="sendMessageButton" class="btn btn-primary">{Lang::T('Send Message')}</button>
            </div>
        </div>
    </div>
</div>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    // Select or deselect all checkboxes
    document.getElementById('select-all').addEventListener('change', function () {
        var checkboxes = document.querySelectorAll('input[name="customer_ids[]"]');
        for (var checkbox of checkboxes) {
            checkbox.checked = this.checked;
        }
    });

    $(document).ready(function () {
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

            // Open the modal
            $('#sendMessageModal').modal('show');
        });

        // Handle sending the message
        $('#sendMessageButton').on('click', function () {
            const message = $('#messageContent').val().trim();
            const messageType = $('#messageType').val();
            const subject = $('#subject-content').val().trim();


            if (!message) {
                Swal.fire({
                    title: 'Error!',
                    text: "{Lang::T('Please enter a message to send.')}",
                    icon: 'error',
                    confirmButtonText: 'OK'
                });
                return;
            }

            if (messageType == 'all' || messageType == 'inbox' || messageType == 'email' && !subject) {
                Swal.fire({
                    title: 'Error!',
                    text: "{Lang::T('Please enter a subject for the message.')}",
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
                    customer_ids: selectedCustomerIds,
                    message_type: messageType,
                    message: message
                },
                dataType: 'json',
                success: function (response) {
                    // Handle success response
                    if (response.status === 'success') {
                        Swal.fire({
                            title: 'Success!',
                            text: "{Lang::T('Message sent successfully.')}",
                            icon: 'success',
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
                    $('#messageContent').val(''); // Clear the message content
                },
                error: function () {
                    Swal.fire({
                        title: 'Error!',
                        text: "{Lang::T('Failed to send the message. Please try again.')}",
                        icon: 'error',
                        confirmButtonText: 'OK'
                    });
                },
                complete: function () {
                    // Re-enable the button and reset text
                    $('#sendMessageButton').prop('disabled', false).text('{Lang::T('Send Message')}');
                }
            });
        });
    });

    $(document).ready(function () {
        $('#sendMessageModal').on('show.bs.modal', function () {
            $(this).attr('inert', 'true');
        });
        $('#sendMessageModal').on('shown.bs.modal', function () {
            $('#messageContent').focus();
            $(this).removeAttr('inert');
        });
        $('#sendMessageModal').on('hidden.bs.modal', function () {
            // $('#button').focus();
        });
    });
</script>
<script>
    document.getElementById('messageType').addEventListener('change', function () {
        const messageType = this.value;
        const subjectField = document.getElementById('subject-content');

        subjectField.style.display = (messageType === 'all' || messageType === 'email' || messageType === 'inbox') ? 'block' : 'none';

        switch (messageType) {
            case 'all':
                subjectField.placeholder = 'Enter a subject for all channels';
                subjectField.required = true;
                break;
            case 'email':
                subjectField.placeholder = 'Enter a subject for email';
                subjectField.required = true;
                break;
            case 'inbox':
                subjectField.placeholder = 'Enter a subject for inbox';
                subjectField.required = true;
                break;
            default:
                subjectField.placeholder = 'Enter message subject here';
                subjectField.required = false;
                break;
        }
    });

    function changePerPage(select) {
        setCookie('customer_per_page', select.value, 365);
        setTimeout(() => {
            location.reload();
        }, 1000);
    }
</script>
{include file = "sections/footer.tpl" }