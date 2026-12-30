{include file="sections/header.tpl"}
<!-- routers-add -->

<div class="row">
    <div class="col-sm-12 col-md-12">
        <div class="panel card panel-primary panel-hovered panel-stacked mb30 mb-4">
            <div class="panel-heading card-header">{Lang::T('Add Router')}</div>
            <div class="panel-body card-body">

                <form class="form-horizontal" method="post" role="form" action="{Text::url('')}routers/add-post">
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Status')}</label>
                        <div class="col-md-10">
                            <label class="radio-inline form-check-inline warning">
                                <input type="radio" checked name="enabled" value="1"> {Lang::T('Enable')}
                            </label>
                            <label class="radio-inline form-check-inline">
                                <input type="radio" name="enabled" value="0"> {Lang::T('Disable')}
                            </label>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Router Name / Location')}</label>
                        <div class="col-md-6">
                            <input type="text" class="form-control" id="name" name="name" maxlength="32">
                            <p class="help-block form-hint">{Lang::T('Name of Area that router operated')}</p>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('IP Address')}</label>
                        <div class="col-md-6">
                            <input type="text" placeholder="192.168.88.1:8728" class="form-control" id="ip_address"
                                name="ip_address">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Username')}</label>
                        <div class="col-md-6">
                            <input type="text" class="form-control" id="username" name="username">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Router Secret')}</label>
                        <div class="col-md-6">
                            <input type="text" class="form-control" id="password" name="password"
                            onmouseleave="this.type = 'password'" onmouseenter="this.type = 'text'">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-2 control-label form-label">{Lang::T('Description')}</label>
                        <div class="col-md-6">
                            <textarea class="form-control" id="description" name="description"></textarea>
                            <p class="help-block form-hint">{Lang::T('Explain Coverage of router')}</p>
                        </div>
                    </div>
                    <div class="form-group mb-3 row">
                        <label class="col-md-2 control-label form-label"></label>
                        <div class="col-md-6">
                            <label><input type="checkbox" checked name="testIt" value="yes"> {Lang::T('Test Connection')}</label>
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <div class="col-lg-offset-2 offset-lg-2 col-lg-10">
                            <button class="btn btn-primary" onclick="return ask(this, '{Lang::T("Continue the process of adding Routers?")}')"
                                type="submit">{Lang::T('Save')}</button>
                            Or <a href="{Text::url('')}routers/list">{Lang::T('Cancel')}</a>
                        </div>
                    </div>
                </form>

            </div>
        </div>
    </div>
</div>

{include file="sections/footer.tpl"}
