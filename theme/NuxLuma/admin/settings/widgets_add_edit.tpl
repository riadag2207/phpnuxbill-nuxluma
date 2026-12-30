{include file="sections/header.tpl"}

<form method="post" action="{Text::url('widgets/', $do)}">
    <div class="row">
        <div class="col-md-12">
            <div class="panel card panel-info">
                <div class="panel-heading card-header">{if $do == 'add'}{Lang::T("Add")}{else}{Lang::T("Edit")}{/if} {Lang::T("Widget")}</div>
                <div class="panel-body card-body">
                    <input type="hidden" class="form-control" required id="id" name="id" value="{$widget['id']}">
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T("Widget")}</label>
                        <div class="col-md-5">
                            <select name="widget" id="widget" class="form-control form-select" onchange="changeTitle(this)">
                                {foreach $widgets as $k => $v}
                                    <option value="{$k}" {if $widget['widget'] eq $k}selected="selected" {/if}>
                                        {$v}
                                    </option>
                                {/foreach}
                            </select>
                        </div>
                        <p class="help-block form-hint col-md-4">&nbsp;</p>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T("Title")}</label>
                        <div class="col-md-5">
                            <input type="text" class="form-control" required id="title" name="title"
                                value="{$widget['title']}">
                        </div>
                        <span class="help-block form-hint col-md-4">&nbsp;</span>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T("Sequence")}</label>
                        <div class="col-md-5">
                            <input type="number" class="form-control" id="orders" name="orders"
                                value="{if $widget['orders']>0}{$widget['orders']}{else}99{/if}">
                        </div>
                        <span class="help-block form-hint col-md-4">&nbsp;</span>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T("Position")}</label>
                        <div class="col-md-5">
                            <select name="position" id="position" class="form-control form-select">
                                {for $pos=1 to $max}
                                    <option value="{$pos}" {if $widget['position'] eq $pos}selected="selected" {/if}>
                                        Area {$pos}
                                    </option>
                                {/for}
                            </select>
                        </div>
                        <p class="help-block form-hint col-md-4">&nbsp;</p>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T("User")}</label>
                        <div class="col-md-5">
                            <select name="tipeUser" aria-readonly="" id="tipeUser" class="form-control form-select">
                                <option value="{$widget['user']}" {if $widget['user'] eq $u}selected="selected" {/if}>
                                    {Lang::T("Dashboard")} {$widget['user']}
                                </option>
                            </select>
                        </div>
                        <p class="help-block form-hint col-md-4">&nbsp;</p>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T("Status")}</label>
                        <div class="col-md-5">
                            <select name="enabled" id="enabled" class="form-control form-select">
                                <option value="1"
                                    {if isset($widget['enabled']) && $widget['enabled'] neq 1}selected="selected" {/if}>
                                    {Lang::T("Active")}
                                </option>
                                <option value="0"
                                    {if isset($widget['enabled']) && $widget['enabled'] eq 0}selected="selected" {/if}>
                                    {Lang::T("Not Active")}
                                </option>
                            </select>
                        </div>
                        <p class="help-block form-hint col-md-4">&nbsp;</p>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T("Content")}</label>
                        <div class="col-md-9">
                            <textarea name="content" rows="15" id="summernote"
                                class="form-control">{$widget['content']}</textarea>
                            <p class="help-block form-hint">
                                {Lang::T("Not all widgets require content. HTML widgets require content, either text or PHP code. Please be careful when writing this content.")}
                            </p>
                        </div>
                    </div>
                </div>
                <div class="panel-footer card-footer">
                    <div class="btn-group btn-group-justified w-100" role="group">
                        <a href="{Text::url('widgets/', '&user=', $tipeUser)}" class="btn btn-default btn-outline-secondary btn-block w-100">{Lang::T("Back")}</a>
                        <div class="btn-group" role="group">
                            <button type="submit" class="btn btn-info btn-block w-100">{Lang::T("Save")}</button>
                        </div>
                    </div>
                </div>
            </div>
            {if $do == 'edit'}
                <a href="{Text::url('widgets/delete/', $widget['id'], '&user=', $tipeUser)}" class="btn btn-outline-danger btn-xs btn-sm"
                    onclick="return ask(this, '{Lang::T("Remove this widget?")}')">{Lang::T("Delete")}</a>
            {/if}
        </div>
    </div>
</form>

<script>
    function changeTitle(sel) {
        var name = sel.options[sel.selectedIndex].text;
        document.getElementById('title').value = name;
    }
    document.addEventListener("DOMContentLoaded", function() {
        $('#summernote').summernote();
    });
</script>

{include file="sections/footer.tpl"}
