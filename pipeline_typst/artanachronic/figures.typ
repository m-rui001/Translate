// 插图目录：从正文图块中的 metadata 自动生成，页码为中文版实际页码
#import "template.typ": c-main-d, c-main, c-mute
#let _fignum-key(num) = {
  num.split(".").map(s => int(s))
}
#let fig-list() = context {
  let items = query(metadata).filter(m => m.value != none and type(m.value) == dictionary and "num" in m.value)
  let items = items.sorted(key: m => _fignum-key(m.value.num))
  set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.62em)
  set text(size: 9.1pt)
  for m in items {
    let pg = counter(page).at(m.location()).first()
    grid(
      columns: (2.6em, 1fr, 2.6em),
      column-gutter: 0.45em,
      align: (left + top, left + top, right + top),
      text(weight: "bold", fill: c-main-d)[#m.value.num],
      m.value.short,
      text(fill: luma(60))[#pg],
    )
  }
}
