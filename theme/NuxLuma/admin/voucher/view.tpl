{include file="sections/header.tpl"}

<div class="row">
    <div class="col-md-6 col-sm-12 col-md-offset-3 offset-md-3">
        <div class="panel card panel-hovered panel-primary panel-stacked mb30 mb-4">
            <div class="panel-body card-body">
                <form class="form-horizontal" method="post" action="{Text::url('')}plan/print" target="_blank">
                    <pre id="content"></pre>
                    <textarea class="hidden d-none" id="formcontent" name="content">{$print}</textarea>
                    <input type="hidden" name="id" value="{$in['id']}">
                    <a href="{Text::url('')}plan/voucher" class="btn btn-default btn-outline-secondary btn-sm"><i
                            class="ion-reply-all ti ti-arrow-back-up-double"></i>{Lang::T('Finish')}</a>
                    <a href="https://api.whatsapp.com/send/?text={$whatsapp}" target="_blank"
                        class="btn btn-primary btn-sm">
                        <i class="glyphicon glyphicon-share ti ti-share"></i> WhatsApp</a>
                    <button type="submit" class="btn btn-info text-black text-body btn-sm"><i
                            class="glyphicon glyphicon-print ti ti-printer"></i>
                        Print</button>
                    <a href="nux://print?text={urlencode($print)}"
                        class="btn btn-success text-black text-body btn-sm hidden-md d-md-none d-lg-inline hidden-lg d-lg-none">
                        <i class="glyphicon glyphicon-phone ti ti-device-mobile"></i>
                        NuxPrint
                    </a>
                    <a href="https://github.com/hotspotbilling/android-printer"
                        class="btn btn-success text-black text-body btn-sm hidden-xs d-none d-sm-inline hidden-sm d-sm-none d-md-inline" target="_blank">
                        <i class="glyphicon glyphicon-phone ti ti-device-mobile"></i>
                        NuxPrint
                    </a>
                </form>
                <javascript type="text/javascript">
                </javascript>
            </div>
        </div>
    </div>
</div>
<script type="text/javascript">
    document.getElementById('content').innerHTML = document.getElementById('formcontent').innerHTML;
</script>
{include file="sections/footer.tpl"}