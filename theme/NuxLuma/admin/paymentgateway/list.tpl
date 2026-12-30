{include file="sections/header.tpl"}
<link rel="stylesheet" href="{$_theme|escape}/assets/payment-gateway.css?v=2.0.6">

<div class="nux-gateway-settings">
    <form id="nux-gateway-form" method="post">
        <input type="hidden" name="csrf_token" value="{$csrf_token|escape:'html'}">
        <div class="card">
            <div class="card-header">
                <div class="card-title-wrap">
                    <h3 class="card-title mb-1">{Lang::T('Payment Gateway')}</h3>
                    <div class="text-secondary small">{Lang::T('Manage payment gateways')}</div>
                </div>
                <div class="card-actions"><a class="btn btn-outline-primary btn-sm" href="{Text::url('marketplace/gateways')|escape:'html'}"><i class="ti ti-box" aria-hidden="true"></i> {Lang::T('Marketplace')}</a></div>
            </div>
            <div class="list-group list-group-flush">
                {foreach $pgs as $pg}
                    <div class="list-group-item nux-gateway-row">
                        <div class="nux-gateway-identity">
                            <span class="avatar bg-blue-lt text-blue" aria-hidden="true"><i class="ti ti-credit-card"></i></span>
                            <div class="nux-gateway-name">
                                <a href="{Text::url('paymentgateway/')|escape:'html'}{$pg|escape:'url'}" class="fw-semibold text-reset">{ucwords($pg)|escape:'html'}</a>
                                
                            </div>
                        </div>
                        <label class="form-check form-switch nux-gateway-toggle">
                            <input class="form-check-input" type="checkbox" name="pgs[]" value="{$pg|escape:'html'}" {if in_array($pg,$actives)}checked{/if} aria-label="{Lang::T('Enable')|escape:'html'} {$pg|escape:'html'}">
                            <span class="nux-gateway-active badge bg-green-lt text-green">{Lang::T('Active')}</span>
                            <span class="nux-gateway-inactive badge bg-secondary-lt text-secondary">{Lang::T('Inactive')}</span>
                        </label>
                        <div class="nux-gateway-actions">
                            <a class="btn btn-outline-primary btn-sm" href="{Text::url('paymentgateway/')|escape:'html'}{$pg|escape:'url'}"><i class="ti ti-settings" aria-hidden="true"></i> {Lang::T('Configure')}</a>
                            <a class="btn btn-outline-secondary btn-sm" href="{Text::url('paymentgateway/audit/')|escape:'html'}{$pg|escape:'url'}"><i class="ti ti-list-details" aria-hidden="true"></i> {Lang::T('Audit')}</a>
                            <button class="btn btn-outline-danger btn-icon btn-sm nux-gateway-delete" type="button" data-delete-url="{Text::url('paymentgateway/delete/')|escape:'html'}{$pg|escape:'url'}" data-delete-message="{Lang::T('Delete')|escape:'html'} {$pg|escape:'html'}?" title="{Lang::T('Delete')|escape:'html'} {$pg|escape:'html'}" aria-label="{Lang::T('Delete')|escape:'html'} {$pg|escape:'html'}"><i class="ti ti-trash" aria-hidden="true"></i></button>
                        </div>
                    </div>
                {foreachelse}
                    <div class="empty">
                        <div class="empty-icon"><i class="ti ti-credit-card" aria-hidden="true"></i></div>
                        <p class="empty-title">{Lang::T('No payment gateway installed')}</p>
                        <div class="empty-action"><a class="btn btn-primary" href="{Text::url('marketplace/gateways')|escape:'html'}">{Lang::T('Marketplace')}</a></div>
                    </div>
                {/foreach}
            </div>
            <div class="card-footer nux-gateway-footer">
                <div class="text-secondary small">{Lang::T('Enable or disable gateways, then save your changes.')}</div>
                <button type="submit" class="btn btn-primary" name="save" value="actives">{Lang::T('Save Changes')}</button>
            </div>
        </div>
    </form>
</div>
{* Removal is intentionally a separate POST form, as required by the core controller. *}
<form id="pg-delete" method="post" action="" hidden>
    <input type="hidden" name="csrf_token" value="{$csrf_token|escape:'html'}">
</form>
{literal}
<script>
(function(){
    'use strict';
    const form=document.getElementById('pg-delete');
    const root=document.getElementById('nux-gateway-form');
    root.addEventListener('click',function(event){
        const button=event.target.closest('.nux-gateway-delete');
        if(!button)return;
        event.preventDefault();
        const submit=function(){form.action=button.dataset.deleteUrl;form.submit();};
        if(window.Swal && Swal.fire){
            Swal.fire({title:button.dataset.deleteMessage,icon:'warning',showCancelButton:true,confirmButtonText:button.getAttribute('aria-label')}).then(function(result){if(result.isConfirmed)submit();});
        }else if(window.confirm(button.dataset.deleteMessage)){submit();}
    });
})();
</script>
{/literal}
{include file="sections/footer.tpl"}