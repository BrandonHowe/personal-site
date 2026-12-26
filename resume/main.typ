#let navy = rgb("#303b4d")
#let teal = rgb("#29757e")
#let ink = rgb("#17191c")
#let mentor-color = rgb("#434954")
#let header-dim = rgb("#c3c9d3")

// ---------------------------------------------------------------- page setup
#set page(paper: "us-letter", margin: 0in, fill: white)
#set text(font: "Libertinus Serif", size: 10.2pt, fill: ink)
#set par(leading: 0.65em, spacing: 0.65em, justify: false)

#let external-link-icon = text(
  size: 0.66em,
  fill: teal,
)[↗]

#let icon-link(url, body) = link(url, box[
  #body#h(0.37em)#text(baseline: -0.08em)[#external-link-icon]
])

#set list(
  marker: text(fill: teal, size: 0.85em)[•],
  indent: 0.15em,
  body-indent: 0.55em,
  tight: false,
  spacing: 0.88em,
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
  // Keep dates and mentors with the title in the PDF reading order.
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.22in,
    align: (left + bottom, right + bottom),
    {
      text(size: 11.2pt, weight: "bold")[#title]
      if mentor != none {
        h(0.45em)
        text(size: 9.8pt, fill: mentor-color)[·#h(0.45em)Mentor: #mentor]
      }
    },
    text(size: 9.6pt, fill: teal)[#date],
  )
  #v(0.85em, weak: true)
  #body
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
#let header-link(url, body) = link(url, box[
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
      #text(size: 12pt, fill: header-dim)[AI Safety Research + Organizing]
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
    - Proposed, designed, and ran a solo study of emergent misalignment across four language models. On-policy self-distillation delayed its onset compared with off-policy supervised fine-tuning.
    - Found evidence that on-policy and off-policy training converge onto the same late-layer misalignment direction in activation space despite taking nearly orthogonal paths in LoRA weight space.
    - Developing model organisms to study update-aware reasoning and gradient hacking as part of the SPAR extension.
  ], mentor: "Samuel Ratnam, Mindscapes")

  #entry(icon-link("https://www.sentientfutures.ai/incubator/mentors/26b/recJju4Fts8DUm5H3/", [Research Fellow - SentientFutures]), "August - December 2026", [
    - Designed and built the PyTorch mid-training pipeline for a study on how AI agents weigh animal welfare. Second author on the forthcoming LessWrong post.
    - Found a say–do gap in value training: datasets containing arguments for animal welfare had a stronger effect on models’ recommendations, while demonstrations had a stronger effect on agents’ actions.
  ], mentor: "Jasmine Brazilek, CaML")

  #entry(icon-link("https://brandonhowe.me/blog/litmusvalues-replication", [Stated vs. Revealed Value Preferences in LLMs]), "April 2026", [
    - Replicated LitmusValues on four GPT and Claude models. Their stated rankings of 16 values differed, but their choices across 3,000 dilemmas revealed nearly identical preferences.
    - Extended the study by testing whether system prompts could steer those preferences. Prompts shifted models’ stated priorities but had little effect on their choices.
  ])

  #section("Organizing")

  #entry(icon-link("https://njitaisafety.org", [Founder and President - NJIT AI Safety]), "August 2026 - Present", [
    - Ran introductory and advanced fellowships for 25+ fellows in the group’s first semester.
    - Set the group’s strategy and budget, secured funding, and automated recurring club operations.
    - Reached hundreds of students through outreach, held public seminars, and met one-on-one with members to help them get involved in AI safety.
  ])

  #section("Work History")

  #entry("Software Intern - Mechanical Solutions, Inc.", "May 2022 - Present", [
    - Designed and built the iOS app for MSI’s flagship product. Sped up FFT and related signal-processing functions by nearly 10× using SIMD and memory-pipeline optimizations.
  ])

  #entry(icon-link("https://tbtfencing.com", [Lead Developer - Touch by Touch]), "March 2021 - Present", [
    - Built the official scorekeeping platform for New Jersey’s high school fencing league, serving 50+ schools, several NCAA programs, and thousands of fencers.
  ])

  #section("Education")

  #entry("B.S. in CS & Applied Mathematics, New Jersey Institute of Technology", "May 2028", [
    - 4.0 GPA, with a full-ride scholarship for all four years as part of the Albert Dorman Honors College.
    - Division I athlete on the men's fencing team.
  ])

  #entry(icon-link("https://learn.arena.education/", [ARENA]), "March - May 2026", [
    - Self-studied the curriculum, implementing transformers from scratch and completing interpretability, RL, and eval exercises.
  ])
]
