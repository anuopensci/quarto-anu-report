#show: anu-report.with(
$if(title)$
  title: [$title$],
$endif$
$if(subtitle)$
  subtitle: [$subtitle$],
$endif$
$if(by-author)$
  authors: (
$for(by-author)$
    (
      name: [$it.name.literal$],
$if(it.email)$
      email: [$it.email$],
$endif$
$if(it.url)$
      url: [$it.url$],
$endif$
$if(it.orcid)$
      orcid: [$it.orcid$],
$endif$
      affiliations: (
$for(it.affiliations)$
        (
$if(it.department)$
          department: [$it.department$],
$endif$
$if(it.name)$
          name: [$it.name$],
$endif$
        ),
$endfor$
      ),
    ),
$endfor$
  ),
  authors-title: [$labels.authors$],
$endif$
$if(date)$
  date: [$date$],
  date-title: [$labels.published$],
$endif$
$if(date-modified)$
  date-modified: [$date-modified$],
$endif$
$if(categories)$
  categories: ($for(categories)$[$it$], $endfor$),
$endif$
$if(hide-description)$
$elseif(description)$
  description: [$description$],
$endif$
$if(hide-summary)$
$elseif(summary)$
  summary: [$summary$],
  summary-title: [$summary-title$],
$endif$
$if(keywords)$
  keywords: ($for(keywords)$[$it$], $endfor$),
  keywords-title: [$labels.keywords$],
$endif$
$if(cover)$
  cover: "$cover$",
$endif$
$if(title-bg-image)$
  title-bg-image: "$title-bg-image$",
$endif$
$if(bg-image)$
  bg-image: "$bg-image$",
$endif$
$if(watermark)$
  watermark: [$watermark$],
$endif$
$if(papersize)$
  paper: "$papersize$",
$endif$
$if(margin)$
  margin: ($for(margin/pairs)$$margin.key$: $margin.value$, $endfor$),
$endif$
$if(titlepage-margin)$
  titlepage-margin: ($for(titlepage-margin/pairs)$$titlepage-margin.key$: $titlepage-margin.value$, $endfor$),
$endif$
$if(mainfont)$
  font: ($for(mainfont)$"$it$", $endfor$),
$endif$
$if(fontsize)$
  fontsize: $fontsize$,
$endif$
$if(lang)$
  lang: "$lang$",
$endif$
$if(region)$
  region: "$region$",
$endif$
$if(section-numbering)$
  section-numbering: "$section-numbering$",
$endif$
$if(toc)$
  toc: true,
$endif$
$if(toc-title)$
  toc-title: [$toc-title$],
$endif$
$if(toc-depth)$
  toc-depth: $toc-depth$,
$endif$
)
