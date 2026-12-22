== 索引

#block(width: 100%)[
#set par(first-line-indent: 0pt, justify: false, leading: 0.78em, spacing: 0.5em)
#set text(size: 9.2pt)
#context {
  let ms = query(metadata).filter(m => m.value.at("kind", default: none) == "idx")
  let d = (:)
  for m in ms {
    let t = m.value.term
    let p = m.location().page()
    if t in d {
      if not (p in d.at(t)) { d.at(t).push(p) }
    } else {
      d.insert(t, (p,))
    }
  }
  let keys = d.keys().sorted()
  let prev = ""
  for k in keys {
    let first = k.at(0, default: "")
    let letter = if first >= "a" and first <= "z" { first.to-upper() } else if first >= "A" and first <= "Z" { first } else { "" }
    if letter != "" and letter != prev {
      prev = letter
      block(above: 0.8em, below: 0.35em)[#text(font: ("Times New Roman", "Noto Sans SC"), weight: "bold", size: 10.5pt)[#letter]]
    }
    let ps = d.at(k).sorted()
    block(above: 0.18em, below: 0.18em)[
      #text(weight: "bold")[#k]#h(0.4em)#ps.map(x => str(x)).join("、")
    ]
  }
}
]
