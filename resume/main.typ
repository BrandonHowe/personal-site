#let navy = rgb("#303b4d")
#let teal = rgb("#3d969f")
#let ink = rgb("#17191c")
#let header-dim = rgb("#c3c9d3")

// ---------------------------------------------------------------- page setup
#set page(paper: "us-letter", margin: 0in, fill: white)
#set text(font: "Libertinus Serif", size: 9.8pt, fill: ink)
#set par(leading: 0.65em, spacing: 0.65em, justify: false)
#show link: it => it

#let external-link-icon = text(
  size: 0.66em,
  fill: teal,
)[↗]

#let icon-link(url, body) = link(url)[
  #body
  #box(width: 0pt)[
    #move(dx: 0.12em, dy: -0.08em)[
      #external-link-icon
    ]
  ]
]

#set list(
  marker: text(fill: teal, size: 0.85em)[•],
  indent: 0.15em,
  body-indent: 0.55em,
  spacing: 0.62em,
)

// ---------------------------------------------------------------- components
#let section(title) = block(above: 1.7em, below: 0.55em, breakable: false)[
  #text(size: 13.5pt, weight: "bold", fill: teal, tracking: 0.15pt)[#title]
]

#let entry(title, date, body, mentor: none) = block(
  breakable: false,
  above: 1.3em,
  below: 0em,
)[
  // Keep dates flush right and give the description the remaining width.
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.22in,
    align: (left + top, right + top),
    [
      // Slightly wider than the 0.62em spacing between bullets, so a title reads
      // as separated from the list it introduces. Each 0.1em here costs ~8pt
      // across all eight entries, so this is close to the page's limit.
      #block(below: 0.72em)[#text(size: 11.2pt, weight: "bold")[#title]]
      #body
    ],
    {
      text(size: 9.4pt, fill: teal)[#date]
      if mentor != none {
        linebreak()
        text(size: 8.8pt, fill: rgb("#5f6570"))[Mentor: #mentor]
      }
    },
  )
]

// -------------------------------------------------------------------- header
// Font Awesome Free 6 marks (CC BY 4.0), recolored white for the navy header.
// Each sits in a fixed square so the icons read as one optical size despite
// their differing aspect ratios, and the labels beside them all align.
#let hicon(name) = box(
  width: 0.105in,
  height: 0.105in,
  image("icons/" + name + ".svg", width: 100%, height: 100%, fit: "contain"),
)

// Header links: underlined, with the same link icon the body uses, sized to
// the contact text. Boxed so the label and its icon never split across
// lines; column widths below are measured to fit the longest (the email).
#let header-link(url, body) = box(link(url)[
  #underline(offset: 1.6pt, stroke: 0.4pt + white)[#body]#h(0.28em)#box(
    baseline: -0.02em,
    text(size: 0.62em, fill: header-dim)[↗],
  )
])

#let contact-col(..rows) = grid(
  columns: (0.105in, 1fr),
  column-gutter: 0.085in,
  row-gutter: 0.85em,
  align: (center + horizon, left + horizon),
  ..rows.pos().map(r => (hicon(r.at(0)), text(size: 9.8pt)[#r.at(1)])).flatten()
)

#block(width: 100%, fill: navy, inset: (x: 0.52in, top: 0.36in, bottom: 0.36in))[
  #set text(fill: white)
  #grid(
    // Leave room for the name and keep the contact labels on one line.
    columns: (2.75in, 2.05in, 1fr),
    column-gutter: 0.2in,
    align: (left + horizon, left + horizon, left + horizon),
    [
      #block(below: 1.05em)[#text(size: 27pt)[Brandon Howe]]
      #text(size: 12pt, fill: header-dim)[AI Safety | CS + Math Student]
    ],
    contact-col(
      ("phone", [973-462-9049]),
      ("location-dot", [Newark, NJ]),
      ("envelope", header-link("mailto:brandon.howe006@gmail.com")[brandon.howe006\@gmail.com]),
    ),
    contact-col(
      ("globe", header-link("https://brandonhowe.me")[brandonhowe.me]),
      ("github", header-link("https://github.com/BrandonHowe")[BrandonHowe]),
      ("linkedin", header-link("https://www.linkedin.com/in/brandon-howe-njit/")[brandon-howe-njit]),
    ),
  )
]

// ---------------------------------------------------------------------- body
#pad(left: 0.52in, right: 0.52in, top: 0.3in, bottom: 0.4in)[
  #section("Research")

  #entry(icon-link("https://sparai.org/projects/f26/recRBrhGLoSZtc7I2/", [Research Fellow - SPAR]), "September 2026 - Present", [
    - Scoped and led an independent project to test whether inoculation prompting could reduce emergent misalignment without knowing the harmful behavior in advance.
    - Designed fine-tuning experiments on Qwen models to test several approaches, including generic inoculation prompts and self-inoculation inspired by gradient hacking.
  ], mentor: "Samuel Ratnam")

  #entry(icon-link("https://www.sentientfutures.ai/incubator/mentors/26b/recJju4Fts8DUm5H3/", [Research Fellow - SentientFutures]), "August - November 2026", [
    - Second author on a manuscript about nonhuman welfare consideration in AI agents. Built the mid-training pipeline and ran experiments with Qwen3-8B-Base.
    - Found that training on arguments for animal welfare reliably shifted what models said they’d do, while examples of agents protecting animals reliably shifted how they acted agentically in a driving simulation.
  ], mentor: "Jasmine Brazilek, CaML")

  #entry(icon-link("https://brandonhowe.me/blog/litmusvalues-replication", [Stated vs. Revealed Value Preferences in LLMs]), "April 2026", [
    - Replicated and extended the LitmusValues evaluation across four frontier models, comparing stated rankings of 16 values with preferences revealed through 3,000 AIRiskDilemmas.
    - Found that stated value rankings varied across GPT and Claude models, while their revealed rankings were nearly identical.
  ])

  #section("Organizing")

  #entry(icon-link("https://njitaisafety.org", [Founder and President - NJIT AI Safety]), "August 2026 - Present", [
    - Ran introductory and advanced fellowships for 25+ fellows in the group’s first semester.
    - Set the group’s strategy and budget, secured funding, and automated recurring club operations.
    - Reached hundreds of students through outreach, held public seminars, and met one-on-one with members to help them get involved in AI safety.
  ])

  #section("Work History")

  #entry("Software Intern - Mechanical Solutions, Inc.", "May 2022 - Present", [
    - Developed and shipped C\#/WPF features for user-facing products, including live analysis and shaft inspection, and ported the flagship product to iOS.
    - Optimized key analysis functions, making them nearly 10× faster.
  ])

  #entry(icon-link("https://tbtfencing.com", [Lead Developer - Touch by Touch]), "March 2021 - Present", [
    - Adopted as the official scorekeeping platform of New Jersey's high school fencing league, serving 50+ schools, several NCAA university programs, and thousands of fencers.
    - Built and maintained real-time scoring, roster management, and rankings systems across React, Flutter, and TypeScript clients.
  ])

  #section("Education")

  #entry("B.S. in CS & Applied Mathematics, New Jersey Institute of Technology", "May 2028", [
    - 4.0 GPA, with a full-ride scholarship for all four years as part of the Albert Dorman Honors College.
    - Division I athlete on the men's fencing team.
  ])

  #entry(icon-link("https://learn.arena.education/", [ARENA]), "March - May 2026", [
    - Implemented transformers from scratch and completed interpretability, RL, and eval exercises.
  ])
]
