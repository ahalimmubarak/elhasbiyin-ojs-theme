{**
 * plugins/themes/themenew/templates/frontend/components/indexingBadges.tpl
 *
 * @brief Sidebar block displaying official journal indexing & abstracting logos
 *        (SINTA, Scopus, DOAJ, Garuda, Crossref, Google Scholar).
 *        Edit the href URLs below to point to your journal's actual indexing profiles.
 *}
{assign var="indexingImgBase" value="`$baseUrl`/plugins/themes/themenew/images/indexing"}
<div class="pkp_block block_indexing_badges">
	<h2 class="title">
		{translate key="plugins.themes.themenew.indexing.title"}
	</h2>
	<div class="content">
		<ul class="themenew-indexing-list">
			<li>
				<a class="themenew-badge" href="https://sinta.kemdiktisaintek.go.id/" target="_blank" rel="noopener noreferrer" title="SINTA - Science and Technology Index">
					<img class="themenew-badge-logo" src="{$indexingImgBase}/sinta.jpg" alt="SINTA">
				</a>
			</li>
			<li>
				<a class="themenew-badge" href="https://www.scopus.com/" target="_blank" rel="noopener noreferrer" title="Scopus - Elsevier Abstract and Citation Database">
					<img class="themenew-badge-logo" src="{$indexingImgBase}/scopus.svg" alt="Scopus">
				</a>
			</li>
			<li>
				<a class="themenew-badge" href="https://doaj.org/" target="_blank" rel="noopener noreferrer" title="DOAJ - Directory of Open Access Journals">
					<img class="themenew-badge-logo" src="{$indexingImgBase}/doaj.svg" alt="DOAJ">
				</a>
			</li>
			<li>
				<a class="themenew-badge" href="https://garuda.kemdiktisaintek.go.id/" target="_blank" rel="noopener noreferrer" title="Garuda - Garba Rujukan Digital">
					<img class="themenew-badge-logo" src="{$indexingImgBase}/garuda.png" alt="Garuda">
				</a>
			</li>
			<li>
				<a class="themenew-badge" href="https://www.crossref.org/" target="_blank" rel="noopener noreferrer" title="Crossref - DOI Registration Agency">
					<img class="themenew-badge-logo" src="{$indexingImgBase}/crossref.svg" alt="Crossref">
				</a>
			</li>
			<li>
				<a class="themenew-badge themenew-badge-icon-label" href="https://scholar.google.com/" target="_blank" rel="noopener noreferrer" title="Google Scholar">
					<img class="themenew-badge-icon" src="{$indexingImgBase}/google-scholar.svg" alt="Google Scholar">
					<span class="themenew-badge-name">Google Scholar</span>
				</a>
			</li>
		</ul>
	</div>
</div>
