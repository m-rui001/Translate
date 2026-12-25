#import "../_vec_common.typ": *
// HIV 传播网络：国家为彩色胶囊标签，灰色弧线连接
#fig(1280, 960, 12 / 1280, P => {
  draw.rect(P(0, 0), P(1280, 960), fill: white, stroke: none)
  let cs = (rgb("#e57373"), rgb("#fb8c00"), rgb("#fdd835"), rgb("#9ccc65"), rgb("#26a69a"), rgb("#66bb6a"),
    rgb("#4dd0e1"), rgb("#42a5f5"), rgb("#5c6bc0"), rgb("#ab47bc"), rgb("#ec407a"), rgb("#f06292"),
    rgb("#bcaaa4"), rgb("#8d6e63"), rgb("#90a4ae"), rgb("#80cbc4"))
  let countries = (
    ("Botswana", 120, 120, 0), ("Ethiopia", 130, 200, 12), ("Senegal", 120, 270, 1), ("Cameroon", 120, 340, 2),
    ("Zimbabwe", 110, 410, 11), ("Zambia", 120, 180, 10), ("Kenya", 150, 500, 6), ("Uganda", 140, 560, 9),
    ("Togo", 170, 620, 3), ("Ghana", 180, 690, 4), ("Nigeria", 190, 760, 5), ("Niger", 220, 820, 6),
    ("Benin", 260, 780, 15), ("South Africa", 620, 760, 6), ("Sweden", 720, 800, 9), ("United States", 780, 760, 10),
    ("Cyprus", 700, 610, 10), ("Spain", 720, 460, 10), ("France", 800, 430, 12), ("Italy", 820, 470, 12),
    ("Taiwan", 760, 360, 11), ("China", 690, 280, 3), ("Thailand", 700, 320, 10), ("Vietnam", 660, 330, 9),
    ("Cambodia", 640, 360, 8), ("India", 590, 300, 6), ("Cuba", 480, 390, 8), ("Brazil", 430, 170, 2),
    ("Venezuela", 520, 300, 3), ("Australia", 880, 660, 0), ("Canada", 700, 200, 6), ("Morocco", 620, 480, 1),
    ("Rwanda", 560, 500, 5), ("Guinea", 500, 560, 4),
  )
  // 弧线连接（确定性配对）
  for i in range(countries.len()) {
    for j in range(i + 1, countries.len()) {
      if calc.rem(i * 3 + j * 7, 8) == 0 and calc.abs(i - j) > 2 {
        let a = countries.at(i)
        let b = countries.at(j)
        draw.line(P(a.at(1), a.at(2)), P(b.at(1), b.at(2)), stroke: (paint: rgb("#9a9a9a"), thickness: 1.1pt))
      }
    }
  }
  for (s, x, y, ci) in countries {
    let c = cs.at(ci)
    let w = s.len() * 6.4 + 14
    draw.rect(P(x - w / 2, y - 14), P(x + w / 2, y + 14), fill: c, stroke: (paint: rgb("#333333"), thickness: 1pt), radius: 8pt)
    t(P, x, y - 6, s, size: 8pt, anchor: "center")
    draw.circle(P(x, y), radius: 3pt, fill: rgb("#222222"), stroke: none)
  }
  // 国家图例
  t(P, 1010, 300, [国家], size: 9pt)
  let names1 = ("Australia", "Benin", "Brazil", "Cambodia", "Cameroon", "Canada", "China", "Cuba", "Cyprus", "France", "Guinea", "India", "Iran", "Italy", "Kenya", "Malawi")
  let names2 = ("Mexico", "Morocco", "Niger", "Nigeria", "Rwanda", "South Africa", "Spain", "Sweden", "Taiwan", "Thailand", "Uganda", "United States", "Venezuela", "Vietnam", "Zambia", "Zimbabwe")
  for (i, s) in names1.enumerate() {
    draw.circle(P(1020, 335 + i * 24), radius: 5pt, fill: cs.at(calc.rem(i, 16)), stroke: none)
    t(P, 1034, 341 + i * 24, s, size: 7.5pt)
  }
  for (i, s) in names2.enumerate() {
    draw.circle(P(1110, 335 + i * 24), radius: 5pt, fill: cs.at(calc.rem(i + 5, 16)), stroke: none)
    t(P, 1124, 341 + i * 24, s, size: 7.5pt)
  }
})
