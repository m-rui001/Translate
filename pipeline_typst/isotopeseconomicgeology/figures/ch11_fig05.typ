// 图 11.5 HYC 蚀变晕与 Cooley-Ridge、Lady Loretta 碳酸盐 δ18O-δ13C 值
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 897 / 1233, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1233
#let H = 897
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 95; let y0 = 20; let w = 1115; let h = 790
  frame(u, x0, y0, w, h, sw: 1.4pt)
  let fx(v) = x0 + (v - 16) / 14 * w
  let fy(v) = y0 + h - (v + 5) / 5 * h
  for v in range(16, 31, step: 2) {
    ln(u, fx(v), y0 + h, fx(v), y0 + h - 11, w: 1.2pt)
    txt(u, fx(v), y0 + h + 26, str(v), size: 9.5pt)
  }
  for v in range(-5, 1) {
    ln(u, x0, fy(v), x0 + 11, fy(v), w: 1.2pt)
    txt(u, x0 - 10, fy(v), str(v), size: 9.5pt, anchor: "east")
  }
  txt(u, x0 - 50, y0 + h / 2, [$δ^(13)"C"_("PDB")$ (‰)], size: 10.5pt, rot: -90deg)
  txt(u, x0 + w / 2, y0 + h + 64, [$δ^(18)"O"_("SMOW")$ (‰)], size: 10.5pt)
  // Lady Loretta 与 McArthur 盆地区
  rc(u, fx(17.1), fy(-1.0), fx(18.6) - fx(17.1), fy(-1.8) - fy(-1.0), fill: rgb("#f8e8b0"), stroke: black, sw: 1.1pt)
  lines(u, fx(17.85), fy(-0.62), ([Lady Loretta 未矿化], [碳酸盐岩范围]), size: 8.5pt, lh: 30)
  ar(u, fx(17.85), fy(-0.85), fx(17.85), fy(-0.98), w: 1.2pt)
  rc(u, fx(20.3), fy(-1.0), fx(22.2) - fx(20.3), fy(-1.85) - fy(-1.0), fill: rgb("#c8d8e8"), stroke: black, sw: 1.1pt)
  lines(u, fx(21.25), fy(-0.62), ([麦克阿瑟盆地], [未矿化碳酸盐岩]), size: 8.5pt, lh: 30)
  ar(u, fx(21.25), fy(-0.85), fx(21.25), fy(-0.98), w: 1.2pt)
  // Cooley-Ridge 趋势线
  ln(u, fx(18.0), fy(-3.95), fx(25.3), fy(-1.85), w: 1.8pt)
  lines(u, fx(17.0), fy(-2.15), ([Cooley–Ridge 成矿期], [白云岩趋势线]), size: 9pt, lh: 34, anchor: "west")
  ar(u, fx(19.35), fy(-2.62), fx(19.9), fy(-3.28), w: 1.2pt)
  // HYC 矿化白云石趋势线
  ln(u, fx(20.8), fy(-3.25), fx(22.6), fy(-2.05), w: 1.8pt)
  txt(u, fx(21.6), fy(-4.42), [HYC 矿石白云岩趋势线], size: 9pt)
  ar(u, fx(21.75), fy(-4.25), fx(21.55), fy(-3.32), w: 1.2pt)
  // 铁白云石/菱铁矿蚀变晕区
  let field = ((20.3,-2.9),(24.6,-1.85),(29.0,-2.2),(27.5,-2.6),(25.6,-3.3),(24.7,-3.45),(22.5,-3.15),(21.4,-3.05))
  pg(u, field.map(p => (fx(p.at(0)), fy(p.at(1)))), fill: rgb("#c8e0a8"), stroke: black, sw: 1.3pt)
  lines(u, fx(25.0), fy(-2.32), ([HYC 晕中的铁白云石], [与 Lady Loretta 晕], [中的菱铁矿范围]), size: 8.5pt, lh: 29)
})
