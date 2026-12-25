// 图 11.4 不一致/一致山脊-库利与 HYC 白云石 δ18O-δ13C 值
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 920 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 920
#let u = 15cm / W
#let bluec = rgb("#2b6cb0")
#let orangec = rgb("#e87a20")
#context canvas({
  bg(u, W, H)
  let x0 = 115; let y0 = 15; let w = 1320; let h = 840
  frame(u, x0, y0, w, h, sw: 1.8pt)
  let fx(v) = x0 + (v - 16) / 10 * w
  let fy(v) = y0 + h - (v + 6) / 6 * h
  for v in range(17, 27) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 14, w: 1.5pt); txt(u, fx(v), y0 + h + 30, str(v), size: 16pt) }
  for v in range(-5, 0) { ln(u, x0, fy(v), x0 + 14, fy(v), w: 1.5pt); txt(u, x0 - 10, fy(v), str(v), size: 16pt, anchor: "east") }
  txt(u, x0 - 90, y0 + h/2, [$δ^(13)"C"_("PDB")$ (‰)], size: 26pt, rot: -90deg)
  txt(u, x0 + w/2, y0 + h + 80, [$δ^(18)"O"_("SMOW")$ (‰)], size: 26pt)
  // McArthur 盆地未矿化碳酸盐岩区
  rc(u, fx(19.8), fy(-1.0), fx(22.4) - fx(19.8), fy(-1.0) - fy(-1.8), fill: rgb("#b8d8e8"), stroke: black, sw: 1pt)
  txt(u, fx(21.1), fy(-1.35), [麦克阿瑟盆地], size: 15pt); txt(u, fx(21.1), fy(-1.6), [未矿化碳酸盐岩], size: 15pt)
  // 拟合线
  ln(u, fx(18.0), fy(-4.0), fx(25.6), fy(-1.75), c: bluec, w: 2.5pt)
  ln(u, fx(21.2), fy(-3.2), fx(24.7), fy(-1.9), c: orangec, w: 2.5pt)
  // Cooley-Ridge 数据(蓝三角)
  let blue = ((18.0,-3.85),(18.55,-3.8),(18.65,-3.85),(18.65,-3.7),(18.8,-3.75),(18.95,-3.75),(19.0,-3.85),(19.5,-3.6),(19.6,-3.65),(19.65,-3.45),(19.7,-3.45),(19.75,-3.5),(21.0,-3.5),(21.1,-3.05),(22.25,-2.8),(25.05,-2.0),(25.25,-2.0),(25.35,-1.95),(25.55,-1.4))
  for (x, y) in blue { tri(u, fx(x), fy(y), 8, fill: bluec, stroke: bluec, sw: 0.5pt) }
  // HYC 高品位数据(橙方块)
  let orange = ((21.3,-3.15),(21.7,-3.25),(22.3,-2.85),(22.5,-2.8),(23.5,-2.55),(23.75,-2.4),(24.0,-2.0),(24.2,-2.35),(24.3,-2.5),(24.55,-2.1),(24.75,-2.4),(24.8,-2.05))
  for (x, y) in orange { rc(u, fx(x) - 8, fy(y) - 8, 16, 16, fill: orangec, stroke: orangec, sw: 0.5pt) }
  // 注释
  txt(u, 260, 330, [Cooley–Ridge 最佳拟合线], size: 17pt, c: bluec, anchor: "west")
  txt(u, 260, 365, [成矿期白云岩 (R² = 0.97)], size: 17pt, c: bluec, anchor: "west")
  ar(u, 400, 380, 500, 465, c: bluec, w: 2.5pt)
  txt(u, 150, 510, [Emu 断层带], size: 17pt, anchor: "west"); txt(u, 150, 545, [白云石], size: 17pt, anchor: "west")
  ar(u, 300, 525, 365, 520, c: black, w: 2pt)
  txt(u, 880, 560, [高品位 HYC 最佳拟合线], size: 17pt, c: orangec, anchor: "west")
  txt(u, 880, 595, [矿化白云岩 (R² = 0.82)], size: 17pt, c: orangec, anchor: "west")
  ar(u, 1050, 555, 1070, 360, c: orangec, w: 2.5pt)
})
