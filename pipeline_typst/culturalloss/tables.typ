// 表格

#let table-3-1() = {
  set text(size: 9.2pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  grid(
    columns: (1.05fr, 1.25fr, 1.05fr, 1.0fr),
    column-gutter: 0.45em,
    row-gutter: 0.42em,
    align: (center + horizon, center + horizon, center + horizon, center + horizon),
    stroke: (x, y) => if y == 0 { (bottom: 0.8pt + luma(80)) } else if y == 3 { (bottom: 0.8pt + luma(80)) } else { (bottom: 0.35pt + luma(200)) },
    fill: (x, y) => if y == 0 { rgb("#f3ece4") } else { none },
    inset: (x: 0.35em, y: 0.42em),
    text(weight: "bold")[产权类型],
    text(weight: "bold")[偏好类型],
    text(weight: "bold")[均衡名称],
    text(weight: "bold")[均衡利己效用记号],
    [私有], [利己（$sigma = 0$）], [“私有”], [$U^dagger$],
    [共有], [利己（$sigma = 0$）], [“共有”], [$U^*$],
    [共有], [他涉（$sigma > 0$）], [“归属感”], [$tilde(U)^*$],
  )
}
