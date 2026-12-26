{**
 * plugins/themes/themenew/templates/frontend/components/footer.tpl
 *
 * @brief Bootstrap 5 standalone frontend footer & sidebar wrapper for Scholar Modern theme.
 *
 * @hook Templates::Common::Sidebar []
 * @hook Templates::Common::Footer::PageFooter []
 *}
						</main><!-- .pkp_structure_main -->
					</div><!-- .tm-main-col -->

					{* Sidebar *}
					{if empty($isFullWidth)}
						{capture assign="sidebarCode"}{call_hook name="Templates::Common::Sidebar"}{/capture}
						{if $sidebarCode}
							<aside class="col-12 col-lg-4 col-xl-3 pkp_structure_sidebar tm-sidebar" role="complementary">
								{$sidebarCode}
							</aside>
						{/if}
					{/if}
				</div><!-- .row -->
			</div><!-- .container-xl -->
		</div><!-- .pkp_structure_content -->

		{* Footer *}
		<footer class="pkp_structure_footer_wrapper tm-footer mt-auto" role="contentinfo">
			<a id="pkp_content_footer"></a>

			<div class="container-xl pkp_structure_footer">
				{if $pageFooter}
					<div class="pkp_footer_content">
						{$pageFooter}
					</div>
				{/if}

				<div class="pkp_brand_footer d-flex flex-wrap align-items-center justify-content-between gap-3 pt-3">
					<div class="small text-white-50">
						{if $currentContext}
							&copy; {$smarty.now|date_format:"Y"} {$currentContext->getLocalizedName()|escape}
						{/if}
					</div>
					<a href="{url page="about" op="aboutThisPublishingSystem"}" class="tm-brand-ojs-badge">
						<img alt="{translate key="about.aboutThisPublishingSystem"}" src="{$baseUrl}/{$brandImage}" height="32">
					</a>
				</div>
			</div>
		</footer>

	</div><!-- .pkp_structure_page -->

	{load_script context="frontend"}

	{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
