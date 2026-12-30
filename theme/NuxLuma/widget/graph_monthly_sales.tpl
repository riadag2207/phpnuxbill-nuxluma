{if in_array($_admin['user_type'],['SuperAdmin','Admin', 'Report'])}
<div class="card nux-chart-card">
    <div class="card-header">
        <div class="nux-chart-heading"><h3 class="card-title">{Lang::T('Total Monthly Sales')}</h3><div class="text-secondary small">{date("Y")}</div></div>

        <div class="box-tools card-actions pull-right float-end">
            <button type="button" class="btn btn-outline-secondary btn-icon btn-sm" data-widget="collapse" aria-label="{Lang::T('Collapse')}" aria-expanded="true"><i class="fa fa-minus ti ti-minus"></i>
            </button>
            <a href="{Text::url('dashboard&refresh')}" class="btn btn-outline-primary btn-icon btn-sm" aria-label="{Lang::T('Refresh')}"><i class="fa fa-refresh ti ti-refresh"></i>
            </a>
        </div>
    </div>
    <div class="card-body nux-chart-body">
        <canvas class="chart" id="salesChart"></canvas>
    </div>
</div>

<script type="text/javascript">
    {if $_c['hide_tmc'] != 'yes'}
        {literal}
            document.addEventListener("DOMContentLoaded", function() {
                var monthlySales = Object.values({/literal}{$monthlySales|default:[]|json_encode}{literal} || {});

                var monthNames = [
                    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
                ];

                var labels = [];
                var data = [];

                for (var i = 1; i <= 12; i++) {
                    var month = findMonthData(monthlySales, i);
                    labels.push(month ? monthNames[i - 1] : monthNames[i - 1].substring(0, 3));
                    data.push(month ? Number(month.totalSales) || 0 : 0);
                }

                var ctx = document.getElementById('salesChart').getContext('2d');
                var chart = new Chart(ctx, {
                    type: 'line',
                    data: {
                        labels: labels,
                        datasets: [{
                            label: 'Monthly Sales',
                            data: data,
                            backgroundColor: 'rgba(32,107,196,.10)', // Customize the background color
                            borderColor: '#206bc4', // Customize the border color
                            borderWidth: 2,
                            fill: true,
                            tension: 0.32,
                            pointRadius: 0,
                            pointHoverRadius: 4
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {legend: {display: false}},
                        scales: {
                            x: {
                                grid: {
                                    display: false
                                }
                            },
                            y: {
                                beginAtZero: true,
                                grid: {
                                    color: document.documentElement.dataset.bsTheme === 'dark' ? 'rgba(178,191,210,.18)' : 'rgba(15,23,42,.10)'
                                }
                            }
                        }
                    }
                });
            });

            function findMonthData(monthlySales, month) {
                for (var i = 0; i < monthlySales.length; i++) {
                    if (Number(monthlySales[i].month) === month) {
                        return monthlySales[i];
                    }
                }
                return null;
            }
        {/literal}
    {/if}
</script>
{/if}
