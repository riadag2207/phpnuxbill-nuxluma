<div class="card nux-home-friend">
    <div class="box-header card-header">
        <h4 class="box-title">{Lang::T("Recharge a friend")}</h4>
    </div>
    <div class="card-body">
        <form method="post" role="form" action="{Text::url('home')}">
            <input type="hidden" name="csrf_token" value="{$csrf_token}">
            <div class="nux-home-inline-form">
                <div class="nux-home-field">
                    <input type="text" id="nux-friend-username" name="username" class="form-control" required
                        placeholder="{Lang::T('Friend username')}">
                </div>
                <div class="nux-home-submit">
                    <button class="btn btn-primary" id="nux-friend-send" type="submit" name="send"
                        onclick="return ask(this, '{Lang::T(" Are You Sure?")}')" value="plan"><i
                            class="ti ti-send" aria-hidden="true"></i> {Lang::T('Recharge')}</button>
                </div>
            </div>
        </form>
    </div>
</div>
