{include file="sections/header.tpl"}

<form id="formpages" method="post" role="form" action="{Text::url('')}pages/{$PageFile}-post">
    <div class="row">
        <div class="{if $action=='Voucher'}col-md-8{else}col-md-12{/if}">
            <div class="panel card mb20 mb-3 panel-primary panel-hovered">
                <div class="panel-heading card-header">
                    {if $action!='Voucher'}
                        <div class="btn-group pull-right float-end">
                            <a class="btn btn-danger btn-xs btn-sm" title="Reset File"
                                href="{Text::url('')}pages/{$PageFile}-reset"
                                onclick="return ask(this, 'Reset File?')"><span class="glyphicon glyphicon-refresh ti ti-refresh"
                                    aria-hidden="true"></span></a>
                        </div>
                    {/if}
                    {$pageHeader}
                </div>
                <textarea name="html" id="summernote">{$htmls}</textarea>
                {if $writeable}
                    <div class="panel-footer card-footer">
                        {if $action=='Voucher'}
                            <label>
                                <input type="checkbox" name="template_save" value="yes"> {Lang::T('Save as template')}
                            </label>
                            <div class="input-group">
                                <span class="input-group-addon input-group-text" id="basic-addon3">{Lang::T('Template Name')}</span>
                                <input type="text" class="form-control" id="template_name" name="template_name">
                            </div>
                            <br>
                        {/if}
                        <button type="submit" class="btn btn-primary btn-block w-100">{Lang::T('Save')}</button>
                        <br>
                        <p class="help-block form-hint">{Lang::T('Sometimes you need to refresh 3 times until content change')}</p>
                        <input type="text" class="form-control" onclick="this.select()" readonly
                            value="{$app_url}/{$PAGES_PATH}/{$PageFile}.html">
                    </div>
                {else}
                    <div class="panel-footer card-footer">
                        {Lang::T("Failed to save page, make sure i can write to folder pages, <i>chmod 664 pages/*.html<i>")}
                    </div>
                {/if}
                {if $PageFile=='Voucher'}
                    <div class="panel-footer card-footer">
                        <p class="help-block form-hint">
                            <b>[[company_name]]</b> {Lang::T('Your Company Name at Settings')}.<br>
                            <b>[[price]]</b> {Lang::T('Package Price')}.<br>
                            <b>[[voucher_code]]</b> {Lang::T('Voucher Code')}.<br>
                            <b>[[plan]]</b> {Lang::T('Voucher Package')}.<br>
                            <b>[[counter]]</b> {Lang::T('Counter')}.<br>
                        </p>
                    </div>
                {/if}
            </div>
        </div>
        {if $action=='Voucher'}
            <div class="col-md-4">
                {foreach $vouchers as $v}
                    {if is_file("$PAGES_PATH/vouchers/$v")}
                        <div class="panel card mb20 mb-3 panel-primary panel-hovered" style="cursor: pointer;" onclick="selectTemplate(this)">
                            <div class="panel-heading card-header">{str_replace(".html", '', $v)}</div>
                            <div class="panel-body card-body">{include file="$PAGES_PATH/vouchers/$v"}</div>
                        </div>
                    {/if}
                {/foreach}
            </div>
        {/if}
    </div>
</form>
{literal}
    <script type="text/javascript">
        document.addEventListener("DOMContentLoaded", function() {
            $('#summernote').summernote();
        });

        function selectTemplate(f) {
            let children = f.children;
            $('#template_name').val(children[0].innerHTML)
            $('#summernote').summernote('code', children[1].innerHTML);
            window.scrollTo(0, 0);
        }
    </script>
{/literal}

{include file="sections/footer.tpl"}