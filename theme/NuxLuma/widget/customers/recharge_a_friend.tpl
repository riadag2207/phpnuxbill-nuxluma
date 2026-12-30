<div class="box card box-primary box-solid mb30 mb-4">
    <div class="box-header card-header">
        <h4 class="box-title card-title">{Lang::T("Recharge a friend")}</h4>
    </div>
    <div class="box-body card-body">
        <form method="post" role="form" action="{Text::url('home')}">
            <div class="nux-friend-form">
                <div class="nux-friend-input">
                    <input type="text" id="username" name="username" class="form-control" required
                        placeholder="{Lang::T('Friend username')}">
                </div>
                <div class="nux-friend-action">
                    <button class="btn btn-primary" id="sendBtn" aria-label="{Lang::T('Recharge a friend')}" type="submit" name="send"
                        onclick="return ask(this, '{Lang::T(" Are You Sure?")}')" value="plan"><i class="ti ti-send" aria-hidden="true"></i> {Lang::T('Send')}</button>
                </div>
            </div>
        </form>
    </div>
</div>
