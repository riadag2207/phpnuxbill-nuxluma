{if $_c.referral_enabled !== 'no'}
<div class="card nux-home-referral">
    <div class="box-header card-header">
        <h3 class="box-title"><i class="fa fa-users"></i> {Lang::T('Referral')}</h3>
        <div class="card-actions">
            <a href="{$_url}referrals" class="btn btn-outline-primary btn-sm">{Lang::T('View Details')}</a>
        </div>
    </div>
    <div class="box-body card-body">
        <!-- Referral intro -->
        <p class="text-secondary small">{Lang::T('Share your referral link with friends and earn rewards when they sign
            up!')}</p>

        <!-- Referral code and link -->
        <div class="referral-box">
            <div class="form-group">
                <div class="input-group">
                    <span class="input-group-addon input-group-text"><i class="fa fa-key"></i></span>
                    <input type="text" class="form-control" value="{$referral_code|escape:'html'}" readonly
                        placeholder="{Lang::T('Your Referral Code')}">
                    <span class="input-group-btn">
                        <button class="btn btn-default copy-button btn-outline-secondary" type="button"
                            data-clipboard-text="{$referral_code|escape:'html'}">
                            <i class="fa fa-copy"></i> {Lang::T('Copy')}
                        </button>
                    </span>
                </div>
                <small class="text-muted text-secondary">{Lang::T('Your unique referral code')}</small>
            </div>
        </div>

        <div class="nux-home-referral-stats">
            <div class="nux-referral-stat"><div class="text-secondary small">{Lang::T('Referred')}</div><strong>{count($referred_customers)}</strong><i class="ti ti-users text-primary" aria-hidden="true"></i></div>
            <div class="nux-referral-stat"><div class="text-secondary small">{Lang::T('Earned')}</div><strong><small>{$_c['currency_code']|escape:'html'}</small> {number_format($total_rewards,2)}</strong><i class="ti ti-wallet text-primary" aria-hidden="true"></i></div>
        </div>

        <!-- Share options -->
        <div class="share-section">
            <p><strong>{Lang::T('Share your link')}:</strong></p>
            <div class="nux-home-share-actions">
                <a href="https://wa.me/?text={urlencode($referral_link)|escape:'html'}" target="_blank" rel="noopener noreferrer"
                    class="btn btn-outline-success">
                    <i class="fab fa-whatsapp" aria-hidden="true"></i> WhatsApp
                </a>
                <a href="https://www.facebook.com/sharer/sharer.php?u={urlencode($referral_link)|escape:'html'}"
                    target="_blank" rel="noopener noreferrer" class="btn btn-outline-primary">
                    <i class="fab fa-facebook" aria-hidden="true"></i> Facebook
                </a>
                <a href="https://x.com/intent/tweet?url={urlencode($referral_link)|escape:'html'}&text={urlencode(Lang::T('Check out this website!'))|escape:'html'}"
                    target="_blank" rel="noopener noreferrer" class="btn btn-outline-secondary">
                    <i class="fab fa-twitter" aria-hidden="true"></i> Twitter
                </a>
            </div>
            <hr>
            {if $referrer}
            <p>{Lang::T('Referred by')}: <strong>{$referrer->referrer_name|escape:'html'}</strong></p>
            {else}
            <p>{Lang::T('Not referred by anyone')}</p>
            {/if}
        </div>
    </div>
</div>

<script>
    // Variables for JS to avoid XSS issues
    var copiedTitle = "{Lang::T('Copied!')|escape:'javascript'}";
    var copiedText = "{Lang::T('The text has been copied to your clipboard.')|escape:'javascript'}";
    var errorTitle = "{Lang::T('Oops...')|escape:'javascript'}";
    var errorText = "{Lang::T('Failed to copy. Please try manually.')|escape:'javascript'}";

    $(document).ready(function () {
        var clipboard = new ClipboardJS('.copy-button');

        clipboard.on('success', function (e) {
            Swal.fire({
                icon: 'success',
                title: copiedTitle,
                text: copiedText,
                showConfirmButton: false,
                timer: 1800
            });
            e.clearSelection();
        });

        clipboard.on('error', function (e) {
            Swal.fire({
                icon: 'error',
                title: errorTitle,
                text: errorText
            });
        });
    });
</script>
{/if}