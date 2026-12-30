{include file="customer/header.tpl"}
<!-- user-pages -->

					<div class="row">
						<div class="col-sm-12">
							<div class="panel card mb20 mb-3 panel-primary panel-hovered">
								<div class="panel-heading card-header">{$_L[$pageHeader]}</div>
								<div class="panel-body card-body">
									{include file="$PAGES_PATH/$PageFile.html"}
								</div>
							</div>
						</div>
					</div>

{include file="customer/footer.tpl"}
