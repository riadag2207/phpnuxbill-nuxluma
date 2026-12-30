<div class="card nux-chart-card">
    <div class="card-header">
        <div class="nux-chart-heading"><h3 class="card-title">{Lang::T('Monthly Registered Customers')}</h3><div class="text-secondary small">{date("Y")}</div></div>

        <div class="box-tools card-actions pull-right float-end">
            <button type="button" class="btn btn-outline-secondary btn-icon btn-sm" data-widget="collapse" aria-label="{Lang::T('Collapse')}" aria-expanded="true"><i class="fa fa-minus ti ti-minus"></i>
            </button>
            <a href="{Text::url('dashboard&refresh')}" class="btn btn-outline-primary btn-icon btn-sm" aria-label="{Lang::T('Refresh')}"><i class="fa fa-refresh ti ti-refresh"></i>
            </a>
        </div>
    </div>
    <div class="card-body nux-chart-body">
        <canvas class="chart" id="chart"></canvas>
    </div>
</div>


<script type="text/javascript">
    {literal}
        document.addEventListener("DOMContentLoaded", function() {
            var counts = Object.values({/literal}{$monthlyRegistered|default:[]|json_encode}{literal} || {});

            var monthNames = [
                'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
            ];

            var labels = [];
            var data = [];

            for (var i = 1; i <= 12; i++) {
                var month = counts.find(count => Number(count.date) === i);
                labels.push(month ? monthNames[i - 1] : monthNames[i - 1].substring(0, 3));
                data.push(month ? month.count : 0);
            }

            var ctx = document.getElementById('chart').getContext('2d');
            var chart = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Registered Members',
                        data: data,
                        backgroundColor: '#4299e1',
                        borderColor: '#4299e1',
                        borderWidth: 0,
                        borderRadius: 2,
                        maxBarThickness: 24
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
                            ticks: {precision: 0},
                            grid: {
                                color: document.documentElement.dataset.bsTheme === 'dark' ? 'rgba(178,191,210,.18)' : 'rgba(15,23,42,.10)'
                            }
                        }
                    }
                }
            });
        });
    {/literal}
</script>