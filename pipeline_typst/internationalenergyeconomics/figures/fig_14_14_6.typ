// ============================================================
// 图 14.6：固定式电池储能未来情景（2015–2040，GWh）
// 原图 882×580 px；5 条情景曲线
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 10.52cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 882
#let H = 580

#canvas(length: 16cm / 882, {
  rect(0, 0, W, H, fill: white)
  txt(440, 22, "固定式电池储能未来情景", size: 12pt, fill: ink)
  let x0 = 78.0
  let x1 = 850.0
  let y0 = 438.0
  let y1 = 68.0
  let ky = (y0 - y1) / 3000.0
  // y 轴 0–3000，每 500
  for i in range(0, 7) {
    let y = y0 - i * 500 * ky
    seg(72, y, 858, y, col: rgb("#e2e2e2"), w: 0.6pt)
    txt(64, y, str(i * 500), size: 9pt, fill: ink, anchor: "east")
  }
  rtxt(13, 250, "储能容量（吉瓦时）", size: 10.5pt, fill: ink)
  seg(72, y0, 858, y0, col: ink, w: 0.8pt)
  seg(x0, y1, x0, y0, col: ink, w: 0.8pt)
  let X(yr) = x0 + (yr - 2015) * (x1 - x0) / 25.0
  let Y(v) = y0 - v * ky
  for (yr, lab) in ((2015, "2015"), (2020, "2020"), (2025, "2025"), (2030, "2030"), (2035, "2035"), (2040, "2040")) {
    txt(X(yr), y0 + 18, lab, size: 9pt, fill: ink)
  }
  // 5 条情景
  let yel = rgb("#ffc000")
  let org = rgb("#ed7d31")
  let blu = rgb("#2e75b6")
  let lgr = rgb("#8bc34a")
  let dgr = rgb("#2e9e4a")
  // IRENA Reference-Low 2017 (黄)
  pline(((X(2017), Y(5)), (X(2018), Y(20)), (X(2030), Y(90))), col: yel, w: 2.8pt)
  for (x, y) in ((X(2017), Y(5)), (X(2018), Y(20)), (X(2030), Y(90))) { circ(x, y, 5, fill: yel) }
  // IRENA Doubling-High 2017 (橙)
  pline(((X(2017), Y(5)), (X(2018), Y(25)), (X(2030), Y(400))), col: org, w: 2.8pt)
  for (x, y) in ((X(2017), Y(5)), (X(2018), Y(25)), (X(2030), Y(400))) { circ(x, y, 5, fill: org) }
  // BNEF 2019 (蓝)
  pline(((X(2018), Y(30)), (X(2030), Y(760)), (X(2040), Y(2830))), col: blu, w: 2.8pt)
  for (x, y) in ((X(2018), Y(30)), (X(2030), Y(760)), (X(2040), Y(2830))) { circ(x, y, 5, fill: blu) }
  // IEA SPS WEO 2019 (浅绿)
  pline(((X(2018), Y(25)), (X(2030), Y(520)), (X(2040), Y(1290))), col: lgr, w: 2.8pt)
  for (x, y) in ((X(2018), Y(25)), (X(2030), Y(520)), (X(2040), Y(1290))) { circ(x, y, 5, fill: lgr) }
  // IEA SDS WEO 2019 (深绿)
  pline(((X(2018), Y(25)), (X(2030), Y(590)), (X(2040), Y(2180))), col: dgr, w: 2.8pt)
  for (x, y) in ((X(2018), Y(25)), (X(2030), Y(590)), (X(2040), Y(2180))) { circ(x, y, 5, fill: dgr) }

  // 图例
  let lg = (
    ("IRENA（REmap 参考—低，2017）", yel, 24, 492),
    ("IRENA（REmap 翻倍—高，2017）", org, 24, 522),
    ("BNEF（储能展望2019）", blu, 24, 556),
    ("IEA（SPS WEO 2019）", lgr, 470, 492),
    ("IEA（SDS WEO 2019）", dgr, 470, 522),
  )
  for (lab, col, lx, lyy) in lg {
    seg(lx, lyy, lx + 34, lyy, col: col, w: 3pt)
    circ(lx + 17, lyy, 4.5, fill: col)
    txt(lx + 42, lyy, lab, size: 8.4pt, fill: ink, anchor: "west")
  }
})
