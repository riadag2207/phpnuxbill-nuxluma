{include file="sections/header.tpl"}
<!-- routers-add -->

<div class="row">
    <div class="col-sm-12 col-md-12">
        <div class="panel card panel-primary panel-hovered panel-stacked mb30 mb-4">
            <div class="panel-heading card-header">Radius - {Lang::T('Edit NAS')}</div>
            <div class="panel-body card-body">

                <form class="form-horizontal" method="post" role="form"
                    action="{Text::url('')}radius/nas-edit-post/{$d['id']}">
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Router Name')}</label>
                        <div class="col-md-6">
                            <input type="text" required class="form-control" id="shortname" name="shortname"
                                value="{$d['shortname']}" maxlength="32">
                            <p class="help-block form-hint">{Lang::T('Name of Area that router operated')}</p>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('IP Address')}</label>
                        <div class="col-md-6">
                            <input type="text" placeholder="192.168.88.1" value="{$d['nasname']}" required
                                class="form-control" id="nasname" name="nasname" maxlength="128">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">Secret</label>
                        <div class="col-md-6">
                            <input type="password" class="form-control" id="secret" name="secret" required
                                value="{$d['secret']}" onmouseleave="this.type = 'password'"
                                onmouseenter="this.type = 'text'" maxlength="60">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">Ports</label>
                        <div class="col-md-2">
                            <input type="text" class="form-control" id="ports" name="ports" placeholder="null"
                                value="{$d['ports']}">
                        </div>
                        <label class="col-md-2 control-label form-label">{Lang::T('Type')}</label>
                        <div class="col-md-2">
                            <input type="text" class="form-control" id="type" name="type" value="other"
                                value="{$d['type']}" required placeholder="other">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">Server</label>
                        <div class="col-md-2">
                            <input type="text" class="form-control" id="server" name="server" value="{$d['server']}"
                                placeholder="null">
                        </div>
                        <label class="col-md-2 control-label form-label">Community</label>
                        <div class="col-md-2">
                            <input type="text" class="form-control" id="community" name="community"
                                value="{$d['community']}" placeholder="null">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Description')}</label>
                        <div class="col-md-6">
                            <textarea class="form-control" id="description"
                                name="description"> {htmlentities($d['description'])}</textarea>
                            <p class="help-block form-hint">{Lang::T('Explain Coverage of router')}</p>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label"><a
                                href="{Text::url('')}routers/add">{Lang::T('Routers')}</a></label>
                        <div class="col-md-6">
                            <select id="routers" name="routers" class="form-control select2">
                                <option value="">No Router</option>
                                {foreach $routers as $rs}
                                    <option {if $rs['name'] == $d['routers']}selected{/if} value="{$rs['name']}">
                                        {$rs['name']}</option>
                                {/foreach}
                            </select>
                        </div>
                        <p class="help-block form-hint col-md-4">{Lang::T('Assign NAS to Router')}</p>
                    </div>
                    <div class="form-group mb-3">
                        <div class="col-lg-offset-2 offset-lg-2 col-lg-10">
                            <button class="btn btn-primary"
                                onclick="return ask(this, '{Lang::T("Continue the process of changing the Radius of the NAS?")}')"
                                type="submit">{Lang::T('Save Changes')}</button>
                            Or <a href="{Text::url('')}radius/nas-list">{Lang::T('Cancel')}</a>
                        </div>
                    </div>
                </form>

            </div>
        </div>
    </div>
</div>

{include file="sections/footer.tpl"}