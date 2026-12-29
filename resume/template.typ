// Shared resume layout modeled on Trey Hunner's resume.cls + EB Garamond.

#let resume(
  name: "",
  contact-lines: (),
  body,
) = {
  set document(title: name + " — Resume", author: name)
  set page(
    paper: "us-letter",
    margin: (top: 0.44in, bottom: 0.40in, left: 0.58in, right: 0.58in),
    fill: white,
  )
  set text(
    font: "EB Garamond",
    size: 10.4pt,
    fill: black,
    ligatures: true,
  )
  set par(leading: 0.54em, spacing: 0.38em, justify: false)

  show link: it => {
    let styled = underline(offset: 1.8pt, stroke: 0.45pt + luma(110), evade: true)[#it]
    if type(it.dest) == str and it.dest.starts-with("http") {
      box[#styled#h(0.18em)#text(size: 0.7em, weight: "regular", style: "normal", fill: luma(95), baseline: -0.08em)[↗]]
    } else {
      styled
    }
  }

  set list(
    marker: text(size: 0.78em, baseline: -0.05em)[◦],
    indent: 0em,
    body-indent: 0.52em,
    tight: true,
    spacing: 0.36em,
  )

  // Header: centered bold name + diamond-separated contact lines.
  align(center)[
    #block(below: 0.85em)[
      #text(size: 21pt, weight: "bold")[#name]
    ]
    #for line-items in contact-lines {
      block(above: 0em, below: 0.45em)[
        #set text(size: 10pt)
        #line-items.join([#h(0.55em)#text(size: 0.78em, baseline: -0.05em)[◇]#h(0.55em)])
      ]
    }
  ]

  v(0.55em)
  body
}

#let section(title, body) = block(above: 0.82em, below: 0em)[
  #block(breakable: false, below: 0.45em)[
    #block(below: 0.3em)[
      #text(size: 10.4pt, weight: "bold", tracking: 0.3pt)[#upper(title)]
    ]
    #line(length: 100%, stroke: 0.45pt + black)
  ]
  #pad(left: 1.4em)[#body]
]

#let entry(
  title,
  date,
  body,
  subtitle: none,
  location: none,
) = block(breakable: false, above: 0em, below: 0.56em)[
  #block(below: 0.34em)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 0.2in,
      align: (left + bottom, right + bottom),
      text(weight: "bold")[#title],
      date,
    )
  ]
  #if subtitle != none or location != none {
    block(below: 0.32em)[
      #grid(
        columns: (1fr, auto),
        column-gutter: 0.2in,
        align: (left + bottom, right + bottom),
        if subtitle != none { emph[#subtitle] } else { [] },
        if location != none { emph[#location] } else { [] },
      )
    ]
  }
  #body
]
