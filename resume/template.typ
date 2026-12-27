// Shared resume layout modeled on Trey Hunner's resume.cls + EB Garamond.

#let resume(
  name: "",
  contact-lines: (),
  body,
) = {
  set document(title: name + " — Resume", author: name)
  set page(
    paper: "us-letter",
    margin: (top: 0.5in, bottom: 0.45in, left: 0.6in, right: 0.6in),
    fill: white,
  )
  set text(
    font: "EB Garamond",
    size: 10.6pt,
    fill: black,
    ligatures: true,
  )
  set par(leading: 0.56em, spacing: 0.42em, justify: false)

  set list(
    marker: text(size: 0.78em, baseline: -0.05em)[◦],
    indent: 0em,
    body-indent: 0.52em,
    tight: true,
    spacing: 0.42em,
  )

  // Header: centered bold name + diamond-separated contact lines.
  align(center)[
    #block(below: 1.0em)[
      #text(size: 22pt, weight: "bold")[#name]
    ]
    #for line-items in contact-lines {
      block(above: 0em, below: 0.55em)[
        #set text(size: 10.2pt)
        #line-items.join([#h(0.55em)#text(size: 0.78em, baseline: -0.05em)[◇]#h(0.55em)])
      ]
    }
  ]

  v(0.7em)
  body
}

#let section(title, body) = block(above: 1.0em, below: 0em)[
  #block(breakable: false, below: 0.55em)[
    #block(below: 0.35em)[
      #text(size: 10.6pt, weight: "bold", tracking: 0.3pt)[#upper(title)]
    ]
    #line(length: 100%, stroke: 0.45pt + black)
  ]
  #pad(left: 1.5em)[#body]
]

#let entry(
  title,
  date,
  body,
  subtitle: none,
  location: none,
) = block(breakable: false, above: 0em, below: 0.72em)[
  #block(below: 0.42em)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 0.2in,
      align: (left + bottom, right + bottom),
      text(weight: "bold")[#title],
      date,
    )
  ]
  #if subtitle != none or location != none {
    block(below: 0.4em)[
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
