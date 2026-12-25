#import "../_vec_common.typ": *
// HIV 大规模最小生成树：按国家着色的小节点，多分支树状结构
#fig(1200, 960, 12 / 1200, P => {
  draw.rect(P(0, 0), P(1200, 960), fill: white, stroke: none)
  let cs = (rgb("#e57373"), rgb("#fb8c00"), rgb("#fdd835"), rgb("#9ccc65"), rgb("#26a69a"), rgb("#66bb6a"),
    rgb("#4dd0e1"), rgb("#42a5f5"), rgb("#5c6bc0"), rgb("#ab47bc"), rgb("#ec407a"), rgb("#f06292"),
    rgb("#bcaaa4"), rgb("#8d6e63"), rgb("#90a4ae"), rgb("#80cbc4"))
  // 树的几条主干分支（自中心向外的参数化路径）
  let branches = (
    ((430, 470), (440, 240), 18), ((430, 470), (250, 390), 14), ((430, 470), (640, 470), 18),
    ((430, 470), (700, 520), 16), ((430, 470), (470, 620), 20), ((430, 470), (560, 360), 10),
    ((250, 390), (120, 330), 8), ((440, 240), (480, 80), 12), ((640, 470), (790, 400), 10),
    ((470, 620), (450, 820), 12)
  )
  let pts = ()
  for (bi, (a, b, n)) in branches.enumerate() {
    for k in range(n) {
      let q = (k + 1) / n
      let x = a.at(0) + (b.at(0) - a.at(0)) * q + 30 * calc.sin(k * 1.9 + bi) * q
      let y = a.at(1) + (b.at(1) - a.at(1)) * q + 26 * calc.cos(k * 1.6 + bi * 2) * q
      pts.push((x, y))
      // 横向短枝上的节点
      for m in range(3) {
        let dx = 20 + 16 * m
        let dy = 8 * calc.sin(k * 1.3 + m)
        pts.push((x + dx, y + dy))
        pts.push((x - dx, y - dy))
      }
    }
  }
  // 先画边（连接到父节点）
  for (k, p) in pts.enumerate() {
    let parent = if k > 0 { pts.at(k - 1) } else { p }
    draw.line(P(parent.at(0), parent.at(1)), P(p.at(0), p.at(1)), stroke: (paint: rgb("#888888"), thickness: 0.8pt))
  }
  for (k, (x, y)) in pts.enumerate() {
    draw.circle(P(x, y), radius: 2.2pt, fill: cs.at(calc.rem(k * 5 + calc.floor(k / 13), 16)), stroke: none)
  }
  // 少量醒目文字标注
  for (s, x, y) in (("Botswana", 420, 55), ("Ethiopia", 400, 100), ("Senegal", 360, 150), ("Cameroon", 460, 215),
    ("Uganda", 520, 250), ("South Africa", 120, 320), ("Zambia", 720, 380), ("Brazil", 620, 470)) {
    t(P, x, y, s, size: 7pt)
  }
  // 图例：国家列表
  t(P, 870, 330, [国家], size: 8pt)
  let names1 = ("Australia", "Benin", "Brazil", "Cambodia", "Cameroon", "Canada", "China", "Cuba", "Cyprus", "France", "Guinea", "India", "Iran", "Italy", "Kenya", "Malawi")
  let names2 = ("Mexico", "Morocco", "Niger", "Nigeria", "Rwanda", "South Africa", "Spain", "Sweden", "Taiwan", "Thailand", "Uganda", "United States", "Venezuela", "Vietnam", "Zambia", "Zimbabwe")
  for (i, s) in names1.enumerate() {
    draw.circle(P(875, 355 + i * 14), radius: 2.6pt, fill: cs.at(calc.rem(i, 16)), stroke: none)
    t(P, 885, 358 + i * 14, s, size: 5.6pt)
  }
  for (i, s) in names2.enumerate() {
    draw.circle(P(945, 355 + i * 14), radius: 2.6pt, fill: cs.at(calc.rem(i + 4, 16)), stroke: none)
    t(P, 955, 358 + i * 14, s, size: 5.6pt)
  }
})
