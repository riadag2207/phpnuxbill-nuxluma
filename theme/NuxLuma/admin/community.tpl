{include file="sections/header.tpl"}

<div class="nux-community">
    <div class="text-secondary mb-3">
        <p>{Lang::T('Keep PHPNuxBill up to date, find help from people who run it, and support the project.')}</p>
    </div>

    <div class="row row-cards">
        <div class="col-lg-8 d-flex flex-column gap-3">

            <section class="card" id="update">
                <div class="card-header d-block">
                    <h2 class="card-title">{Lang::T('Updates')}</h2>
                    <p class="text-secondary mt-1 mb-0">{Lang::T('The updater backs up the files it replaces, installs the new version, and then applies the database changes.')}</p>
                </div>
                <div class="card-body">
                    <div class="alert alert-info d-flex align-items-center gap-3" id="cpStatus" role="status" aria-live="polite">
                        <i class="fa fa-refresh fa-spin" aria-hidden="true"></i>
                        <div><b class="d-block">{Lang::T('Checking for updates')}</b><span class="d-block small">&nbsp;</span></div>
                    </div>
                    <div class="row g-3 mb-3">
                        <div class="col-6"><div class="card card-sm"><div class="card-body" id="currentVersion"><div class="subheader">{Lang::T('Installed version')}</div><strong class="h2 mb-0 d-block">&hellip;</strong></div></div></div>
                        <div class="col-6"><div class="card card-sm"><div class="card-body" id="latestVersion"><div class="subheader">{Lang::T('Latest version')}</div><strong class="h2 mb-0 d-block">&hellip;</strong></div></div></div>
                    </div>

                    <div class="nux-community-actions">
                        {if $_admin['user_type'] eq 'SuperAdmin'}
                        <a href="./update.php" class="btn btn-primary" id="cpUpdateBtn"><i class="fa fa-cloud-download" aria-hidden="true"></i> {Lang::T('Install Latest Version')}</a>
                        {/if}
                        {* the page's script puts the newest release's own zip and page here *}
                        <a href="https://github.com/hotspotbilling/phpnuxbill/releases/latest" target="_blank" rel="noopener" class="btn" id="cpDownload"><i class="fa fa-download" aria-hidden="true"></i> {Lang::T('Download Latest Version')}</a>
                        {if $_admin['user_type'] eq 'SuperAdmin'}
                        <a href="{Text::url('community/rollback')}" class="btn"><i class="fa fa-history" aria-hidden="true"></i> {Lang::T('Select Old Version')}</a>
                        {/if}
                        <a href="./CHANGELOG.md" target="_blank" class="btn"><i class="fa fa-file-text" aria-hidden="true"></i> {Lang::T('Current Changelog')}</a>
                        <a href="https://github.com/hotspotbilling/phpnuxbill/releases/latest" target="_blank" rel="noopener" class="btn"><i class="fa fa-code-fork" aria-hidden="true"></i> {Lang::T('Release notes')}</a>
                        <a href="https://phpnuxbill.org/docs/using/updating-and-backups/" target="_blank" rel="noopener" class="btn"><i class="fa fa-book" aria-hidden="true"></i> {Lang::T('Update guide')}</a>
                    </div>
                    {if $_admin['user_type'] neq 'SuperAdmin'}
                    <p class="nux-community-note text-secondary small mt-3 pt-3 border-top" style="border-top:0;margin-top:10px;padding-top:0">{Lang::T('Only a SuperAdmin can install an update.')}</p>
                    {/if}

                    {if $_admin['user_type'] eq 'SuperAdmin'}
                    <div class="nux-community-note text-secondary small mt-3 pt-3 border-top">
                        {Lang::T('If you uploaded the update files yourself, the database may need changes too. Apply them here, or run php system/cron/migrate.php on the server for a large database.')}
                        <br><a href="./update.php?step=4" class="btn mt-3"><i class="fa fa-database" aria-hidden="true"></i> {Lang::T('Update Database')}</a>
                    </div>
                    {/if}
                </div>
            </section>

            <section class="card">
                <div class="card-header d-block">
                    <h2 class="card-title">{Lang::T('Get help from the community')}</h2>
                    <p class="text-secondary mt-1 mb-0">{Lang::T('Join the discussion to find solutions and support from a community ready to help.')}</p>
                </div>
                <div class="card-body">
                    <div class="row g-2">
                        <div class="col-12 col-md-6"><a class="card card-link card-sm text-reset" href="https://phpnuxbill.org/docs/" target="_blank" rel="noopener"><div class="card-body d-flex align-items-center gap-3"><span class="avatar bg-blue-lt text-blue"><i class="fa fa-book" aria-hidden="true"></i></span><div class="min-w-0"><div class="fw-medium">{Lang::T('Documentation')}</div><div class="text-secondary small">{Lang::T('Guides for setup, updating and everyday use')}</div></div></div></a></div>
                        <div class="col-12 col-md-6"><a class="card card-link card-sm text-reset" href="https://forum.phpnuxbill.org" target="_blank" rel="noopener"><div class="card-body d-flex align-items-center gap-3"><span class="avatar bg-blue-lt text-blue"><i class="fa fa-comments" aria-hidden="true"></i></span><div class="min-w-0"><div class="fw-medium">{Lang::T('Forum Discussions')}</div><div class="text-secondary small">{Lang::T('Ask questions and read answers')}</div></div></div></a></div>
                        <div class="col-12 col-md-6"><a class="card card-link card-sm text-reset" href="https://t.me/phpnuxbill" target="_blank" rel="noopener"><div class="card-body d-flex align-items-center gap-3"><span class="avatar bg-blue-lt text-blue"><i class="fa fa-paper-plane" aria-hidden="true"></i></span><div class="min-w-0"><div class="fw-medium">{Lang::T('Telegram Group')}</div><div class="text-secondary small">{Lang::T('Chat with other operators')}</div></div></div></a></div>
                        <div class="col-12 col-md-6"><a class="card card-link card-sm text-reset" href="https://github.com/hotspotbilling/phpnuxbill/discussions" target="_blank" rel="noopener"><div class="card-body d-flex align-items-center gap-3"><span class="avatar bg-blue-lt text-blue"><i class="fa fa-code-fork" aria-hidden="true"></i></span><div class="min-w-0"><div class="fw-medium">{Lang::T('Github Discussions')}</div><div class="text-secondary small">{Lang::T('Ideas, questions and show and tell')}</div></div></div></a></div>
                        <div class="col-12 col-md-6"><a class="card card-link card-sm text-reset" href="https://github.com/hotspotbilling/phpnuxbill/issues" target="_blank" rel="noopener"><div class="card-body d-flex align-items-center gap-3"><span class="avatar bg-blue-lt text-blue"><i class="fa fa-bug" aria-hidden="true"></i></span><div class="min-w-0"><div class="fw-medium">{Lang::T('Report a problem')}</div><div class="text-secondary small">{Lang::T('Open an issue on GitHub')}</div></div></div></a></div>
                        <div class="col-12 col-md-6"><a class="card card-link card-sm text-reset" href="https://phpnuxbill.org" target="_blank" rel="noopener"><div class="card-body d-flex align-items-center gap-3"><span class="avatar bg-blue-lt text-blue"><i class="fa fa-globe" aria-hidden="true"></i></span><div class="min-w-0"><div class="fw-medium">{Lang::T('Website')}</div><div class="text-secondary small">phpnuxbill.org</div></div></div></a></div>
                    </div>
                </div>
            </section>

            <section class="card">
                <div class="card-header d-block">
                    <h2 class="card-title">{Lang::T('Support the project')}</h2>
                    <p class="text-secondary mt-1 mb-0">{Lang::T('Your donation will help support and continue the development of PHPNuxBill.')}</p>
                </div>
                <div class="card-body">
                    <div class="row g-3 mb-3">
                        <div class="col-md-6"><div class="card card-sm h-100"><div class="card-body">
                            <b>{Lang::T('Chat with Me — Paid Support $50')}</b>
                            <p>{Lang::T('Confirm your donation to continue this paid support. Or, ask about alternative donations available to suit your needs.')}</p>
                            <a href="https://t.me/ibnux" target="_blank" rel="noopener" class="btn"><i class="fa fa-paper-plane" aria-hidden="true"></i> {Lang::T('Telegram')}</a>
                        </div></div></div>
                        <div class="col-md-6"><div class="card card-sm h-100"><div class="card-body">
                            <b>{Lang::T('WhatsApp Gateway and Free Telegram Bot')}</b>
                            <p>{Lang::T('Connect your PHPNuxBill to WhatsApp efficiently using WhatsApp Gateway. Also, create Telegram bots easily and practically.')}</p>
                            <a href="https://wa.nux.my.id/login" target="_blank" rel="noopener" class="btn"><i class="fa fa-comment" aria-hidden="true"></i> wa.nux.my.id</a>
                        </div></div></div>
                    </div>

                    <details class="nux-community-details border rounded-2 mb-2">
                        <summary class="fw-medium px-3 py-2">{Lang::T('Donations')} (Indonesia)</summary>
                        <dl class="row px-3 mb-2">
                            <dt class="col-5">BCA</dt><dd class="col-7">5410-454-825</dd>
                            <dt class="col-5">Mandiri</dt><dd class="col-7">163-000-1855-793</dd>
                            <dt class="col-5">{Lang::T('Account Name')}</dt><dd class="col-7">Ibnu Maksum</dd>
                        </dl>
                        <div class="d-flex flex-wrap gap-2" style="padding:0 14px 14px">
                            <a href="https://trakteer.id/ibnux" target="_blank" rel="noopener" class="btn">Trakteer</a>
                            <a href="https://karyakarsa.com/ibnux/support" target="_blank" rel="noopener" class="btn">Karyakarsa</a>
                        </div>
                    </details>
                    <details class="nux-community-details border rounded-2 mb-2">
                        <summary class="fw-medium px-3 py-2">{Lang::T('Donations other than')} Indonesia</summary>
                        <dl class="row px-3 mb-2">
                            <dt class="col-5">Bank</dt><dd class="col-7">Bank Central Asia, Jakarta</dd>
                            <dt class="col-5">{Lang::T('Account Number')}</dt><dd class="col-7">5410-454-825</dd>
                            <dt class="col-5">SWIFT/BIC</dt><dd class="col-7">CENAIDJA</dd>
                            <dt class="col-5">{Lang::T('Account Name')}</dt><dd class="col-7">Ibnu Maksum</dd>
                        </dl>
                        <div class="d-flex flex-wrap gap-2" style="padding:0 14px 14px">
                            <a href="https://paypal.me/ibnux" target="_blank" rel="noopener" class="btn">PayPal</a>
                        </div>
                    </details>
                </div>
            </section>
        </div>

        <div class="col-lg-4 d-flex flex-column gap-3">
            <section class="card">
                <div class="card-header d-block"><h2 class="card-title">PHPNuxBill</h2></div>
                <div class="card-body">
                    <p>{Lang::T('is a Hotspot and PPPoE billing platform for Mikrotik developed using PHP. The application uses Mikrotik API to communicate with the router, ensuring efficient and easy integration. If you feel you get more benefits from this application, we would greatly appreciate your contribution through donation.')}</p>
                    <a href="https://github.com/hotspotbilling/phpnuxbill" target="_blank" rel="noopener" class="btn"><i class="fa fa-code-fork" aria-hidden="true"></i> {Lang::T('Watch project')}</a>
                </div>
            </section>

            <section class="card">
                <div class="card-header d-block"><h2 class="card-title">{Lang::T('Contributors')}</h2></div>
                <div class="card-body">
                    <a href="https://github.com/hotspotbilling/phpnuxbill/graphs/contributors" target="_blank" rel="noopener">
                        <img src="https://contrib.rocks/image?repo=hotspotbilling/phpnuxbill&amp;columns=8" alt="{Lang::T('Contributors')}" loading="lazy">
                    </a>
                </div>
            </section>

            <section class="card">
                <div class="card-header d-block"><h2 class="card-title">{Lang::T('Credits')}</h2></div>
                <div class="card-body">
                    <div class="d-flex flex-wrap gap-2">
                        <a class="badge bg-blue-lt text-blue" href="https://getbootstrap.com/docs/3.4/" target="_blank" rel="noopener">Bootstrap V3</a>
                        <a class="badge bg-blue-lt text-blue" href="https://adminlte.io/themes/v3/" target="_blank" rel="noopener">Admin LTE V3</a>
                        <a class="badge bg-blue-lt text-blue" href="https://www.smarty.net/" target="_blank" rel="noopener">Smarty Template</a>
                        <a class="badge bg-blue-lt text-blue" href="https://idiorm.readthedocs.io/" target="_blank" rel="noopener">PHP IdiORM</a>
                        <a class="badge bg-blue-lt text-blue" href="https://mpdf.github.io/" target="_blank" rel="noopener">PHP mPDF</a>
                        <a class="badge bg-blue-lt text-blue" href="https://phpqrcode.sourceforge.net/" target="_blank" rel="noopener">PHP QRCode</a>
                        <a class="badge bg-blue-lt text-blue" href="https://github.com/pear2/Net_RouterOS" target="_blank" rel="noopener">PHP Net_RouterOS</a>
                        <a class="badge bg-blue-lt text-blue" href="https://summernote.org/" target="_blank" rel="noopener">Summernote</a>
                        <a class="badge bg-blue-lt text-blue" href="https://github.com/PHPMailer/PHPMailer/" target="_blank" rel="noopener">PHP Mailer</a>
                    </div>
                </div>
            </section>

            <div class="card overflow-hidden" style="text-align:center">
                <a href="https://s.id/standwithpalestine" target="_blank" rel="noopener"><img src="https://raw.githubusercontent.com/Safouene1/support-palestine-banner/master/banner-support.svg" class="img-fluid w-100" alt="Support Palestine"></a>
            </div>
        </div>
    </div>
</div>

<script>
    // the version check's messages, in the language in use ([current] and [latest] are filled in by the script)
    window.cpTexts = {
        noCheck: '{Lang::T('Could not check for updates')|escape:'javascript'}',
        noLatest: '{Lang::T('The latest version could not be read from GitHub. Try again later.')|escape:'javascript'}',
        update: '{Lang::T('An update is available')|escape:'javascript'}',
        updateFrom: '{Lang::T('[current] to [latest]')|escape:'javascript'}',
        upToDate: '{Lang::T('PHPNuxBill is up to date')|escape:'javascript'}',
        running: '{Lang::T('You are running [current].')|escape:'javascript'}',
        ahead: '{Lang::T('You are ahead of the public release')|escape:'javascript'}',
        newer: '{Lang::T('This build ([current]) is newer than [latest].')|escape:'javascript'}',
        noCurrent: '{Lang::T('Could not read the installed version')|escape:'javascript'}'
    };
</script>
{literal}
<script>
window.addEventListener('DOMContentLoaded', function () {
    var T = window.cpTexts;
    function fill(s) { return s.replace('[current]', current).replace('[latest]', latest); }
    var status = document.getElementById('cpStatus');
    var cur = document.getElementById('currentVersion');
    var lat = document.getElementById('latestVersion');
    var current = null, latest = null;

    function setVer(box, v) { box.querySelector('strong').textContent = v || '?'; }
    function cmp(a, b) {
        var x = String(a).split('.'), y = String(b).split('.');
        for (var i = 0; i < Math.max(x.length, y.length); i++) {
            var d = (parseInt(x[i], 10) || 0) - (parseInt(y[i], 10) || 0);
            if (d) { return d < 0 ? -1 : 1; }
        }
        return 0;
    }
    function show(kind, icon, title, text) {
        status.className = 'alert d-flex align-items-center gap-3 ' + (kind === 'ok' ? 'alert-success' : kind === 'new' ? 'alert-info' : 'alert-warning');
        status.innerHTML = '<i class="fa ' + icon + '" aria-hidden="true"></i><div><b class="d-block"></b><span class="d-block small"></span></div>';
        status.querySelector('b').textContent = title;
        status.querySelector('span').textContent = text;
    }
    function decide() {
        if (current === null || latest === null) { return; }
        if (current === false) { return; }
        if (latest === false) {
            show('', 'fa-question-circle', T.noCheck, T.noLatest);
            return;
        }
        var c = cmp(current, latest);
        if (c < 0) {
            show('new', 'fa-arrow-circle-up', T.update, fill(T.updateFrom));
        } else if (c === 0) {
            show('ok', 'fa-check-circle', T.upToDate, fill(T.running));
        } else {
            show('ok', 'fa-check-circle', T.ahead, fill(T.newer));
        }
    }

    // an answer without a version (an error page, an empty object) is a failure, not a version
    function versionOf(d) {
        if (!d || typeof d.version !== 'string' || d.version.trim() === '') { throw new Error('no version in the answer'); }
        return d.version.trim();
    }
    fetch('./version.json?' + Date.now()).then(function (r) { return r.json(); }).then(function (d) {
        current = versionOf(d); setVer(cur, current); decide();
    }).catch(function () { current = false; setVer(cur, '?'); status.querySelector('b').textContent = T.noCurrent; });

    // the newest published release (GitHub leaves out drafts and pre-releases); the master branch holds the older Legacy version
    fetch('https://api.github.com/repos/hotspotbilling/phpnuxbill/releases/latest').then(function (r) { return r.json(); }).then(function (d) {
        var tag = d && typeof d.tag_name === 'string' ? d.tag_name.trim() : '';
        latest = versionOf({ version: tag.replace(/^v/i, '') }); setVer(lat, latest); decide();
        document.getElementById('cpDownload').href = 'https://github.com/hotspotbilling/phpnuxbill/archive/refs/tags/' + encodeURIComponent(tag) + '.zip';
    }).catch(function () { latest = false; setVer(lat, '?'); decide(); });
});
</script>
{/literal}
{include file="sections/footer.tpl"}
