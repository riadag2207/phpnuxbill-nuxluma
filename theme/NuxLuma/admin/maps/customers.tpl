{include file="sections/header.tpl"}


<div class="card nux-native-map">
    <div class="card-header flex-wrap gap-2">
        <h3 class="card-title">{Lang::T('Map')}</h3>
        <form id="site-search" class="ms-auto d-flex align-items-center gap-2 nux-native-map-search" method="post" action="{Text::url('maps/customer')}">
            {* Native Tabler input with a separate submit; existing controller fields are retained. *}
            <div class="input-icon flex-fill">
                <span class="input-icon-addon"><i class="ti ti-search" aria-hidden="true"></i></span>
                <input type="search" class="form-control" name="search" value="{$search|escape}" placeholder="{Lang::T('Search')}..." aria-label="{Lang::T('Search')}">
            </div>
            <button class="btn btn-primary" type="submit">{Lang::T('Search')}</button>
        </form>
    </div>
    <div class="card-body p-0"><div id="map" class="nux-native-map-canvas" role="region" aria-label="{Lang::T('Map')}"></div></div>
{if $paginator && $paginator['count'] > 1}<div class="card-footer">{include file="pagination.tpl"}</div>{/if}
</div>

{literal}
<script>
    function setupMap(lat, lon) {
        var map = L.map('map').setView([lat, lon], 13);
        var group = L.featureGroup().addTo(map);
        var customers = {/literal}{($customers|default:[])|json_encode:15}{literal};
        L.tileLayer('https://{s}.google.com/vt/lyrs=m&hl=en&x={x}&y={y}&z={z}&s=Ga', {subdomains:['mt0','mt1','mt2','mt3'],maxZoom:20}).addTo(map);
        var labels = {/literal}{ldelim}name:'{Lang::T('Name')|escape:'javascript'}',info:'{Lang::T('Info')|escape:'javascript'}',balance:'{Lang::T('Balance')|escape:'javascript'}',address:'{Lang::T('Address')|escape:'javascript'}',more:'{Lang::T('More Info')|escape:'javascript'}',direction:'{Lang::T('Get Direction')|escape:'javascript'}'{rdelim}{literal};
        var customerUrl = '{/literal}{Text::url('customers/view/')|escape:'javascript'}{literal}';
        function row(host, key, value) {
            var line=document.createElement('div'),title=document.createElement('strong');
            title.textContent=key+': ';line.append(title,document.createTextNode(String(value==null?'':value)));host.append(line);
        }
        customers.forEach(function(customer) {
            var coordinates;
            try { coordinates=JSON.parse(customer.coordinates); } catch(e) { return; }
            if (!Array.isArray(coordinates)||coordinates.length!==2||coordinates.some(function(v){return typeof v!=='number'||!Number.isFinite(v)})||Math.abs(coordinates[0])>90||Math.abs(coordinates[1])>180) return;
            var popup=document.createElement('div');popup.className='nux-map-popup';
            row(popup,labels.name,customer.name);row(popup,labels.info,customer.info);row(popup,labels.balance,customer.balance);row(popup,labels.address,customer.address);
            var actions=document.createElement('div');actions.className='d-flex flex-wrap gap-2 mt-2';
            var profile=document.createElement('a');profile.className='btn btn-sm btn-primary';profile.href=customerUrl+encodeURIComponent(customer.id);profile.textContent=labels.more;
            var directions=document.createElement('a');directions.className='btn btn-sm btn-outline-secondary';directions.href='https://www.google.com/maps/dir//'+encodeURIComponent(coordinates.join(','));directions.target='_blank';directions.rel='noopener';directions.textContent=labels.direction;
            actions.append(profile,directions);popup.append(actions);
            var name=document.createElement('span');name.textContent=String(customer.name||'');
            L.marker(coordinates,{keyboard:true,title:String(customer.name||''),alt:String(customer.name||''),icon:L.divIcon({className:'nux-map-marker',html:'<i class="ti ti-map-pin" aria-hidden="true"></i>',iconSize:[28,28],iconAnchor:[14,28],popupAnchor:[0,-28],tooltipAnchor:[0,-20]})}).addTo(group).bindTooltip(name,{direction:'top'}).bindPopup(popup);
        });
        if(group.getLayers().length)map.fitBounds(group.getBounds(),{maxZoom:16,padding:[25,25]});
    }
    window.addEventListener('load',function(){
        if(location.protocol==='https:' && navigator.geolocation){navigator.geolocation.getCurrentPosition(function(position){setupMap(position.coords.latitude,position.coords.longitude)},function(){setupMap(0,0)},{timeout:5000});}
        else setupMap(0,0);
    });
</script>
{/literal}
{include file="sections/footer.tpl"}