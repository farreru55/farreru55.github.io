#set page(
  paper: "a4",
  margin: (x: 1.5cm, y: 1.5cm),
)

#set text(
  font: "Inter 18pt",
  size: 9.5pt,
  fill: rgb("#111111"),
)

#set par(justify: true, leading: 0.55em)
#set list(indent: 1em)

// Custom Section Header
#let cv-section(title) = {
  v(8pt)
  text(weight: "bold", size: 11pt)[#upper(title)]
  v(-4pt)
  line(length: 100%, stroke: 0.5pt + luma(150))
  v(2pt)
}

// Custom Entry Header
#let entry(title, right-text, sub-title, sub-right-text: "") = {
  v(2pt)
  grid(
    columns: (1fr, auto),
    text(weight: "bold")[#title], text(weight: "medium")[#right-text],
  )
  if sub-title != "" {
    v(-4pt)
    grid(
      columns: (1fr, auto),
      text(style: "normal", fill: rgb("#333333"))[#sub-title], text(weight: "bold")[#sub-right-text],
    )
  }
  v(-1pt)
}

// --- HEADER ---
#grid(
  columns: (1fr, auto, 1fr),
  [],
  align(center)[
    #text(size: 20pt, weight: "bold")[Farrel Endra Asrory] \
    #v(2pt)
    Information Systems Student | Developer \
    #v(2pt)
    +62 857-4880-7212 | #link("mailto:farrelendra15@gmail.com")[farrelendra15\@gmail.com] | #link("https://farreru55.github.io")[farreru55.github.io]  \  Mojokerto, East
    Java, Indonesia
  ],
  align(right)[
    #box(clip: true, radius: 50%, image("../img/farreru-compress.png", width: 2.5cm))
  ],
)

// --- SUMMARY ---
#cv-section("Summary")
Information Systems student at Universitas Dinamika with a focus on modern web architectures and Linux-based system administration. Currently Chairperson of the Student Association (HMSI 2026), leading R&D initiatives and academic projects to enhance competence of Information Systems Students. Seeking opportunities in fullstack development and IT system administration.

// --- EXPERIENCE ---
#cv-section("Experience")
#entry("Computer & Laptop Technician", "07/2023 – 12/2023", "MEDIATAMA KOMPUTER - INTERNSHIP")
- Diagnosed and repaired 15+ devices per month (PC, laptops, printers) with average turnaround under 3 days.
- Assisted in network cabling and hardware installations for small business clients.
- Documented repair logs and communicated service updates directly to customers.

// --- EDUCATION ---
#cv-section("Education")
#entry(
  "Bachelor of Information Systems",
  "08/2024 – Present",
  [UNIVERSITAS DINAMIKA - UNIVERSITY | #text(weight: "semibold", style: "normal", fill: rgb("#111111"))[GPA: 4.00/4.00]],
)
- Maintaining a perfect academic record (4.00 GPA) while technical projects and leadership roles.
- Relevant coursework: Software Engineering, Database Systems, Network Security.

#entry("Computer & Network Engineering", "07/2021 – 05/2024", "SMK TAMANSISWA MOJOKERTO - VOCATIONAL SCHOOL")
- Ranked top 15 of 55+ participants in the provincial IT Network System Administration competition.
- Active member of IT & Networking Club, hands-on practice in network configuration and computer assembly.

// --- LEADERSHIP & ORGANIZATIONS ---
#cv-section("Organizations")
#entry("Chairperson", "01/2026 – Present", "HIMA S1 SISTEM INFORMASI (HMSI) - UNIVERSITAS DINAMIKA")
- Directing organizational strategic planning and supervising 25+ members across internal divisions.
- Designing and managing programs to enhance student competence in Information Systems.

#entry("R&D Staff", "01/2025 – Present", "GERAKAN PEDULI SOSIAL - UNIVERSITAS DINAMIKA")
- Going into the field to research what the community needs and working with the team to run social programs that fix local issues.

#entry("R&D Staff", "01/2025 – 12/2025", "HIMA S1 SISTEM INFORMASI (HMSI)")
- Contributed to the development of research programs and assisted in organizing events for Information Systems students.

#entry("Advisory Staff", "01/2025 – 12/2025", "MIGHTY ENGLISH COMMUNITY")
- Providing suggestions and feedback to the committee for community development.

// --- SKILLS ---
#cv-section("Skills")
#grid(
  row-gutter: 8pt,
  [*Frontend:* HTML5, CSS3, JavaScript, jQuery, Bootstrap, TailwindCSS],
  [*Backend:* Laravel, PHP],
  [*Mobile:* Flutter, Android Java],
  [*Database:* MySQL, PostgreSQL, SQLite, Firebase],
  [*Programming & Scripting:* Python, Bash, Java],
  [*Tools:* Git & GitHub, VS Code, Android Studio, Figma, Microsoft Office],
  [*Server & DevOps:* Linux, Docker (containerization & deployment), Advanced server configuration],
)

// --- LANGUAGES ---
#cv-section("Languages")
*Indonesian:* Native \ #v(0.1pt)
*English:* Conversational
