{include file="sections/header.tpl"}

<div class="row">
	<div class="col-sm-12">
		<div class="panel card panel-hovered mb20 mb-3 panel-primary">
			<div class="card-header"><h3 class="card-title">{Lang::T('Bandwidth Plans')}</h3></div>
			<div class="panel-body card-body">
				<div class="nux-list-toolbar">
					<div class="nux-list-search">
						<form id="site-search" method="post" action="{Text::url('bandwidth/list/')}">
							<div class="input-group">
								<div class="input-group-addon input-group-text">
									<span class="fa fa-search ti ti-search"></span>
								</div>
								<input type="text" name="name" class="form-control"
									placeholder="{Lang::T('Search by Name')}...">
								<div class="input-group-btn">
									<button class="btn btn-primary" type="submit">{Lang::T('Search')}</button>
								</div>
							</div>
						</form>
					</div>
					<div class="nux-list-add">
						<a href="{Text::url('bandwidth/add')}" class="btn btn-primary"><i
								class="ion ion-android-add ti ti-plus">
							</i> {Lang::T('New Bandwidth')}</a>
					</div>
				</div>
				<div class="table-responsive">
					<table class="table table-sm table_mobile table-vcenter table-hover nux-data-table">
						<thead><tr><th>{Lang::T('Bandwidth Name')}</th><th>{Lang::T('Rate')}</th><th>Burst</th><th>{Lang::T('Manage')}</th></tr></thead>
						<tbody>
							{foreach $d as $ds}
								<tr>
									<td>{$ds['name_bw']}</td><td>{$ds['rate_down']} {$ds['rate_down_unit']} / {$ds['rate_up']} {$ds['rate_up_unit']}</td><td><span class="nux-burst-value">{$ds['burst']}</span></td><td><div class="nux-row-buttons">
										<a href="{Text::url('bandwidth/edit/', $ds['id'])}"
											class="btn btn-sm btn-outline-primary">{Lang::T('Edit')}</a>
										<a href="{Text::url('bandwidth/delete/', $ds['id'])}" id="{$ds['id']}"
											class="btn btn-outline-danger btn-icon btn-sm" aria-label="{Lang::T('Delete')}"
											onclick="return ask(this, '{Lang::T('Delete')}?')"><i
												class="glyphicon glyphicon-trash ti ti-trash"></i></a>
									</div></td>
								</tr>
							{/foreach}
						</tbody>
					</table>
				</div>
				{include file="pagination.tpl"}
				<div class="alert alert-info nux-help-alert" id="callout-navbar-role">
					<h4>{Lang::T('Create Bandwidth Package for expired Internet Package')}</h4>
					<p>{Lang::T('When customer expired, you can move it to Expired Internet Package')}</p>
				</div>
			</div>
		</div>
	</div>
</div>

{include file="sections/footer.tpl"}