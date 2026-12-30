<div class="card nux-chart-card">
    <div class="card-header"><h3 class="card-title">{Lang::T('All Users Insights')}</h3></div>
    <div class="card-body">
        <div class="nux-donut-wrap"><canvas id="userRechargesChart"></canvas><div class="nux-donut-center"><strong>{$c_all}</strong><span>{Lang::T('Customers')}</span></div></div>
        <div class="nux-chart-legend">
          <div><span class="status-dot bg-green"></span><span>{Lang::T('Active Users')}</span><strong>{$u_act}</strong></div>
          <div><span class="status-dot bg-red"></span><span>{Lang::T('Expired Users')}</span><strong>{$u_all-$u_act}</strong></div>
          <div><span class="status-dot bg-secondary"></span><span>{Lang::T('Inactive Users')}</span><strong>{if $c_all-$u_all < 0}0{else}{$c_all-$u_all}{/if}</strong></div>
        </div>
    </div>
</div>


<script type="text/javascript">
    {literal}
        document.addEventListener("DOMContentLoaded", function() {
            // Get the data from PHP and assign it to JavaScript variables
            var u_act = '{/literal}{$u_act}{literal}';
            var c_all = '{/literal}{$c_all}{literal}';
            var u_all = '{/literal}{$u_all}{literal}';
            //lets calculate the inactive users as reported
            var expired = u_all - u_act;
            var inactive = c_all - u_all;
            if (inactive < 0) {
                inactive = 0;
            }
            // Create the chart data
            var data = {
                labels: ['Active Users', 'Expired Users', 'Inactive Users'],
                datasets: [{
                    label: 'User Recharges',
                    data: [parseInt(u_act), parseInt(expired), parseInt(inactive)],
                    backgroundColor: ['#2fb344', '#d63939', '#9aa9bd'],
                    borderColor: ['#2fb344', '#d63939', '#9aa9bd'],
                    borderWidth: 1
                }]
            };

            // Create chart options
            var options = {
                responsive: true,
                aspectRatio: 1.35,
                cutout: "74%",
                plugins: {
                    legend: {
                        display: false,
                        labels: {
                            boxWidth: 15
                        }
                    }
                }
            };

            // Get the canvas element and create the chart
            var ctx = document.getElementById('userRechargesChart').getContext('2d');
            var chart = new Chart(ctx, {
                type: 'doughnut',
                data: data,
                options: options
            });
        });
    {/literal}
</script>