// Typst counterpart of header.tex, before-body.tex and _titlepage.tex

#let anu-gold = rgb("#BE830E")
#let anu-gold-tint = rgb("#F5EDDE")

#let anu-provider = [
  The Australian National University \
  #text(size: 0.82em)[TEQSA Provider ID: PRV12002 (Australian University) | CRICOS Provider Code: 00120C]
]

// Pandoc escapes markup characters in metadata (e.g. `\_extensions`). That is
// right for content, but has to be undone for file paths, which are strings.
#let anu-path(path) = path.replace("\\", "")

// The text of some content, for where Typst only accepts a string.
#let anu-plain-text(it) = {
  if type(it) == str { it }
  else if it.has("text") { anu-plain-text(it.text) }
  else if it.has("children") { it.children.map(anu-plain-text).join() }
  else if it.has("body") { anu-plain-text(it.body) }
  else if it.func() == smartquote { if it.at("double", default: true) { "\"" } else { "'" } }
  else { " " }
}

// These fonts are bundled with Quarto.
#let anu-icon(glyph, font: "Font Awesome 6 Free", fill: black) = {
  box(width: 1.5em, text(font: font, fill: fill, top-edge: 0.7em, glyph))
}

#let anu-author(author) = {
  let contact(icon, prefix, value) = {
    icon
    link(prefix + anu-plain-text(value), value)
  }
  let lines = (strong(author.name),)
  for affiliation in author.affiliations {
    if "department" in affiliation { lines.push(affiliation.department) }
    if "name" in affiliation { lines.push(emph(affiliation.name)) }
  }
  if "email" in author {
    lines.push(contact(anu-icon("\u{f0e0}"), "mailto:", author.email))
  }
  if "url" in author {
    lines.push(contact(anu-icon("\u{f0c1}", font: "Font Awesome 6 Free Solid"), "", author.url))
  }
  if "orcid" in author {
    lines.push(contact(
      anu-icon("\u{f8d2}", font: "Font Awesome 6 Brands", fill: rgb("#A6CE39")),
      "https://orcid.org/",
      author.orcid,
    ))
  }
  block(breakable: false, lines.join(linebreak()))
}

#let anu-report(
  title: none,
  subtitle: none,
  authors: (),
  authors-title: [Authors],
  date: none,
  date-modified: none,
  date-title: [Date],
  categories: (),
  description: none,
  summary: none,
  summary-title: [Executive Summary],
  keywords: (),
  keywords-title: [Keywords],
  cover: none,
  title-bg-image: none,
  bg-image: none,
  watermark: none,
  paper: "a4",
  margin: auto,
  titlepage-margin: auto,
  font: "Public Sans",
  fontsize: 11pt,
  lang: "en",
  region: "AU",
  section-numbering: none,
  toc: false,
  toc-title: auto,
  toc-depth: 3,
  doc,
) = {
  set document(
    title: title,
    author: authors.map(author => anu-plain-text(author.name)),
    keywords: keywords.map(anu-plain-text),
  )

  set page(
    paper: paper,
    margin: margin,
    numbering: "1",
    // Sized by the short edge so that the line stays put on landscape pages.
    background: if bg-image != none {
      place(top + left, layout(size => image(anu-path(bg-image), width: calc.min(..size.values()))))
    },
    foreground: if watermark != none {
      rotate(-45deg, text(size: 6em, fill: rgb(255, 0, 0, 30%), watermark))
    },
    footer: grid(
      columns: (1fr, auto),
      align: (left, right + horizon),
      anu-provider,
      context [Page #counter(page).display() of #counter(page).final().first()],
    ),
  )

  set text(font: font, size: fontsize, lang: lang, region: region)
  set par(justify: true, leading: 0.55em)
  set list(indent: 1em)
  set enum(indent: 1em)

  set heading(numbering: section-numbering)
  show heading: set text(weight: "semibold")
  show heading: set block(above: 1.8em, below: 1em)

  // Digits of equal width, so that columns of numbers line up.
  show table: set text(number-width: "tabular")

  // Let long tables run over pages.
  show figure.where(kind: "quarto-float-tbl"): set block(breakable: true)

  // Short captions are centred and long captions are justified.
  show figure.caption: it => block({
    set align(left)
    set par(justify: true)
    set text(size: 0.91em)
    if it.numbering != none [*#it.supplement #context it.counter.display(it.numbering)* ]
    it.body
  })

  show raw.where(block: true): set block(fill: rgb("#F1F3F5"))
  show <refs>: set par(hanging-indent: 1.5em)

  // Title page
  page(
    margin: titlepage-margin,
    numbering: none,
    footer: anu-provider,
    background: if title-bg-image != none {
      image(anu-path(title-bg-image), width: 100%, height: 100%)
    },
  )[
    #set par(justify: false)

    #block(below: 1.6em, text(size: 2.25em, weight: "semibold", title))

    #if subtitle != none {
      block(below: 1.6em, text(size: 1.6em, subtitle))
    }

    #for category in categories {
      box(
        stroke: 0.6pt + luma(50%),
        radius: 2pt,
        inset: 3pt,
        text(size: 0.73em, fill: luma(50%), upper(category)),
      )
      h(3pt, weak: true)
    }

    #description

    #let sections = ()
    #if authors.len() > 0 {
      let half = calc.ceil(authors.len() / 2)
      sections.push((authors-title, grid(
        columns: (1fr, 1fr),
        column-gutter: 1em,
        ..(authors.slice(0, half), authors.slice(half)).map(column => column.map(anu-author).join()),
      )))
    }
    #if date != none {
      sections.push((date-title, {
        date
        if date-modified != none [ _(Last modified: #date-modified)_]
      }))
    }
    #if summary != none {
      sections.push((summary-title, {
        set par(justify: true)
        summary
      }))
    }
    #if keywords.len() > 0 {
      sections.push((keywords-title, keywords.join[, ]))
    }
    #if sections.len() > 0 {
      block(width: 100%, fill: anu-gold-tint, radius: 3pt, inset: (x: 14pt, y: 10pt), {
        for (title, body) in sections {
          block(spacing: 1.2em, {
            text(fill: anu-gold, upper(title))
            block(above: 0.6em, body)
          })
        }
      })
    }

    #if cover != none {
      v(1fr)
      image(anu-path(cover), width: 4cm)
    }

    // The page after the title page, or after the contents, is page 1.
    #counter(page).update(0)
  ]

  if toc {
    page(numbering: none, footer: none)[
      #outline(title: toc-title, depth: toc-depth, indent: auto)
      #counter(page).update(0)
    ]
  }

  doc
}

#set table(inset: 6pt, stroke: none)
