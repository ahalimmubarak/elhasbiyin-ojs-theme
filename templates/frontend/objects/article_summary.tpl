{**
 * plugins/themes/themenew/templates/frontend/objects/article_summary.tpl
 *
 * @brief Bootstrap 5 card view for an Article summary in issue TOC, search, and listings.
 *
 * @hook Templates::Issue::Issue::Article []
 *}
{assign var=publication value=$article->getCurrentPublication()}
{assign var=articlePath value=$publication->getData('urlPath')|default:$article->getId()}
{if !$heading}
	{assign var="heading" value="h2"}
{/if}

{if (!$section.hideAuthor && $publication->getData('hideAuthor') == APP\submission\Submission::AUTHOR_TOC_DEFAULT) || $publication->getData('hideAuthor') == APP\submission\Submission::AUTHOR_TOC_SHOW}
	{assign var="showAuthor" value=true}
{/if}

{capture assign="articleUrl"}
	{if $journal}
		{url router=PKP\core\PKPApplication::ROUTE_PAGE journal=$journal->getPath() page="article" op="view" path=$articlePath}
	{else}
		{url router=PKP\core\PKPApplication::ROUTE_PAGE page="article" op="view" path=$articlePath}
	{/if}
{/capture}

<article class="obj_article_summary card tm-article-card mb-3">
	<div class="card-body">
		<div class="row g-3 align-items-start">
			{if $publication->getLocalizedData('coverImage')}
				<div class="col-12 col-sm-3">
					<a href="{$articleUrl|trim}" class="d-block">
						{assign var="coverImage" value=$publication->getLocalizedData('coverImage')}
						<img
							src="{$publication->getLocalizedCoverImageUrl($article->getData('contextId'))|escape}"
							alt="{$coverImage.altText|escape|default:''}"
							class="img-fluid rounded"
						>
					</a>
				</div>
			{/if}

			<div class="col">
				<{$heading} class="title card-title h5 mb-1">
					<a id="article-{$article->getId()}" href="{$articleUrl|trim}" class="text-decoration-none tm-article-title-link">
						{if $currentContext}
							{$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
							{assign var=localizedSubtitle value=$publication->getLocalizedSubtitle(null, 'html')|strip_unsafe_html}
							{if $localizedSubtitle}
								<span class="subtitle d-block fw-normal fs-6 text-secondary mt-1">{$localizedSubtitle}</span>
							{/if}
						{else}
							{$publication->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}
							<span class="subtitle d-block fw-normal fs-6 text-secondary mt-1">
								{$journal->getLocalizedName()|escape}
							</span>
						{/if}
					</a>
				</{$heading}>

				{assign var=submissionPages value=$publication->getData('pages')}
				{assign var=submissionDatePublished value=$publication->getData('datePublished')}
				{if $showAuthor || $submissionPages || ($submissionDatePublished && $showDatePublished)}
					<div class="meta d-flex flex-wrap align-items-center justify-content-between gap-2 mt-2 small text-secondary">
						{if $showAuthor}
							<div class="authors fw-medium">
								{$publication->getAuthorString($authorUserGroups)|escape}
							</div>
						{/if}

						<div class="d-flex align-items-center gap-2 ms-auto">
							{if $submissionPages}
								<span class="pages badge rounded-pill text-bg-light border fw-semibold">pp. {$submissionPages|escape}</span>
							{/if}
							{if $showDatePublished && $submissionDatePublished}
								<span class="published text-muted">
									{$submissionDatePublished|date_format:$dateFormatShort}
								</span>
							{/if}
						</div>
					</div>
				{/if}

				{if !$hideGalleys}
					<ul class="galleys_links list-unstyled d-flex flex-wrap gap-2 mt-3 mb-0">
						{foreach from=$publication->getData('galleys') item=galley}
							{if $primaryGenreIds}
								{assign var="file" value=$galley->getFile()}
								{if !$galley->getData('urlRemote') && !($file && in_array($file->getGenreId(), $primaryGenreIds))}
									{continue}
								{/if}
							{/if}
							<li>
								{assign var="hasArticleAccess" value=$hasAccess}
								{if $currentContext->getSetting('publishingMode') == APP\journal\Journal::PUBLISHING_MODE_OPEN || $publication->getData('accessStatus') == APP\submission\Submission::ARTICLE_ACCESS_OPEN}
									{assign var="hasArticleAccess" value=1}
								{/if}
								{assign var="id" value="article-{$article->getId()}-galley-{$galley->getId()}"}
								{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication id=$id labelledBy="{$id} article-{$article->getId()}" hasAccess=$hasArticleAccess purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency')}
							</li>
						{/foreach}
					</ul>
				{/if}

				{call_hook name="Templates::Issue::Issue::Article"}
			</div>
		</div>
	</div>
</article>
