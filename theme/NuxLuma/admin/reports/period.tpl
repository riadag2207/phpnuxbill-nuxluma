{include file="sections/header.tpl"}
<!-- reports-period -->

<div class="row">
    <div class="col-sm-12 col-md-6">
        <div class="panel card panel-primary panel-hovered panel-stacked mb30 mb-4">
            <div class="panel-heading card-header">{Lang::T('Period Reports')}</div>
            <div class="panel-body card-body">
                <form class="form-horizontal" method="post" role="form" action="{Text::url('')}reports/period-view">
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T('From Date')}</label>
                        <div class="col-md-9">
                            <input type="date" class="form-control" value="{$tdate}" name="fdate" id="fdate">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T('To Date')}</label>
                        <div class="col-md-9">
                            <input type="date" class="form-control" value="{$mdate}" name="tdate" id="tdate">
                        </div>
                    </div>
                    <div class="form-group mb-3">
                        <label class="col-md-3 control-label form-label">{Lang::T('Type')}</label>
                        <div class="col-md-9">
                            <select class="form-control form-select" id="stype" name="stype">
                                <option value="" selected="">{Lang::T('All Transactions')}</option>
                                <option value="Hotspot">Hotspot</option>
                                <option value="PPPOE">PPPOE</option>
                                <option value="Balance">Balance</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-group mb-3">
                        <div class="col-sm-offset-3 offset-sm-3 col-sm-9">
                            <button type="submit" id="submit"
                                class="btn btn-primary">{Lang::T('Period Reports')}</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

{include file="sections/footer.tpl"}