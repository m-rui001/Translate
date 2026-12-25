#import "../_vec_common.typ": *
// Plato 表格：深蓝底白色等宽字体的一组排序/评分表
#fig(554, 236, 9 / 554, P => {
  draw.rect(P(0, 0), P(554, 236), fill: rgb("#1c2b4a"), stroke: none)
  let rows = (
    ("Header", ("Rep", "Laws", "Crit", "Phil", "Pol", "Soph", "Tim")),
    ("uuuuu", ("42", "91", "5", "24", "13", "26", "18")),
    ("-uuuu", ("60", "144", "3", "27", "19", "33", "30")),
    ("u-uuu", ("64", "72", "3", "20", "24", "31", "46")),
    ("uu-uu", ("72", "98", "2", "25", "20", "24", "14")),
    ("uuu-u", ("79", "113", "10", "38", "25", "22", "26")),
    ("uuuu-", ("76", "144", "6", "46", "22", "23", "27")),
  )
  let xs = (8, 78, 148, 214, 274, 336, 408, 476)
  let rowh = 32.5
  for (ri, row) in rows.enumerate() {
    let y = 16 + ri * rowh
    let sz = if ri == 0 { 6.0pt } else { 5.6pt }
    let bold = ri == 0
    for (ci, s) in row.enumerate() {
      let c = if bold { text(size: sz, weight: "bold", fill: white)[#s] } else { text(size: sz, fill: white)[#s] }
      let anc = if ci == 0 { "start" } else { "center" }
      let xx = if ci == 0 { xs.at(0) } else { (xs.at(ci) + xs.at(ci + 1)) / 2 }
      t(P, xx, y + 9, c, anchor: anc)
    }
  }
})
