{include file="sections/header.tpl"}
<!-- reports-daily -->
<div class="row g-3 nux-reports">
    <div class="col-12">
        <form method="get" class="form">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">{Lang::T('Filter')}</h3>
                    <div class="card-actions nux-report-header-actions">
                        <label class="form-check form-switch mb-0"><input class="form-check-input" type="checkbox" id="show_chart" onclick="return setShowChart()"><span class="form-check-label">{Lang::T('Show chart')}</span></label>
                        <button type="button" class="btn btn-icon btn-outline-secondary btn-sm" data-bs-toggle="collapse" data-bs-target="#filter_box" aria-expanded="true" aria-controls="filter_box" aria-label="{Lang::T('Filter')}"><i class="ti ti-chevron-down"></i></button>
                    </div>
                </div>
                <div id="filter_box" class="collapse show">
                    <div class="card-body">
                        <input type="hidden" name="_route" value="reports">
                        <div class="nux-report-filters">
                            <div class="nux-report-field"><label class="form-label" for="report_sd">{Lang::T('Start Date')}</label><input id="report_sd" type="date" class="form-control" name="sd" value="{$sd}"></div>
                            <div class="nux-report-field"><label class="form-label" for="report_ts">{Lang::T('Start time')}</label><input id="report_ts" type="time" class="form-control" name="ts" value="{$ts}"></div>
                            <div class="nux-report-field"><label class="form-label" for="report_ed">{Lang::T('End Date')}</label><input id="report_ed" type="date" class="form-control" name="ed" value="{$ed}"></div>
                            <div class="nux-report-field"><label class="form-label" for="report_te">{Lang::T('End Time')}</label><input id="report_te" type="time" class="form-control" name="te" value="{$te}"></div>
                            <div class="nux-report-field"><label class="form-label" for="report_types">{Lang::T('Type')}</label><select id="report_types" class="form-control select2" name="tps[]" multiple data-nux-compact-select data-label-all="{Lang::T('All')}" data-label-selected="{Lang::T('Selected')}">{foreach $types as $type}<option value="{$type}" {if in_array($type, $tps)}selected{/if}>{$type}</option>{/foreach}</select></div>
                            <div class="nux-report-field"><label class="form-label" for="report_plans">{Lang::T('Internet Plans')}</label><select id="report_plans" class="form-control select2" name="plns[]" multiple data-nux-compact-select data-label-all="{Lang::T('All')}" data-label-selected="{Lang::T('Selected')}">{foreach $plans as $plan}<option value="{$plan}" {if in_array($plan, $plns)}selected{/if}>{$plan}</option>{/foreach}</select></div>
                            <div class="nux-report-field"><label class="form-label" for="report_methods">{Lang::T('Methods')}</label><select id="report_methods" class="form-control select2" name="mts[]" multiple data-nux-compact-select data-label-all="{Lang::T('All')}" data-label-selected="{Lang::T('Selected')}">{foreach $methods as $method}<option value="{$method}" {if in_array($method, $mts)}selected{/if}>{$method}</option>{/foreach}</select></div>
                            <div class="nux-report-field"><label class="form-label" for="report_routers">{Lang::T('Routers')}</label><select id="report_routers" class="form-control select2" name="rts[]" multiple data-nux-compact-select data-label-all="{Lang::T('All')}" data-label-selected="{Lang::T('Selected')}">{foreach $routers as $router}<option value="{$router}" {if in_array($router, $rts)}selected{/if}>{Lang::T($router)}</option>{/foreach}</select></div>
                        </div>
                        <div class="d-flex justify-content-end mt-3"><button type="submit" class="btn btn-primary"><i class="ti ti-filter" aria-hidden="true"></i> {Lang::T('Apply Filter')}</button></div>
                    </div>
                </div>
            </div>
        </form>
    </div>
    <div class="col-12">
        <div id="chart_area" class="d-none nux-report-charts mb-3">
            <div class="box card box-primary box-solid">
                <div class="box-body card-body row">
                    <div class="col-md-3 col-xs-6 col-6">
                        <canvas id="cart_type"></canvas>
                    </div>
                    <div class="col-md-3 col-xs-6 col-6">
                        <canvas id="cart_plan"></canvas>
                    </div>
                    <div class="col-md-3 col-xs-6 col-6">
                        <canvas id="cart_method"></canvas>
                    </div>
                    <div class="col-md-3 col-xs-6 col-6">
                        <canvas id="cart_router"></canvas>
                    </div>
                </div>
            </div>
            <div class="box card box-primary box-solid">
                <div class="box-header card-header">
                    <h3 class="box-title card-title">{Lang::dateFormat($sd)} - {Lang::dateFormat($ed)}
                        <sup>{Lang::T('Max 30 days')}</sup>
                    </h3>
                </div>
                <div class="box-body card-body row" style="height: 300px;">
                    <canvas id="line_cart"></canvas>
                </div>
            </div>
        </div>
        <div class="box card box-primary box-solid">
            <div class="card-header"><h3 class="card-title">{Lang::T('Transactions')}</h3><div class="card-actions"><a href="{Text::url('export/print-by-date&')}{$filter}" class="btn btn-outline-primary btn-sm"
                                        target="_blank"><i class="ti ti-printer" aria-hidden="true"></i> {Lang::T('Print')}</a>
                                    <a href="{Text::url('export/pdf-by-date&')}{$filter}" class="btn btn-outline-primary btn-sm"><i
                                            class="ti ti-file-type-pdf" aria-hidden="true"></i> PDF</a></div></div>
            <div class="table-responsive">
                <div>
                    <table class="table table-vcenter table-hover nux-report-table">
                        <thead><tr><th>{Lang::T('Customer')}</th><th>{Lang::T('Internet Plan')}</th><th class="text-end">{Lang::T('Plan Price')}</th><th>{Lang::T('Dates')}</th><th>{Lang::T('Method')} / {Lang::T('Location')}</th></tr></thead>
                        <tbody>
                            {foreach $d as $ds}<tr><td><strong>{$ds['fullname']}</strong><div class="text-secondary small">{$ds['username']}</div></td><td>{$ds['plan_name']}<div class="text-secondary small">{$ds['type']}</div></td><td class="text-end fw-medium">{Lang::moneyFormat($ds['price'])}</td><td><div class="nux-table-date"><span>{Lang::T('Created')}</span> {Lang::dateAndTimeFormat($ds['recharged_on'],$ds['recharged_time'])}</div><div class="nux-table-date text-danger"><span>{Lang::T('Expires')}</span> {Lang::dateAndTimeFormat($ds['expiration'],$ds['time'])}</div></td><td>{$ds['method']}<div class="text-secondary small">{$ds['routers']}</div></td></tr>{/foreach}
                            
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="card-footer nux-report-total"><div><span class="text-secondary small">{Lang::T('Total')}</span><strong class="h2 ms-2">{Lang::moneyFormat($dr)}</strong></div><p class="text-secondary small mb-0">{Lang::T('All Transactions at Date')}:
                    {Lang::dateAndTimeFormat($sd, $ts)} - {Lang::dateAndTimeFormat($ed, $te)}</p>
            </div>
            {include file="pagination.tpl"}
        </div>
    </div>
</div>

<div class="alert alert-warning nux-help-alert bg-gray">
    <h4>{Lang::T('Information')}</h4>
    <p>{Lang::T('Export and Print will show all data without pagination')}.</p>
</div>



{literal}
    <script>
        document.addEventListener("DOMContentLoaded", function() {
        const palette=['#206bc4','#2fb344','#f59f00','#ae3ec9','#4299e1','#d63939','#0ca678','#63748b'];
        var options = {
        responsive: true,
        aspectRatio: 1,
        plugins: {
            
            legend: {
                position: 'bottom',
                labels: {
                    boxWidth: 15
                }
            }
        }
        };

        function create_cart(field, labels, datas, options) {
        new Chart(document.getElementById(field), {
            type: 'doughnut',
            data: {
                labels: labels,
                datasets: [{
                    data: datas,
                    backgroundColor: datas.map((_,i)=>palette[i%palette.length]), borderWidth: 1
                }]
            },
            options: options
        });
        }

        function showChart() {
        // get cart one by one
        $.getJSON("{/literal}{Text::url('reports/ajax/type&', $filter)}{literal}", function( data ) {
        create_cart('cart_type', data.labels, data.datas, options);
        $.getJSON("{/literal}{Text::url('reports/ajax/plan&', $filter)}{literal}", function( data ) {
        create_cart('cart_plan', data.labels, data.datas, options);
        $.getJSON("{/literal}{Text::url('reports/ajax/method&', $filter)}{literal}", function( data ) {
        create_cart('cart_method', data.labels, data.datas, options);
        $.getJSON("{/literal}{Text::url('reports/ajax/router&', $filter)}{literal}", function( data ) {
        create_cart('cart_router', data.labels, data.datas, options);
        getLineChartData();
        });
        });
        });
        });
        }

        if (getCookie('show_report_graph') != 'hide') {
            $("#chart_area").removeClass("hidden d-none");
            document.getElementById('show_chart').checked = true;
            showChart();
        }

        });

        function setShowChart() {
            if (document.getElementById('show_chart').checked) {
                setCookie('show_report_graph', 'show', 30);
            } else {
                setCookie('show_report_graph', 'hide', 30);
            }
            location.reload();
        }

        function getLineChartData() {
            $.getJSON("{/literal}{Text::url('reports/ajax/line&', $filter)}{literal}", function( data ) {
            var linechart = new Chart(document.getElementById('line_cart'), {
                type: 'line',
                data: {
                    labels: data.labels,
                    datasets: data.datas.map((d,i)=>({...d,borderColor:d.borderColor||["#206bc4","#2fb344","#f59f00","#ae3ec9"][i%4],backgroundColor:d.backgroundColor||"rgba(32,107,196,.12)",tension:.25})),
                },
                options: {
                    maintainAspectRatio: false,
                    aspectRatio: 1,
                    plugins: {
                        
                        legend: {
                            position: 'bottom'
                        }
                    }
                }
            });
        });
        }
        // [{
        //     label: 'a',
        //     data: [8, 3, 9, 2, 7, 4, 2]
        // }, {
        //     label: 'b',
        //     data: [6, 4, 5, 5, 9, 6, 3]
        // }, {
        //     label: 'c',
        //     data: [5, 2, 3, 6, 4, 8, 6]
        // }]
    </script>
{/literal}

{include file="sections/footer.tpl"}