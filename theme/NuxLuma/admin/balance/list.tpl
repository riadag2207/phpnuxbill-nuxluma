{include file="sections/header.tpl"}

<div class="row">
	<div class="col-sm-12">
		<div class="panel card panel-hovered mb20 mb-3 panel-primary">
			<div class="panel-heading card-header">{Lang::T('Balance Package')}</div>
			<div class="panel-body card-body">
				<div class="row g-2 align-items-center mb-3 nux-filter-toolbar">
					<div class="col-md-8">
						<form id="site-search" method="post" action="{Text::url('services/balance/')}">
							<div class="input-group">
								<div class="input-group-addon input-group-text">
									<span class="fa fa-search ti ti-search"></span>
								</div>
								<input type="text" name="name" class="form-control"
									placeholder="{Lang::T('Search by Name')}...">
								<div class="input-group-btn">
									<button class="btn btn-success" type="submit">{Lang::T('Search')}</button>
								</div>
							</div>
						</form>
					</div>
					<div class="col-md-4">
						<a href="{Text::url('services/balance-add')}" class="btn btn-primary btn-block w-100"><i
								class="ion ion-android-add ti ti-plus"> </i> {Lang::T('New Service Package')}</a>
					</div>&nbsp;
				</div>
				<div class="table-responsive">
					<table class="table table-sm table-vcenter table-hover nux-data-table">
						<thead>
							<tr>
								<th>{Lang::T('Package Name')}</th>
								<th>{Lang::T('Package Price')}</th>
								<th>{Lang::T('Manage')}</th>
							</tr>
						</thead>
						<tbody>
							{foreach $d as $ds}
								<tr {if $ds['enabled'] != 1}class="danger" title="disabled" {/if}>
									<td>{$ds['name_plan']}</td>
									<td>{Lang::moneyFormat($ds['price'])}{if !empty($ds['price_old'])}
											<sup
												style="text-decoration: line-through; color: red">{Lang::moneyFormat($ds['price_old'])}</sup>
										{/if}
									</td>
									<td>
										<a href="{Text::url('services/balance-edit/',$ds['id'])}"
											class="btn btn-outline-primary btn-xs btn-sm">{Lang::T('Edit')}</a>
										<a href="{Text::url('services/balance-delete/',$ds['id'])}"
											onclick="return ask(this, '{Lang::T('Delete')}?')" id="{$ds['id']}"
											class="btn btn-outline-danger btn-xs btn-sm"><i class="glyphicon glyphicon-trash ti ti-trash"></i></a>
									</td>
								</tr>
							{/foreach}
						</tbody>
					</table>
				</div>
				{include file="pagination.tpl"}

			</div>
		</div>
	</div>
</div>

{include file="sections/footer.tpl"}