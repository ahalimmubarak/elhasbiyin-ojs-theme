{**
 * plugins/themes/themenew/templates/frontend/components/header.tpl
 *
 * @brief Bootstrap 5 standalone frontend site header for Scholar Modern theme.
 *}
{strip}
	{assign var="showingLogo" value=true}
	{if !$displayPageHeaderLogo}
		{assign var="showingLogo" value=false}
	{/if}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"}{if $showingLogo} has_site_logo{/if}" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

	<div class="pkp_structure_page d-flex flex-column min-vh-100">

		{* Header with anti-jump spacer for compact sticky mode *}
		<div class="tm-header-spacer" id="themenewHeaderSpacer">
		<header class="pkp_structure_head tm-header" id="headerNavigationContainer" role="banner">
			{include file="frontend/components/skipLinks.tpl"}

			<div class="tm-header-shell">
			{* Top User Utility Bar *}
			<div class="tm-topbar">
				<div class="container-xl d-flex justify-content-end align-items-center py-1">
					<nav aria-label="{translate|escape key="common.navigation.user"}">
						{load_menu name="user" id="navigationUser" ulClass="nav tm-user-nav" liClass="nav-item"}
					</nav>
				</div>
			</div>

			{* Brand / Logo Row *}
			<div class="tm-brand-bar py-3">
				<div class="container-xl">
				<div class="d-flex align-items-center justify-content-between gap-3">
					<div class="tm-brand">
						{if !$requestedPage || $requestedPage === 'index'}
							<h1 class="visually-hidden">
								{if $currentContext}
									{$displayPageHeaderTitle|escape}
								{else}
									{$siteTitle|escape}
								{/if}
							</h1>
						{/if}
						{capture assign="homeUrl"}
							{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}
						{/capture}
						{if $displayPageHeaderLogo}
							<a href="{$homeUrl}" class="tm-brand-logo d-inline-block">
								<img src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" width="{$displayPageHeaderLogo.width|escape}" height="{$displayPageHeaderLogo.height|escape}" {if $displayPageHeaderLogo.altText != ''}alt="{$displayPageHeaderLogo.altText|escape}"{else}alt="{$displayPageHeaderTitle|escape}"{/if} class="img-fluid" />
							</a>
						{elseif $displayPageHeaderTitle}
							<a href="{$homeUrl}" class="tm-brand-text text-decoration-none">{$displayPageHeaderTitle|escape}</a>
						{else}
							<a href="{$homeUrl}" class="tm-brand-logo d-inline-block">
								<img src="{$baseUrl}/templates/images/structure/logo.png" alt="{$applicationName|escape}" title="{$applicationName|escape}" width="180" height="90" class="img-fluid" />
							</a>
						{/if}
					</div>

					<button class="navbar-toggler tm-nav-toggler d-lg-none" type="button" data-bs-toggle="collapse" data-bs-target="#themenewPrimaryNav" aria-controls="themenewPrimaryNav" aria-expanded="false" aria-label="Toggle navigation">
						<i class="bi bi-list fs-4 lh-1" aria-hidden="true"></i>
					</button>
				</div>
				</div>
			</div>

			{* Primary Bootstrap 5 Navbar *}
			<div class="tm-navbar-wrap">
				<nav class="navbar navbar-expand-lg py-0" aria-label="{translate|escape key="common.navigation.site"}">
					<a id="siteNav"></a>
					<div class="container-xl">
						<div class="collapse navbar-collapse py-2 py-lg-0" id="themenewPrimaryNav">
							{load_menu name="primary" id="navigationPrimary" ulClass="navbar-nav me-auto tm-primary-nav" liClass="nav-item"}

							{if $currentContext && $requestedPage !== 'search'}
								<div class="ms-lg-3 my-2 my-lg-0">
									<a href="{url page="search"}" class="btn btn-sm tm-search-btn">
										<i class="bi bi-search me-1" aria-hidden="true"></i>
										{translate key="common.search"}
									</a>
								</div>
							{/if}
						</div>
					</div>
				</nav>
			</div>
			</div><!-- .tm-header-shell -->
		</header>
		</div><!-- .tm-header-spacer -->

		{* Main Content + Sidebar Grid Wrapper *}
		<div class="pkp_structure_content tm-content-wrapper flex-grow-1 py-4 py-lg-5">
			<div class="container-xl">
				<div class="row g-4 align-items-start">
					<div class="col-12 col-lg tm-main-col">
						<main class="pkp_structure_main tm-main-surface" role="main">
							<a id="pkp_content_main"></a>
