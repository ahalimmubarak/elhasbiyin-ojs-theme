<?php

/**
 * @file plugins/themes/themenew/ThemenewThemePlugin.php
 *
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @class ThemenewThemePlugin
 *
 * @brief Scholar Modern — Standalone OJS 3.5 theme powered by local Bootstrap 5.3.
 */

namespace APP\plugins\themes\themenew;

use APP\core\Application;
use APP\file\PublicFileManager;
use APP\template\TemplateManager;
use PKP\config\Config;
use PKP\plugins\Hook;
use PKP\plugins\ThemePlugin;

class ThemenewThemePlugin extends ThemePlugin
{
    /**
     * Initialize the theme's styles, scripts, options, menu areas, and hooks.
     */
    public function init()
    {
        // --- Theme Options ---
        $this->addOption('typography', 'FieldOptions', [
            'type' => 'radio',
            'label' => __('plugins.themes.themenew.option.typography.label'),
            'description' => __('plugins.themes.themenew.option.typography.description'),
            'options' => [
                [
                    'value' => 'sourceSerif_inter',
                    'label' => __('plugins.themes.themenew.option.typography.sourceSerif_inter'),
                ],
                [
                    'value' => 'merriweather_inter',
                    'label' => __('plugins.themes.themenew.option.typography.merriweather_inter'),
                ],
                [
                    'value' => 'sans',
                    'label' => __('plugins.themes.themenew.option.typography.sans'),
                ],
                [
                    'value' => 'serifHeadings',
                    'label' => __('plugins.themes.themenew.option.typography.serifHeadings'),
                ],
                [
                    'value' => 'serif',
                    'label' => __('plugins.themes.themenew.option.typography.serif'),
                ],
            ],
            'default' => 'sourceSerif_inter',
        ]);

        $this->addOption('baseColour', 'FieldColor', [
            'label' => __('plugins.themes.themenew.option.baseColour.label'),
            'description' => __('plugins.themes.themenew.option.baseColour.description'),
            'default' => '#0B5E3F',
        ]);

        $this->addOption('accentColour', 'FieldColor', [
            'label' => __('plugins.themes.themenew.option.accentColour.label'),
            'description' => __('plugins.themes.themenew.option.accentColour.description'),
            'default' => '#084730',
        ]);

        $this->addOption('layoutStyle', 'FieldOptions', [
            'type' => 'radio',
            'label' => __('plugins.themes.themenew.option.layoutStyle.label'),
            'description' => __('plugins.themes.themenew.option.layoutStyle.description'),
            'options' => [
                [
                    'value' => 'cards',
                    'label' => __('plugins.themes.themenew.option.layoutStyle.cards'),
                ],
                [
                    'value' => 'editorial',
                    'label' => __('plugins.themes.themenew.option.layoutStyle.editorial'),
                ],
            ],
            'default' => 'cards',
        ]);

        $this->addOption('showDescriptionInJournalIndex', 'FieldOptions', [
            'label' => __('manager.setup.contextSummary'),
            'options' => [
                [
                    'value' => true,
                    'label' => __('plugins.themes.themenew.option.showDescriptionInJournalIndex.option'),
                ],
            ],
            'default' => true,
        ]);

        $this->addOption('useHomepageImageAsHeader', 'FieldOptions', [
            'label' => __('plugins.themes.themenew.option.useHomepageImageAsHeader.label'),
            'description' => __('plugins.themes.themenew.option.useHomepageImageAsHeader.description'),
            'options' => [
                [
                    'value' => true,
                    'label' => __('plugins.themes.themenew.option.useHomepageImageAsHeader.option'),
                ],
            ],
            'default' => true,
        ]);

        $this->addOption('stickyHeader', 'FieldOptions', [
            'label' => __('plugins.themes.themenew.option.stickyHeader.label'),
            'description' => __('plugins.themes.themenew.option.stickyHeader.description'),
            'options' => [
                [
                    'value' => true,
                    'label' => __('plugins.themes.themenew.option.stickyHeader.option'),
                ],
            ],
            'default' => true,
        ]);

        $this->addOption('showIndexingBadges', 'FieldOptions', [
            'label' => __('plugins.themes.themenew.option.showIndexingBadges.label'),
            'description' => __('plugins.themes.themenew.option.showIndexingBadges.description'),
            'options' => [
                [
                    'value' => true,
                    'label' => __('plugins.themes.themenew.option.showIndexingBadges.option'),
                ],
            ],
            'default' => true,
        ]);

        // --- Stylesheets ---
        $request = Application::get()->getRequest();
        $baseUrl = $request->getBaseUrl();

        // Local Bootstrap 5.3.3 CSS & Bootstrap Icons 1.11.3
        $this->addStyle('bootstrap', 'styles/lib/bootstrap.min.css');
        $this->addStyle('bootstrap-icons', 'styles/lib/bootstrap-icons/bootstrap-icons.min.css');

        // FontAwesome bundled with OJS (kept as fallback for core/third-party plugins)
        $this->addStyle(
            'fontAwesome',
            $baseUrl . '/lib/pkp/styles/fontawesome/fontawesome.css',
            ['baseUrl' => '']
        );

        // Scholar Modern custom Bootstrap 5 styles & OJS fallback compat
        $this->addStyle('themenew-main', 'styles/themenew.css');

        // --- Dynamic CSS Custom Properties from Theme Options ---
        $baseColour = $this->sanitizeHexColour($this->getOption('baseColour'), '#0B5E3F');
        $accentColour = $this->sanitizeHexColour($this->getOption('accentColour'), '#084730');
        $layoutStyle = $this->getOption('layoutStyle') ?: 'cards';
        $typography = $this->getOption('typography') ?: 'sourceSerif_inter';

        $fontBody = 'system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif';
        $fontHeading = $fontBody;

        if ($typography === 'sourceSerif_inter') {
            $this->addStyle(
                'themenew-fonts',
                'https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Source+Serif+4:ital,opsz,wght@0,8..60,600;0,8..60,700;1,8..60,400&display=swap',
                ['baseUrl' => '']
            );
            $fontBody = '"Inter", system-ui, -apple-system, "Segoe UI", Roboto, sans-serif';
            $fontHeading = '"Source Serif 4", Georgia, "Times New Roman", serif';
        } elseif ($typography === 'merriweather_inter') {
            $this->addStyle(
                'themenew-fonts',
                'https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Merriweather:ital,wght@0,400;0,700;1,400&display=swap',
                ['baseUrl' => '']
            );
            $fontBody = '"Inter", system-ui, -apple-system, "Segoe UI", Roboto, sans-serif';
            $fontHeading = '"Merriweather", Georgia, "Times New Roman", serif';
        } elseif ($typography === 'serifHeadings') {
            $fontHeading = 'Georgia, "Times New Roman", Cambria, serif';
        } elseif ($typography === 'serif') {
            $fontBody = 'Georgia, "Times New Roman", Cambria, serif';
            $fontHeading = $fontBody;
        }

        $headerTextColour = $this->isColourDark($baseColour) ? '#ffffff' : '#0f172a';
        $canvasBg = $layoutStyle === 'editorial' ? '#ffffff' : '#f4f7fa';
        $mainCardBg = $layoutStyle === 'editorial' ? 'transparent' : '#ffffff';
        $mainCardBorder = $layoutStyle === 'editorial' ? 'none' : '1px solid #e2e8f0';
        $mainCardShadow = $layoutStyle === 'editorial' ? 'none' : '0 2px 10px rgba(15, 23, 42, 0.05)';
        $mainCardPad = $layoutStyle === 'editorial' ? '0' : '2rem 2.25rem';

        $inlineCss = ":root {"
            . "--tm-primary: {$baseColour};"
            . "--tm-accent: {$accentColour};"
            . "--tm-header-text: {$headerTextColour};"
            . "--tm-canvas: {$canvasBg};"
            . "--tm-main-bg: {$mainCardBg};"
            . "--tm-main-border: {$mainCardBorder};"
            . "--tm-main-shadow: {$mainCardShadow};"
            . "--tm-main-pad: {$mainCardPad};"
            . "--tm-font-body: {$fontBody};"
            . "--tm-font-heading: {$fontHeading};"
            . "--bs-primary: {$baseColour};"
            . "--bs-link-color: {$baseColour};"
            . "--bs-link-hover-color: {$accentColour};"
            . "}";

        // Optional Homepage Image as Header Background with smooth left-to-right gradient fade
        $context = $request->getContext();
        if ($context && $this->getOption('useHomepageImageAsHeader') && ($homepageImage = $context->getLocalizedData('homepageImage'))) {
            $publicFileManager = new PublicFileManager();
            $publicFilesDir = $baseUrl . '/' . $publicFileManager->getContextFilesPath($context->getId());
            $homepageImageUrl = $publicFilesDir . '/' . $homepageImage['uploadName'];
            [$r, $g, $b] = $this->hexToRgb($baseColour);
            // Deepen the header green smoothly (~42% darker) while preserving the brand hue
            $dr = (int) round($r * 0.58);
            $dg = (int) round($g * 0.58);
            $db = (int) round($b * 0.58);

            $inlineCss .= "\n.tm-header { background: linear-gradient(90deg, rgba({$dr}, {$dg}, {$db}, 1) 0%, rgba({$dr}, {$dg}, {$db}, 1) 35%, rgba({$dr}, {$dg}, {$db}, 0.80) 50%, rgba({$dr}, {$dg}, {$db}, 0.54) 70%, rgba({$dr}, {$dg}, {$db}, 0.44) 100%), right center / cover no-repeat url(\"{$homepageImageUrl}\") !important; background-color: rgb({$dr}, {$dg}, {$db}) !important; --tm-header-text: #ffffff; }"
                . "\n@media (max-width: 991.98px) { .tm-header { background: linear-gradient(135deg, rgba({$dr}, {$dg}, {$db}, 0.90) 0%, rgba({$dr}, {$dg}, {$db}, 0.66) 100%), center / cover no-repeat url(\"{$homepageImageUrl}\") !important; } }"
                . "\n.page_index_journal .homepage_image { display: none; }";
        }

        $this->addStyle('themenew-vars', $inlineCss, ['inline' => true]);

        // --- Scripts ---
        $min = Config::getVar('general', 'enable_minified') ? '.min' : '';
        $this->addScript('jQuery', $baseUrl . '/js/build/jquery/jquery' . $min . '.js', ['baseUrl' => '']);
        $this->addScript('jQueryUI', $baseUrl . '/js/build/jquery-ui/jquery-ui' . $min . '.js', ['baseUrl' => '']);

        // Local Bootstrap 5.3.3 JS bundle (includes Popper)
        $this->addScript('bootstrap', 'js/lib/bootstrap.bundle.min.js');

        // Lightweight theme UX script
        $stickyHeader = (bool) $this->getOption('stickyHeader');
        $this->addScript(
            'themenew-config',
            'window.themenewConfig = ' . json_encode([
                'stickyHeader' => $stickyHeader,
                'backToTopLabel' => __('plugins.themes.themenew.backToTop'),
            ]) . ';',
            ['inline' => true]
        );
        $this->addScript('themenew-main', 'js/themenew.js');

        // --- Navigation Menu Areas ---
        $this->addMenuArea(['primary', 'user']);

        // --- Sidebar Hook: Indexing & Abstracting Badges ---
        if ($this->getOption('showIndexingBadges')) {
            Hook::add('Templates::Common::Sidebar', [$this, 'renderIndexingBadges']);
        }
    }

    /**
     * Render the Indexing & Abstracting badges block inside the sidebar.
     */
    public function renderIndexingBadges(string $hookName, array $args): bool
    {
        $output = &$args[2];
        $templateMgr = TemplateManager::getManager(Application::get()->getRequest());
        $output .= $templateMgr->fetch($this->getTemplateResource('frontend/components/indexingBadges.tpl'));
        return false;
    }

    /**
     * Validate custom colour options before saving.
     *
     * @see ThemePlugin::saveOption()
     */
    public function saveOption($name, $value, $contextId = null)
    {
        if ($name === 'baseColour') {
            $value = $this->sanitizeHexColour($value, '#0B5E3F');
        } elseif ($name === 'accentColour') {
            $value = $this->sanitizeHexColour($value, '#084730');
        }

        parent::saveOption($name, $value, $contextId);
    }

    /**
     * Validate a hex colour string and fall back to a default if invalid.
     */
    private function sanitizeHexColour($value, string $default): string
    {
        $str = (string) $value;
        return preg_match('/^#[0-9a-fA-F]{3,6}$/', $str) ? $str : $default;
    }

    /**
     * Convert a hex colour (#RGB or #RRGGBB) into an [R, G, B] integer tuple.
     */
    private function hexToRgb(string $hex): array
    {
        $hex = ltrim($hex, '#');
        if (strlen($hex) === 3) {
            $hex = $hex[0] . $hex[0] . $hex[1] . $hex[1] . $hex[2] . $hex[2];
        }
        return [
            hexdec(substr($hex, 0, 2)),
            hexdec(substr($hex, 2, 2)),
            hexdec(substr($hex, 4, 2)),
        ];
    }

    /**
     * Get the display name of this theme.
     */
    public function getDisplayName()
    {
        return __('plugins.themes.themenew.name');
    }

    /**
     * Get the description of this theme.
     */
    public function getDescription()
    {
        return __('plugins.themes.themenew.description');
    }
}

if (!PKP_STRICT_MODE) {
    class_alias('\APP\plugins\themes\themenew\ThemenewThemePlugin', '\ThemenewThemePlugin');
}
