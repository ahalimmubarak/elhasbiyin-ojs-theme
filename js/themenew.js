/**
 * @file plugins/themes/themenew/js/themenew.js
 *
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @brief Lightweight vanilla JS enhancements for Scholar Modern (Bootstrap 5) theme:
 *        - Jitter-free compact single-row sticky header on scroll (desktop >= 992px)
 *        - Reading progress bar on article pages
 *        - Accessible Back-to-Top button
 */
(function () {
	'use strict';

	document.addEventListener('DOMContentLoaded', function () {
		var config = window.themenewConfig || {};
		var header = document.querySelector('.pkp_structure_head');
		var spacer = document.getElementById('themenewHeaderSpacer');
		var isStickyCompact = false;
		var expandedHeight = header ? header.offsetHeight : 0;

		// 1. Optional compact sticky header
		if (header && config.stickyHeader) {
			header.classList.add('themenew-sticky-enabled');
		}

		// Recalculate expanded header height on resize when not scrolled
		window.addEventListener('resize', function () {
			if (!header) {
				return;
			}
			if (window.innerWidth < 992 && isStickyCompact) {
				isStickyCompact = false;
				header.classList.remove('themenew-scrolled');
				if (spacer) {
					spacer.style.minHeight = '';
				}
			} else if (!isStickyCompact) {
				expandedHeight = header.offsetHeight;
			}
		});

		// 2. Reading progress bar on article detail pages
		var articlePage = document.querySelector('.obj_article_details');
		var progressBar = null;
		if (articlePage) {
			progressBar = document.createElement('div');
			progressBar.className = 'themenew-reading-progress';
			progressBar.setAttribute('aria-hidden', 'true');
			document.body.appendChild(progressBar);
		}

		// 3. Floating Back-to-Top button
		var backToTop = document.createElement('button');
		backToTop.type = 'button';
		backToTop.className = 'themenew-back-to-top';
		backToTop.setAttribute('aria-label', config.backToTopLabel || 'Back to top');
		backToTop.setAttribute('title', config.backToTopLabel || 'Back to top');
		backToTop.innerHTML = '<i class="bi bi-chevron-up" aria-hidden="true"></i>';
		backToTop.addEventListener('click', function () {
			window.scrollTo({ top: 0, behavior: 'smooth' });
		});
		document.body.appendChild(backToTop);

		// Unified scroll handler using requestAnimationFrame + hysteresis
		var ticking = false;
		function onScroll() {
			if (ticking) {
				return;
			}
			ticking = true;
			window.requestAnimationFrame(function () {
				var scrollY = window.scrollY || window.pageYOffset || 0;

				if (header && config.stickyHeader && window.innerWidth >= 992) {
					var enterThreshold = (expandedHeight || 190) + 12;
					var exitThreshold = Math.max(40, (expandedHeight || 190) - 64);

					if (!isStickyCompact && scrollY > enterThreshold) {
						expandedHeight = header.offsetHeight;
						if (spacer) {
							spacer.style.minHeight = expandedHeight + 'px';
						}
						header.classList.remove('themenew-restoring');
						header.classList.add('themenew-scrolled');
						isStickyCompact = true;
					} else if (isStickyCompact && scrollY < exitThreshold) {
						header.classList.remove('themenew-scrolled');
						header.classList.add('themenew-restoring');
						if (spacer) {
							spacer.style.minHeight = '';
						}
						isStickyCompact = false;
						window.setTimeout(function () {
							header.classList.remove('themenew-restoring');
						}, 280);
					}
				}

				backToTop.classList.toggle('is-visible', scrollY > 360);

				if (progressBar) {
					var docHeight = document.documentElement.scrollHeight - window.innerHeight;
					var progress = docHeight > 0 ? Math.min(100, Math.max(0, (scrollY / docHeight) * 100)) : 0;
					progressBar.style.width = progress.toFixed(1) + '%';
				}

				ticking = false;
			});
		}

		window.addEventListener('scroll', onScroll, { passive: true });
		onScroll();
	});
})();
