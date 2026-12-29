#import "template.typ": resume, section, entry

#show: resume.with(
  name: "Brandon Howe",
  contact-lines: (
    (
      link("https://brandonhowe.me")[brandonhowe.me],
      [973-462-9049],
      link("mailto:brandon.howe006@gmail.com")[brandon.howe006\@gmail.com],
      link("https://www.linkedin.com/in/brandon-howe-njit/")[linkedin.com/in/brandon-howe-njit],
    ),
  ),
)

#section("Education")[
  #block(below: 0.52em)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 0.2in,
      align: (left + bottom, right + bottom),
      text(weight: "bold")[New Jersey Institute of Technology],
      text(weight: "bold")[May 2028],
    )
  ]
  #block(below: 0.5em)[
    B.S. Computer Science & Applied Mathematics | GPA: 3.97/4.00 | Albert Dorman Honors College (*full-ride scholarship*)
  ]
  NCAA Division I Men’s Fencing Team
]

#section("Organizing")[
  #entry(
    link("https://njitaisafety.org")[NJIT AI Safety],
    "Aug 2026 – Present",
    subtitle: "Founder & President",
    [
      - Founded the group and manage two co-organizers; ran campus-wide outreach through mailing lists, tabling, and faculty coordination to attract *60+ fellowship applicants*.
      - Accepted *29 fellows* for intro and technical fellowships, building a core group of six and advising members on AI safety.
      - Partnered with student orgs to host five seminars and an _AI in Context_ screening (\~20 attendees each).
    ],
  )

  #entry(
    "NJIT Fencing Club",
    "Jan 2026 – Present",
    subtitle: "Co-Founder & Treasurer",
    [
      - Co-founded and grew the NJIT Fencing Club to over *100 unique members* in the first year, with a core group of over 10 members attending practices twice a week.
      - Designed lesson plans, developed other coaches to lead practices, and managed club finances and equipment.
    ],
  )

  #entry(
    link("https://brandonhowe.me/sig-math")[SIG Math],
    "Sep – Dec 2025",
    subtitle: "Organizer & Presenter",
    [
      - Delivered *10 original talks* to over 20 members on topics bridging math and CS, including homological algebra, algebraic data types, SIMD optimization, and tropical algebra.
    ],
  )
]

#section("Research")[
  #entry(
    link("https://sparai.org/projects/f26/recRBrhGLoSZtc7I2/")[SPAR],
    "Sep 2026 – Present",
    subtitle: "Research Fellow · Mentor: Samuel Ratnam (Mindscapes)",
    [
      - Proposed and led a solo study investigating whether off-policy training drives emergent misalignment. On-policy training reduced misalignment by up to 8× early in training but did not prevent its eventual onset.
      - Found evidence that on-policy and off-policy training converge onto the same late-layer misalignment direction in activation space while taking nearly orthogonal paths in LoRA weight space.
      - Building model organisms to study update-aware reasoning and gradient hacking as part of the SPAR extension.
    ],
  )

  #entry(
    link("https://www.sentientfutures.ai/incubator/mentors/26b/recJju4Fts8DUm5H3/")[SentientFutures],
    "Aug – Dec 2026",
    subtitle: "Research Fellow · Mentor: Jasmine Brazilek (CaML)",
    [
      - Built the PyTorch mid-training pipeline and ran training experiments for a study on how AI agents weigh animal welfare (second author on a forthcoming LessWrong post).
      - Found a say–do gap in value training with implications for designing model constitutions: arguments for animal welfare shifted models’ stated recommendations more strongly, while behavioral demonstrations shifted agents’ actual actions more strongly.
    ],
  )

  #entry(
    link("https://brandonhowe.me/blog/litmusvalues-replication")[Stated vs. Revealed Value Preferences in LLMs],
    "Apr 2026",
    subtitle: "Independent Research",
    [
      - Replicated and extended LitmusValues, finding a substantial gap between LLMs’ stated and revealed values in safety scenarios, though smaller than in older models.
      - Found that system prompts roughly halved the gap without meaningfully changing how models resolved value conflicts.
    ],
  )
]

#section("Experience")[
  #entry(
    link("https://tbtfencing.com")[Touch by Touch],
    "Mar 2021 – Present",
    subtitle: "Lead Developer",
    [
      - Built, pitched, and maintain the official scorekeeping platform for NJ high school fencing (*100% statewide adoption*), scaling to *130+ high schools* across six states, several NCAA programs, and *4,000+ active fencers*.
      - Own the product end to end for *\~5,000 monthly active users* and 340+ coaches in season, working directly with league organizers and tournament staff to onboard schools and triage issues.
    ],
  )

  #entry(
    "Mechanical Solutions, Inc.",
    "May 2022 – Present",
    subtitle: "Software Intern",
    [
      - Designed and built the iOS app for VibVue, MSI’s flagship industrial vibration-diagnostics product.
      - Contributed to nearly all MSI software products (C\#/WPF), shipping real-time analysis, shaft inspection, and core features.
      - Sped up FFT-related signal-processing routines by *nearly 10×* using SIMD and memory-pipeline optimizations.
    ],
  )
]
