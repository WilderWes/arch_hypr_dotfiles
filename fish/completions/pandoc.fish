complete -c pandoc -l from -d "Reader format" -r -a "asciidoc biblatex bibtex bits commonmark commonmark_x creole csljson csv djot docbook docx dokuwiki endnotexml epub fb2 fodt gfm haddock html ipynb jats jira json latex man markdown markdown_github markdown_mmd markdown_phpextra markdown_strict mdoc mediawiki muse native odt opml org pod pptx ris rst rtf t2t textile tikiwiki tsv twiki typst vimwiki xlsx xml"
complete -c pandoc -l to -d "Writer format" -r -a "ansi asciidoc asciidoc_legacy asciidoctor bbcode bbcode_fluxbb bbcode_hubzilla bbcode_phpbb bbcode_steam bbcode_xenforo beamer biblatex bibtex chunkedhtml commonmark commonmark_x context csljson djot docbook docbook4 docbook5 docx dokuwiki dzslides epub epub2 epub3 fb2 fodt gfm haddock html html4 html5 icml ipynb jats jats_archiving jats_articleauthoring jats_publishing jira json latex man markdown markdown_github markdown_mmd markdown_phpextra markdown_strict markua mediawiki ms muse native odt opendocument opml org pdf plain pptx revealjs rst rtf s5 slideous slidy t2t tei texinfo textile typst vimdoc xml xwiki zimwiki"
complete -c pandoc -s o -l output -d "Output file" -r
complete -c pandoc -l data-dir -d "Directory for data files" -r
complete -c pandoc -s M -l metadata -d "Metadata field KEY=VALUE" -r
complete -c pandoc -l metadata-file -d "Metadata file" -r
complete -c pandoc -s d -l defaults -d "Defaults file" -r
complete -c pandoc -l file-scope -d "Parse files before combining"
complete -c pandoc -l sandbox -d "Run pandoc in a sandbox"
complete -c pandoc -s s -l standalone -d "Include header and footer"
complete -c pandoc -l template -d "Custom template file" -r
complete -c pandoc -s V -l variable -d "Template variable KEY=VALUE" -r
complete -c pandoc -l variable-json -d "Template variable KEY=JSON" -r
complete -c pandoc -l wrap -d "Text wrapping mode" -r -a "auto none preserve"
complete -c pandoc -l ascii -d "Prefer ASCII output"
complete -c pandoc -l toc -d "Include table of contents"
complete -c pandoc -l toc-depth -d "Number of TOC levels" -r
complete -c pandoc -l lof -d "Include list of figures"
complete -c pandoc -l lot -d "Include list of tables"
complete -c pandoc -s N -l number-sections -d "Number section headings"
complete -c pandoc -l number-offset -d "Starting number for sections" -r
complete -c pandoc -l top-level-division -d "Top-level document division" -r -a "section chapter part"
complete -c pandoc -l extract-media -d "Directory to extract media into" -r
complete -c pandoc -l resource-path -d "Search path for resources" -r
complete -c pandoc -s H -l include-in-header -d "File to include in the header" -r
complete -c pandoc -s B -l include-before-body -d "File to include before the body" -r
complete -c pandoc -s A -l include-after-body -d "File to include after the body" -r
complete -c pandoc -l no-highlight -d "Disable syntax highlighting"
complete -c pandoc -l highlight-style -d "Highlighting style" -r -a "pygments tango espresso zenburn kate monochrome breezedark haddock"
complete -c pandoc -l syntax-definition -d "Syntax definition XML file" -r
complete -c pandoc -l syntax-highlighting -d "Syntax highlighting method" -r -a "none default idiomatic"
complete -c pandoc -l dpi -d "DPI for imported images" -r
complete -c pandoc -l eol -d "End-of-line characters" -r -a "crlf lf native"
complete -c pandoc -l columns -d "Line length in characters" -r
complete -c pandoc -s p -l preserve-tabs -d "Preserve tabs"
complete -c pandoc -l tab-stop -d "Tab stop width" -r
complete -c pandoc -l pdf-engine -d "Program used to produce PDF" -r -a "weasyprint wkhtmltopdf pagedjs-cli prince pdflatex lualatex xelatex latexmk tectonic pdflatex-dev lualatex-dev groff pdfroff typst context"
complete -c pandoc -l pdf-engine-opt -d "Flag to pass to the PDF engine" -r
complete -c pandoc -l reference-doc -d "Custom reference doc" -r
complete -c pandoc -l self-contained -d "Embed resources (deprecated)"
complete -c pandoc -l embed-resources -d "Embed referenced resources"
complete -c pandoc -l link-images -d "Link images in ODT rather than embedding"
complete -c pandoc -l request-header -d "HTTP header NAME=VALUE" -r
complete -c pandoc -l no-check-certificate -d "Disable certificate validation"
complete -c pandoc -l abbreviations -d "File with abbreviations" -r
complete -c pandoc -l typst-input -d "Typst variable KEY=VALUE" -r
complete -c pandoc -l indented-code-classes -d "Classes for indented code blocks" -r
complete -c pandoc -l default-image-extension -d "Default extension for images" -r
complete -c pandoc -s F -l filter -d "External JSON filter" -r
complete -c pandoc -s L -l lua-filter -d "Lua filter script" -r
complete -c pandoc -l shift-heading-level-by -d "Shift heading level by N" -r
complete -c pandoc -l base-header-level -d "Base header level (deprecated)" -r
complete -c pandoc -l track-changes -d "Handling of Word track-changes" -r -a "accept reject all"
complete -c pandoc -l strip-comments -d "Strip HTML comments"
complete -c pandoc -l reference-links -d "Use reference links in HTML"
complete -c pandoc -l reference-location -d "Location of references" -r -a "block section document"
complete -c pandoc -l figure-caption-position -d "Figure caption position" -r -a "above below"
complete -c pandoc -l table-caption-position -d "Table caption position" -r -a "above below"
complete -c pandoc -l markdown-headings -d "Markdown heading style" -r -a "setext atx"
complete -c pandoc -l list-tables -d "Use list tables for RST"
complete -c pandoc -l listings -d "Use listings package (deprecated)"
complete -c pandoc -s i -l incremental -d "Make list items display incrementally"
complete -c pandoc -l slide-level -d "Header level used for slides" -r
complete -c pandoc -l section-divs -d "Wrap sections in div tags"
complete -c pandoc -l html-q-tags -d "Use q tags for quotes in HTML"
complete -c pandoc -l email-obfuscation -d "Email obfuscation method" -r -a "references javascript none"
complete -c pandoc -l id-prefix -d "Prefix for auto identifiers" -r
complete -c pandoc -s T -l title-prefix -d "Window title prefix" -r
complete -c pandoc -s c -l css -d "CSS style sheet" -r
complete -c pandoc -l epub-subdirectory -d "EPUB content subdirectory" -r
complete -c pandoc -l epub-cover-image -d "EPUB cover image" -r
complete -c pandoc -l epub-title-page -d "URL or file for EPUB title page" -r
complete -c pandoc -l epub-metadata -d "EPUB metadata file" -r
complete -c pandoc -l epub-embed-font -d "Font file to embed in EPUB" -r
complete -c pandoc -l split-level -d "Split level for chunked HTML or EPUB" -r
complete -c pandoc -l chunk-template -d "Template for chunked HTML paths" -r
complete -c pandoc -l epub-chapter-level -d "Split level (deprecated)" -r
complete -c pandoc -l ipynb-output -d "Handling of ipynb output cells" -r -a "all none best"
complete -c pandoc -s C -l citeproc -d "Process citations"
complete -c pandoc -l bibliography -d "Bibliography file" -r
complete -c pandoc -l csl -d "CSL style file" -r
complete -c pandoc -l citation-abbreviations -d "Citation abbreviations file" -r
complete -c pandoc -l natbib -d "Use natbib citations in LaTeX"
complete -c pandoc -l biblatex -d "Use biblatex citations in LaTeX"
complete -c pandoc -l math-method -d "Specify method for rendering math in HTML" -r -a "plain mathml webtex mathjax katex gladtex"
complete -c pandoc -l mathml -d "Use MathML for HTML math"
complete -c pandoc -l webtex -d "Use WebTeX for HTML math"
complete -c pandoc -l mathjax -d "Use MathJax for HTML math"
complete -c pandoc -l katex -d "Use KaTeX for HTML math"
complete -c pandoc -l gladtex -d "Use gladTeX for HTML math"
complete -c pandoc -l trace -d "Turn on diagnostic tracing"
complete -c pandoc -l dump-args -d "Print output filename and arguments"
complete -c pandoc -l ignore-args -d "Ignore command-line arguments"
complete -c pandoc -l verbose -d "Verbose diagnostic output"
complete -c pandoc -l quiet -d "Suppress warning messages"
complete -c pandoc -l fail-if-warnings -d "Exit with error status if there were warnings"
complete -c pandoc -l log -d "Log messages in JSON format to this file" -r
complete -c pandoc -l completion -d "Shell for which to print the completion script"
complete -c pandoc -l bash-completion -d "Print bash completion script (deprecated)"
complete -c pandoc -l list-input-formats -d "List supported input formats"
complete -c pandoc -l list-output-formats -d "List supported output formats"
complete -c pandoc -l list-extensions -d "List supported extensions"
complete -c pandoc -l list-highlight-languages -d "List highlighting languages"
complete -c pandoc -l list-highlight-styles -d "List highlighting styles"
complete -c pandoc -s D -l print-default-template -d "Format to print template for" -r -a "ansi asciidoc asciidoc_legacy asciidoctor bbcode bbcode_fluxbb bbcode_hubzilla bbcode_phpbb bbcode_steam bbcode_xenforo beamer biblatex bibtex chunkedhtml commonmark commonmark_x context csljson djot docbook docbook4 docbook5 docx dokuwiki dzslides epub epub2 epub3 fb2 fodt gfm haddock html html4 html5 icml ipynb jats jats_archiving jats_articleauthoring jats_publishing jira json latex man markdown markdown_github markdown_mmd markdown_phpextra markdown_strict markua mediawiki ms muse native odt opendocument opml org pdf plain pptx revealjs rst rtf s5 slideous slidy t2t tei texinfo textile typst vimdoc xml xwiki zimwiki"
complete -c pandoc -l print-default-data-file -d "Data file to print" -r -a "MANUAL.txt abbreviations creole.lua default.csl docbook-entities.txt docx/[Content_Types].xml docx/_rels/.rels docx/docProps/app.xml docx/docProps/core.xml docx/docProps/custom.xml docx/word/_rels/document.xml.rels docx/word/_rels/footnotes.xml.rels docx/word/comments.xml docx/word/document.xml docx/word/fontTable.xml docx/word/footnotes.xml docx/word/numbering.xml docx/word/settings.xml docx/word/styles.xml docx/word/theme/theme1.xml docx/word/webSettings.xml dzslides/template.html epub.css init.lua odt/META-INF/manifest.xml odt/content.xml odt/manifest.rdf odt/meta.xml odt/mimetype odt/styles.xml pptx/[Content_Types].xml pptx/_rels/.rels pptx/docProps/app.xml pptx/docProps/core.xml pptx/ppt/_rels/presentation.xml.rels pptx/ppt/notesMasters/_rels/notesMaster1.xml.rels pptx/ppt/notesMasters/notesMaster1.xml pptx/ppt/notesSlides/_rels/notesSlide1.xml.rels pptx/ppt/notesSlides/_rels/notesSlide2.xml.rels pptx/ppt/notesSlides/notesSlide1.xml pptx/ppt/notesSlides/notesSlide2.xml pptx/ppt/presProps.xml pptx/ppt/presentation.xml pptx/ppt/slideLayouts/_rels/slideLayout1.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout10.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout11.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout2.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout3.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout4.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout5.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout6.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout7.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout8.xml.rels pptx/ppt/slideLayouts/_rels/slideLayout9.xml.rels pptx/ppt/slideLayouts/slideLayout1.xml pptx/ppt/slideLayouts/slideLayout10.xml pptx/ppt/slideLayouts/slideLayout11.xml pptx/ppt/slideLayouts/slideLayout2.xml pptx/ppt/slideLayouts/slideLayout3.xml pptx/ppt/slideLayouts/slideLayout4.xml pptx/ppt/slideLayouts/slideLayout5.xml pptx/ppt/slideLayouts/slideLayout6.xml pptx/ppt/slideLayouts/slideLayout7.xml pptx/ppt/slideLayouts/slideLayout8.xml pptx/ppt/slideLayouts/slideLayout9.xml pptx/ppt/slideMasters/_rels/slideMaster1.xml.rels pptx/ppt/slideMasters/slideMaster1.xml pptx/ppt/slides/_rels/slide1.xml.rels pptx/ppt/slides/_rels/slide2.xml.rels pptx/ppt/slides/_rels/slide3.xml.rels pptx/ppt/slides/_rels/slide4.xml.rels pptx/ppt/slides/slide1.xml pptx/ppt/slides/slide2.xml pptx/ppt/slides/slide3.xml pptx/ppt/slides/slide4.xml pptx/ppt/tableStyles.xml pptx/ppt/theme/theme1.xml pptx/ppt/theme/theme2.xml pptx/ppt/viewProps.xml reference.docx reference.odt reference.pptx templates/affiliations.jats templates/after-header-includes.latex templates/article.jats_publishing templates/common.latex templates/default.ansi templates/default.asciidoc templates/default.bbcode templates/default.beamer templates/default.biblatex templates/default.bibtex templates/default.chunkedhtml templates/default.commonmark templates/default.context templates/default.djot templates/default.docbook4 templates/default.docbook5 templates/default.dokuwiki templates/default.dzslides templates/default.epub2 templates/default.epub3 templates/default.haddock templates/default.html4 templates/default.html5 templates/default.icml templates/default.jats_archiving templates/default.jats_articleauthoring templates/default.jats_publishing templates/default.jira templates/default.latex templates/default.man templates/default.markdown templates/default.markua templates/default.mediawiki templates/default.ms templates/default.muse templates/default.opendocument templates/default.openxml templates/default.opml templates/default.org templates/default.plain templates/default.revealjs templates/default.rst templates/default.rtf templates/default.s5 templates/default.slideous templates/default.slidy templates/default.t2t templates/default.tei templates/default.texinfo templates/default.textile templates/default.typst templates/default.vimdoc templates/default.xwiki templates/default.zimwiki templates/document-metadata.latex templates/font-settings.latex templates/fonts.latex templates/hypersetup.latex templates/passoptions.latex templates/styles.citations.html templates/styles.html templates/template.typst translations/af.yaml translations/alt.yaml translations/am.yaml translations/ar.yaml translations/as.yaml translations/ast.yaml translations/az.yaml translations/be.yaml translations/bg.yaml translations/bn.yaml translations/bo.yaml translations/br.yaml translations/bs.yaml translations/bua.yaml translations/ca.yaml translations/ckb-Arab.yaml translations/ckb-Latn.yaml translations/cs.yaml translations/cu.yaml translations/cy.yaml translations/cz.yaml translations/da.yaml translations/de.yaml translations/dsb.yaml translations/el.yaml translations/en.yaml translations/eo.yaml translations/es-ES.yaml translations/es-MX.yaml translations/es.yaml translations/et.yaml translations/eu.yaml translations/fa.yaml translations/fi.yaml translations/fil.yaml translations/fr.yaml translations/fur.yaml translations/ga.yaml translations/gd.yaml translations/gl.yaml translations/grc.yaml translations/gu.yaml translations/ha.yaml translations/he.yaml translations/hi.yaml translations/hr.yaml translations/hsb.yaml translations/hu.yaml translations/hy.yaml translations/ia.yaml translations/id.yaml translations/is.yaml translations/it.yaml translations/ja.yaml translations/ka.yaml translations/km.yaml translations/kmr-Arab.yaml translations/kmr-Latn.yaml translations/kn.yaml translations/ko.yaml translations/la.yaml translations/lb.yaml translations/lo.yaml translations/lt.yaml translations/lv.yaml translations/mk.yaml translations/ml.yaml translations/mn.yaml translations/mr.yaml translations/ms.yaml translations/nb.yaml translations/nko.yaml translations/nl.yaml translations/nn.yaml translations/no.yaml translations/oc.yaml translations/or.yaml translations/pa.yaml translations/pl.yaml translations/pms.yaml translations/pt-BR.yaml translations/pt-PT.yaml translations/pt.yaml translations/rm.yaml translations/ro.yaml translations/ru.yaml translations/se.yaml translations/si.yaml translations/sk.yaml translations/sl.yaml translations/sq.yaml translations/sr-Cyrl.yaml translations/sr-Latn.yaml translations/sr.yaml translations/sv.yaml translations/ta.yaml translations/te.yaml translations/th.yaml translations/tk.yaml translations/tr.yaml translations/ua.yaml translations/ug.yaml translations/uk.yaml translations/ur.yaml translations/vi.yaml translations/zh-Hans.yaml translations/zh-Hant.yaml"
complete -c pandoc -l print-highlight-style -d "Highlighting style" -r -a "pygments tango espresso zenburn kate monochrome breezedark haddock"
complete -c pandoc -s v -l version -d "Print version"
complete -c pandoc -s h -l help -d "Show help"

