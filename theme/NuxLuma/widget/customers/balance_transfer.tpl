
{if $_c['enable_balance'] == 'yes' && $_c['allow_balance_transfer'] == 'yes'}
    <div class="card nux-home-balance">
        <div class="box-header card-header">
            <h4 class="box-title">{Lang::T("Transfer Balance")}</h4>
        </div>
        <div class="card-body">
            <form method="post" onsubmit="return askConfirm()" role="form" action="{Text::url('home')}">
                <input type="hidden" name="csrf_token" value="{$csrf_token}">
                <div class="nux-home-balance-form">
                    <div class="nux-home-field">
                        <input type="text" id="nux-balance-username" name="username" class="form-control" required
                            placeholder="{Lang::T('Friend Usernames')}">
                    </div>
                    <div class="nux-home-field">
                        <input type="number" id="nux-balance-amount" name="balance" autocomplete="off" class="form-control"
                            required placeholder="{Lang::T('Balance Amount')}">
                    </div>
                    <div class="nux-home-submit">
                        <button class="btn btn-primary" id="nux-balance-send" type="submit" name="send"
                            onclick="return ask(this, '{Lang::T(" Are You Sure?")}')" value="balance"><i
                                class="ti ti-send" aria-hidden="true"></i> {Lang::T('Transfer Balance')}</button>
                    </div>
                </div>
            </form>
            <script>
                function askConfirm() {
                    if (confirm('{Lang::T('Send yours balance ? ')}')) {
                    setTimeout(() => {
                        document.getElementById('nux-balance-send').setAttribute('disabled', '');
                    }, 1000);
                    return true;
                }
                return false;
                }
            </script>
        </div>
    </div>
{/if}