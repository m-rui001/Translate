// 图 12.4 哈默斯利省未矿化 BIF、磁铁矿-菱铁矿-硅酸铁、赤铁矿-铁白云石-磁铁矿蚀变及 Wittenoom 碳酸盐 δ18O-δ13C
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1050 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1050
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 130; let y0 = 20; let w = 1320; let h = 760
  frame(u, x0, y0, w, h, sw: 1.3pt)
  let fx(v) = x0 + (v + 12) / 14 * w
  let fy(v) = y0 + h - (v - 5) / 25 * h
  for v in range(-12, 3, step: 2) {
    ln(u, fx(v), y0 + h, fx(v), y0 + h - 11, w: 1.1pt)
    txt(u, fx(v), y0 + h + 26, str(v), size: 9.5pt)
  }
  for v in range(5, 31, step: 5) {
    ln(u, x0, fy(v), x0 + 11, fy(v), w: 1.1pt)
    txt(u, x0 - 10, fy(v), str(v), size: 9.5pt, anchor: "east")
  }
  txt(u, 45, y0 + h / 2, [$δ^(18)"O"_("V-SMOW")$ (‰)], size: 11.5pt, rot: -90deg)
  txt(u, x0 + w / 2, y0 + h + 82, [$δ^(13)"C"_("PDB")$ (‰)], size: 11.5pt)
  // 四个区间（仅轮廓，浅灰填充）
  let field(pts, fill) = pg(u, pts.map(p => (fx(p.at(0)), fy(p.at(1)))), fill: fill, stroke: black, sw: 1.6pt)
  field(((-10.6,13.3),(-10.0,14.5),(-9.6,17.5),(-8.6,18.8),(-7.7,18.6),(-7.3,17.6),(-8.0,16.0),(-9.0,14.0),(-9.8,13.3)), rgb("#f0f0f0"))
  field(((-9.8,19.2),(-9.6,22.5),(-9.4,24.8),(-8.9,23.5),(-8.6,21.5),(-8.2,19.5),(-7.8,18.8),(-8.7,18.8)), rgb("#f0f0f0"))
  field(((-7.6,14.9),(-7.0,15.0),(-6.6,15.6),(-6.6,18.4),(-6.0,17.5),(-5.0,17.0),(-4.0,16.0),(-2.0,15.0),(-1.0,14.0),(-1.1,13.5),(-3.0,13.7),(-5.0,14.2),(-6.5,14.6)), rgb("#f0f0f0"))
  field(((-3.4,26.0),(-2.0,25.0),(-1.0,22.0),(-0.2,20.5),(0.0,18.0),(-0.6,16.5),(-1.2,18.5),(-1.5,20.5),(-2.0,22.5),(-2.8,23.5)), rgb("#f0f0f0"))
  // 数据点
  let cross(x, y) = { ln(u, fx(x) - 7, fy(y) - 7, fx(x) + 7, fy(y) + 7, w: 1.6pt); ln(u, fx(x) - 7, fy(y) + 7, fx(x) + 7, fy(y) - 7, w: 1.6pt) }
  for (x, y) in ((-9.8,24.7),(-10.7,22.5),(-9.7,21.2),(-10.1,19.3)) { cross(x, y) }
  for (x, y) in ((-9.5,18.8),(-9.2,17.8),(-9.1,15.6),(-8.6,18.8),(-8.4,17.2)) { el(u, fx(x), fy(y), 8, 8, fill: white, stroke: black, sw: 1.4pt) }
  for (x, y) in ((-8.6,17.4),(-8.9,15.8),(-8.7,16.0),(-8.5,15.4),(-8.4,15.2),(-8.3,14.8)) { rc(u, fx(x) - 7, fy(y) - 7, 14, 14, fill: black, stroke: black) }
  for (x, y) in ((-3.4,25.3),(-1.2,22.0),(-1.4,20.9),(-1.0,20.4),(-0.9,20.8),(-0.1,20.6),(-0.4,18.0),(-0.6,17.8),(-0.7,16.3),(-1.4,17.0)) { tri(u, fx(x), fy(y), 7, fill: black, stroke: black) }
  for (x, y) in ((-6.6,16.5),(-6.4,15.6),(-6.0,17.5),(-5.9,16.5),(-5.3,16.8),(-5.0,16.2),(-4.2,16.2),(-3.5,15.0),(-2.7,14.9),(-2.0,14.0),(-1.2,14.2),(-1.0,14.6)) { pg(u, ((fx(x), fy(y) - 7),(fx(x) + 7, fy(y)),(fx(x), fy(y) + 7),(fx(x) - 7, fy(y))), fill: black, stroke: black) }
  // 区间标注
  lines(u, 315, 155, ([成岩碳酸盐，来自], [未矿化 BIF（北矿床）]), size: 9pt, lh: 38, anchor: "west")
  lines(u, 250, 555, ([总体 1], [磁铁矿-菱铁矿-铁硅酸盐], [蚀变（北矿床）]), size: 8.5pt, lh: 36, anchor: "west")
  lines(u, 820, 545, ([总体 2], [赤铁矿-铁白云石-磁铁矿], [蚀变（北矿床）]), size: 8.5pt, lh: 36, anchor: "west")
  lines(u, 1080, 110, ([Wittenoom 组], [（Tom Price 山矿床）]), size: 9pt, lh: 38, anchor: "west")
  // 温度箭头
  ln(u, 230, 160, 230, 460, w: 12pt); pg(u, ((230, 482),(215, 452),(245, 452)), fill: black, stroke: none)
  ln(u, 250, 745, 1210, 745, w: 12pt); pg(u, ((1235, 745),(1200, 728),(1200, 762)), fill: black, stroke: none)
  txt(u, 270, 705, [低温 (120–150°C)], size: 9pt)
  txt(u, 700, 705, [Cochrane (2003)], size: 9pt)
  txt(u, 1030, 705, [高温 (250°C)], size: 9pt)

  // 图例：3 列 × 2 行
  let dd(x, y) = pg(u, ((x, y - 8),(x + 8, y),(x, y + 8),(x - 8, y)), fill: black, stroke: black)
  let cc(x, y) = { ln(u, x - 7, y - 7, x + 7, y + 7, w: 1.7pt); ln(u, x - 7, y + 7, x + 7, y - 7, w: 1.7pt) }
  let sq(x, y) = rc(u, x - 7, y - 7, 14, 14, fill: black, stroke: black)
  let cr(x, y) = el(u, x, y, 8, 8, fill: white, stroke: black, sw: 1.4pt)
  let tr(x, y) = tri(u, x, y, 7, fill: black, stroke: black)
  let leg(x, y, draw, l1, l2) = {
    draw(x, y)
    txt(u, x + 22, y - 14, l1, size: 8pt, anchor: "west")
    txt(u, x + 22, y + 18, l2, size: 8pt, anchor: "west")
  }
  leg(50, 905, dd, [赤铁矿-铁白云石-磁铁矿蚀变], [北矿床 (Thorne 2001)])
  leg(50, 975, cc, [成岩碳酸盐来自未矿化], [BIF — 北矿床 (Rivers 1998)])
  leg(540, 905, sq, [磁铁矿-菱铁矿-铁硅酸盐蚀变], [北矿床 (Thorne 2001)])
  leg(540, 975, cr, [磁铁矿-菱铁矿-铁硅酸盐蚀变], [北矿床 (Barley and Pickard 2001)])
  leg(1040, 905, tr, [Wittenoom 组白云岩], [Tom Price 山矿床 (Rivers 1998)])
})
