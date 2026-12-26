project = 'JAWS-UG 富山 #8 忘年LT大会'
copyright = '2026, sion908'
author = 'sion908'

extensions = [
    'oembedpy.adapters.sphinx',
    'sphinx.ext.githubpages',
    'sphinx_revealjs',
    'sphinxemoji.sphinxemoji',
    'sphinx_design',
    'sphinx_revealjs.ext.screenshot',
    'sphinxext.opengraph',
    'atsphinx.qrcode',
    'sphinx_nekochan',
    'sphinxcontrib.budoux',
    'sphinxcontrib.mermaid',
]

templates_path = ['_templates']
exclude_patterns = []
language = 'ja'
revealjs_static_path = ['../shared/_static', '../shared/_image', '_static']
revealjs_script_plugins = [
    {'name': 'RevealHighlight', 'src': 'revealjs/plugin/highlight/highlight.js'},
    {'name': 'RevealNotes', 'src': 'revealjs/plugin/notes/notes.js'},
]
revealjs_style_theme = 'league'
revealjs_css_files = [
    'portfolio.css',
    'layout.css',
    'footnotes.css',
    'mermaid.css',
    'revealjs/plugin/highlight/zenburn.css',
]

ogp_site_url = 'https://slide.sion908.tech/slides/261226_jawsug_toyama_lt/'
ogp_description_length = 200
ogp_social_cards = {'enable': False}
ogp_image = 'https://slide.sion908.tech/slides/261226_jawsug_toyama_lt/_images/ogp/index.png'
revealjs_screenshot_excludes = ['whois']

def setup(app):
    app.setup_extension('sphinx_revealjs.ext.screenshot')

nekochan_footer = {
    'text': 'slide.sion908.tech',
    'link': 'https://slide.sion908.tech',
    'target': '_blank',
}
budoux_targets = ['h1', 'h2', 'h3']

mermaid_init_config = {
    'startOnLoad': False,
    # プロジェクターで白っぽく飛ばないよう、濃い枠線と高コントラストの配色にする
    'theme': 'base',
    'themeVariables': {
        'fontFamily': 'sans-serif',
        'fontSize': '24px',
        'primaryColor': '#e6f2ec',
        'primaryBorderColor': '#2f6f5e',
        'primaryTextColor': '#1a1a1a',
        'lineColor': '#333333',
        'edgeLabelBackground': '#ffffff',
        'tertiaryColor': '#ffffff',
    },
    'flowchart': {'htmlLabels': True, 'padding': 20},
}
mermaid_height = '380px'
# オフライン会場でも動くよう、Mermaid（v11.12.1）をローカルから読み込む。
# 実体は _static/mermaid/ に置いている（revealjs_static_path 経由で _static/ にコピーされる）。
mermaid_use_local = 'mermaid/mermaid.esm.min.mjs'
# 拡張は OS の配色（prefers-color-scheme）でテーマを切り替え、init_config の theme を上書きする。
# スライドの背景は常に白なので、ライト/ダークどちらでも同じ配色にする。
mermaid_light_theme = 'base'
mermaid_dark_theme = 'base'
