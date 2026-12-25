// 图 9.3 VHMS 矿床周围全岩 δ18O 与 δD 变化示意
#import "iso_lib.typ": *
#set page(width: 11cm, height: 11cm * 1294 / 707, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 707
#let H = 1294
#let u = 11cm / W

#let ucurve(x0, x1, base, depth, col: blue, dash: none, w: 1.1pt) = {
  let p = ((x0, base), (x0 + 55, base), (x0 + 75, base + 25), (x0 + 110, base + depth), (x0 + 280, base + depth),
    (x0 + 340, base + depth - 10), (x0 + 380, base + depth), (x0 + 420, base + depth), (x0 + 455, base + depth + 55), (x0 + 470, base + depth + 90),
    (x0 + 520, base + depth + 90), (x0 + 540, base + 20), (x0 + 580, base), (x1, base))
  for i in range(p.len()-1) { ln(u, p.at(i).at(0), p.at(i).at(1), p.at(i+1).at(0), p.at(i+1).at(1), c: col, w: w, dash: dash) }
}

#context canvas({
  bg(u, W, H)
  // 上半：δ18O
  frame(u, 85, 10, 610, 710, sw: 1.2pt)
  txt(u, 35, 370, [全岩 $δ^(18)"O"$ (‰)], size: 14pt, rot: -90deg, weight: "bold")
  for (v, y) in ((0, 715), (5, 545), (10, 380), (15, 215)) { ln(u, 75, y, 90, y, w: 0.8pt); txt(u, 62, y, str(v), size: 13pt, anchor: "east") }
  // 曲线自上而下
  let curves = (
    (15.0, 500, rgb("#1f4a9b"), "solid", "Troodos ophiolite"),
    (13.3, 440, rgb("#1f4a9b"), "solid", "Corbet"),
    (12.3, 380, rgb("#1f4a9b"), "dashed", "LaRonde-Penna"),
    (12.0, 330, rgb("#b02020"), "solid", "Feitas Estacao"),
    (11.7, 280, rgb("#1f4a9b"), "dashed", "Kidd Creek"),
    (11.2, 250, rgb("#b02040"), "dashed", "Boco"),
    (9.3, 210, rgb("#1f4a9b"), "dashed", "Hellyer"),
    (8.2, 190, rgb("#1f4a9b"), "dashed", "Fukazawa"),
    (7.0, 180, rgb("#1f4a9b"), "solid", "Lalor"),
    (6.1, 175, rgb("#1f4a9b"), "dashed", "Hongtoushan"),
  )
  // 由上到下垂直偏移的参数改为统一变换：base = y(v) + delta
  let yv(v) = 715 - v * 33.5
  for (i, item) in curves.enumerate() {
    let (v, _, col, dash, name) = item
    let base = yv(v)
    let depth = if i == 0 { 60 } else if i == 1 { 115 } else if i == 2 { 55 } else if i == 3 { 45 } else if i == 4 { 75 } else if i == 5 { 40 } else if i == 6 { 95 } else if i == 7 { 50 } else if i == 8 { 45 } else { 35 }
    ucurve(95, 690, base, depth, col: col, dash: dash, w: if i == 0 { 1.6pt } else { 1pt })
  }
  // 曲线标签
  txt(u, 180, 285, [LaRonde-Penna], size: 14pt, c: rgb("#b02020"))
  txt(u, 420, 305, [Feitas Estacao], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 390, 350, [Kidd Creek], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 390, 365, [Boco], size: 14pt, c: rgb("#b02040"))
  txt(u, 390, 400, [Hellyer], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 390, 435, [Fukazawa], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 390, 470, [Lalor], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 390, 490, [Hongtoushan], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 365, 530, [Corbet], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 365, 565, [Troodos ophiolite], size: 14pt, c: rgb("#1f4a9b"))
  // 底部方向文字与箭头
  ar(u, 105, 745, 220, 745, c: black, w: 1.5pt); ar(u, 580, 745, 690, 745, c: black, w: 1.5pt)
  txt(u, 410, 735, [最], size: 15pt); txt(u, 410, 760, [蚀变], size: 15pt)
  txt(u, 165, 760, [弱蚀变], size: 15pt); txt(u, 635, 760, [弱蚀变], size: 15pt)
  // 下半：δD
  frame(u, 85, 805, 610, 450, sw: 1.2pt)
  txt(u, 35, 1030, [全岩 $δ "D"$ (‰)], size: 14pt, rot: -90deg, weight: "bold")
  for (v, y) in ((-90, 1250), (-70, 1150), (-50, 1050), (-30, 950)) { ln(u, 75, y, 90, y, w: 0.8pt); txt(u, 62, y, str(v), size: 13pt, anchor: "east") }
  let dcurve(base, depth, dash: none) = {
    let p = ((95, base), (160, base), (200, base - 15), (250, base - depth), (330, base - depth), (420, base - depth), (490, base - depth + 10),
      (540, base - depth + 30), (580, base - 5), (690, base))
    for i in range(p.len()-1) { ln(u, p.at(i).at(0), p.at(i).at(1), p.at(i+1).at(0), p.at(i+1).at(1), c: rgb("#1f4a9b"), w: 1.1pt, dash: dash) }
  }
  dcurve(1250, 20)
  dcurve(1050, 8)
  dcurve(1130, 90)
  dcurve(1195, 65, dash: "dashed")
  ln(u, 95, 998, 690, 998, c: rgb("#1f4a9b"), w: 1pt, dash: "dashed")
  txt(u, 500, 985, [Kidd Creek], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 500, 1045, [Uwamuki], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 500, 1090, [Hjulso], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 500, 1140, [Fukazawa], size: 14pt, c: rgb("#1f4a9b"))
  txt(u, 180, 900, [Troodos ophiolite], size: 14pt, c: rgb("#1f4a9b"))
  ar(u, 105, 1275, 220, 1275, c: black, w: 1.5pt); ar(u, 580, 1275, 690, 1275, c: black, w: 1.5pt)
  txt(u, 410, 1270, [最], size: 15pt); txt(u, 410, 1290, [蚀变], size: 15pt)
  txt(u, 165, 1290, [弱蚀变], size: 15pt); txt(u, 635, 1290, [弱蚀变], size: 15pt)
})
