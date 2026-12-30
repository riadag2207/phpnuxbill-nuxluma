{* Params: up_title, up_hint, up_action, up_file_name, up_file_label, up_accept, up_gh (bool), up_enabled (bool, default true) *}
<section class="mp-install" id="upload-panel" style="display:none;">
    <h3><i class="fa fa-cloud-upload"></i> {$up_title}</h3>
    <p>{$up_hint}</p>
    {if isset($up_enabled) && !$up_enabled}
    <p class="mp-note">{Lang::T('PHP ZIP extension is not available.')}</p>
    {else}
    <form method="post" enctype="multipart/form-data" action="{$up_action}"{if $up_gh} class="mp-install__grid"{/if}>
        <input type="hidden" name="csrf_token" value="{$csrf_token}">
        <div class="mp-field">
            <label for="mp-upload-file">{$up_file_label}</label>
            <input type="file" id="mp-upload-file" name="{$up_file_name}" class="mp-file" accept="{$up_accept}">
        </div>
        {if $up_gh}
        <div class="mp-field">
            <label for="mp-gh-url">{Lang::T('Or GitHub Repository URL')}</label>
            <input type="url" id="mp-gh-url" name="gh_url" placeholder="https://github.com/username/repository">
        </div>
        <div class="mp-field">
            <label for="mp-zip-url">{Lang::T('Or package address (.zip on any https server)')}</label>
            <input type="url" id="mp-zip-url" name="zip_url" placeholder="https://cdn.example.com/my-plugin-1.0.0.zip">
        </div>
        <div class="mp-field">
            <label for="mp-zip-sha256">{Lang::T('SHA-256 of the file (optional, recommended)')}</label>
            <input type="text" id="mp-zip-sha256" name="zip_sha256" placeholder="{Lang::T('64 hexadecimal characters')}" maxlength="64" autocomplete="off" spellcheck="false">
        </div>
        {/if}
        <button type="submit" class="mp-submit" {if isset($up_disabled) && $up_disabled}disabled{/if}
            onclick="return ask(this, '{Lang::T('Warning, installing unknown source can damage your server, continue?')|escape:'javascript'}')">
            <i class="fa fa-download"></i> {Lang::T('Install')}
        </button>
    </form>
    {/if}
</section>
