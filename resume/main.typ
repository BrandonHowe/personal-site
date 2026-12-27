#import "template.typ": resume, section, entry

#show: resume.with(
  name: "Brandon Howe",
  contact-lines: (
    (
      [Newark, NJ (Open to relocation)],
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
    B.S. Computer Science & Applied Mathematics | GPA: 3.97/4.00 | Albert Dorman Honors College (full-ride scholarship)
  ]
  Division I Men’s Fencing Team
]

#section("Organizing")[
  #entry(
    link("https://njitaisafety.org")[NJIT AI Safety],
    "Aug 2026 – Present",
    subtitle: "Founder & President",
    [
      - Founded the group and manage two co-organizers; ran campus-wide outreach through mailing lists, tabling, and faculty coordination to attract *60+ fellowship applicants*.
      - Ran five intro and technical fellowship cohorts for *29 accepted fellows*, building a core group of six with several now pursuing AI safety research.
      - Partnered with student orgs to host five seminars and an _AI in Context_ screening (20+ attendees each).
    ],
  )

  #entry(
    "NJIT Fencing Club",
    "Jan 2026 – Present",
    subtitle: "Co-Founder & Treasurer",
    [
      - Co-founded and grew the NJIT Fencing Club to over *100 unique members* in the first year, with a core group of over 10 members coming to practices twice a week.
      - Designed lesson plans, developed other coaches to help lead practices, and managed club finances and equipment purchasing.
    ],
  )
]

#section("Research")[
  #entry(
    link("https://sparai.org/projects/f26/recRBrhGLoSZtc7I2/")[SPAR (Supervised Program for Alignment Research)],
    "Sep 2026 – Present",
    subtitle: "Research Fellow · Mentor: Samuel Ratnam (Mindscapes)",
    [
      - Proposed, designed, and ran a solo study of emergent misalignment; found that on-policy training techniques delayed its onset compared to off-policy ones.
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
      - Found a say–do gap in value training: arguments for animal welfare shifted models’ stated recommendations more strongly, while behavioral demonstrations shifted agents’ actual actions more strongly.
    ],
  )

  #entry(
    link("https://brandonhowe.me/blog/litmusvalues-replication")[Stated vs. Revealed Value Preferences in LLMs],
    "Apr 2026",
    subtitle: "Independent Research",
    [
      - Measured stated vs. revealed value preferences on four GPT and Claude models across 3,000 safety dilemmas (replicating LitmusValues); models stated different priorities but made nearly identical choices.
      - Found that system-prompt steering shifted what models claimed to value without meaningfully changing their decisions.
    ],
  )
]

#section("Experience")[
  #entry(
    link("https://tbtfencing.com")[Touch by Touch],
    "Mar 2021 – Present",
    subtitle: "Lead Developer",
    [
      - Built, pitched, and maintain the official scorekeeping platform for New Jersey high school fencing — *100% adoption* across the state (*50+ schools*), plus strong adoption across *NY, CT, MA, IL, and PA* and several *NCAA* programs.
      - Own the product end to end for *thousands of monthly active users* in season, working directly with league organizers, coaches, and tournament staff to onboard schools and triage issues.
    ],
  )

  #entry(
    "Mechanical Solutions, Inc.",
    "May 2022 – Present",
    subtitle: "Software Intern",
    [
      - Ported VibVue, MSI’s flagship product, to an iOS app and shipped C\#/WPF features including real-time analysis and shaft inspection.
      - Sped up FFT-related signal-processing routines by *nearly 10×* using *SIMD* and memory-pipeline optimizations.
    ],
  )
]
