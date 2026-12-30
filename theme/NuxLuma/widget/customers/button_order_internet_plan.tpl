<div class="box-footer card-footer">
    {if $_c['payment_gateway'] != 'none' or $_c['payment_gateway'] == '' }
        <a href="{Text::url('order/package')}" class="btn btn-primary btn-block w-100">
            <i class="ion ion-ios-cart ti ti-shopping-cart"></i>
            {Lang::T('Order Package')}
        </a>
    {/if}
</div>