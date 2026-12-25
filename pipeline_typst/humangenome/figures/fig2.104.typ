// 图 2.104 —— 全球 FY 等位基因频率：CEU/FIN/GBR/IBS/TSI 等 20 个人群的 FY*B/FY*A/FY*O 比例
// 原图 1054×373，世界地图 + 饼图 + 图例
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1054
#let H = 373
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let g = rgb("#9a9a9a")
  let org = rgb("#f0b050")
  let blu = rgb("#2a8a9a")
  let grn = rgb("#a8c83a")
  // 地图范围 (0..700, 0..340)
  let cont = (
    ((25, 60), (90, 45), (140, 55), (170, 85), (165, 130), (130, 165), (100, 155), (80, 120), (45, 105), (25, 80)),
    ((110, 175), (155, 175), (165, 215), (150, 245), (135, 290), (110, 275), (100, 235), (105, 200)),
    ((170, 95), (215, 80), (250, 85), (255, 115), (235, 135), (200, 130), (170, 115)),
    ((200, 165), (235, 155), (260, 185), (255, 225), (235, 260), (215, 245), (195, 210)),
    ((270, 80), (350, 65), (430, 75), (480, 105), (470, 150), (440, 165), (400, 190), (380, 175), (340, 145), (300, 120), (265, 100)),
    ((395, 200), (420, 195), (435, 220), (420, 240), (398, 230)),
    ((470, 210), (520, 220), (545, 255), (530, 285), (485, 275), (460, 250)),
    ((690, 290), (730, 280), (750, 310), (720, 330), (690, 320)),
  )
  for c in cont { pl(c, fill: g, stroke: st(rgb("#aaaaaa"), 0.4pt), close: true) }
  // 饼图
  let pie(cx, cy, r, f0, f1, f2) = {
    // 三扇区：f0 橙(FY*B), f1 蓝(FY*A), f2 绿(FY*O)
    let cols = (org, blu, grn)
    let frs = (f0, f1, f2)
    let a = -90deg
    for j in range(3) {
      let da = frs.at(j) * 360deg
      if frs.at(j) > 0.01 {
        let pts = ((cx, cy),)
        let n = calc.max(int(frs.at(j) * 24), 2)
        for i in range(n + 1) {
          let ang = a + da * i / n
          pts.push((cx + r * calc.cos(ang), cy + r * calc.sin(ang)))
        }
        pl(pts, fill: cols.at(j), stroke: st(white, 0.4pt), close: true)
      }
      a += da
    }
    circle(cx, cy, r, fill: none, stroke: st(white, 0.6pt))
  }
  // 各人群：名称、坐标、比例(橙,蓝,绿)
  let pops = (
    ("CEU", 112, 40, 0.55, 0, 0.45), ("FIN", 178, 38, 0.7, 0, 0.3), ("GBR", 88, 66, 0.55, 0, 0.45), ("IBS", 98, 96, 0.5, 0, 0.5), ("TSI", 152, 96, 0.5, 0, 0.5),
    ("CHB", 470, 108, 0.05, 0.1, 0.85), ("JPT", 530, 115, 0.05, 0.1, 0.85), ("CDX", 440, 140, 0.1, 0.1, 0.8), ("CHS", 505, 145, 0.05, 0.1, 0.85), ("KHV", 462, 170, 0.15, 0.1, 0.75),
    ("GWD", 62, 136, 0, 0, 1), ("MSL", 52, 172, 0, 0, 1), ("YRI", 68, 190, 0, 0, 1), ("ESN", 66, 226, 0.03, 0, 0.97),
    ("Baka (HG)", 150, 245, 0.05, 0, 0.95), ("Bagandans", 235, 155, 0.05, 0, 0.95), ("LWK", 270, 178, 0.05, 0, 0.95), ("Mbuti (HG)", 245, 200, 0.05, 0, 0.95),
    ("Zulu", 218, 228, 0.08, 0, 0.92), ("!Xhom|ani San", 205, 252, 0.35, 0, 0.65),
  )
  for (name, x, y, f0, f1, f2) in pops {
    pie(x, y, 12, f0, f1, f2)
    txt(x, y - 20, name, size: 6.5pt)
  }
  // 黑色指示箭头（非洲人群到地图位置）
  let ptr(from, to) = arr(from, to, col: ink, t: 1.4pt, scale: 0.55)
  ptr((60, 165), (80, 158)); ptr((72, 168), (85, 172)); ptr((85, 150), (78, 148)); ptr((100, 152), (88, 148))
  ptr((155, 195), (155, 190)); ptr((190, 218), (165, 220)); ptr((215, 205), (195, 195))
  ptr((240, 225), (255, 180)); ptr((280, 195), (290, 185))
  // 图例
  let lx = 490
  let ly = 300
  rect(lx, ly, lx + 170, ly + 62, fill: white, stroke: st(ink, 0.8pt))
  txt(lx + 8, ly + 10, "FY*B", size: 8pt, anchor: "west"); rect(lx + 70, ly + 4, lx + 84, ly + 16, fill: org, stroke: none)
  txt(lx + 8, ly + 24, "FY*A", size: 8pt, anchor: "west"); rect(lx + 70, ly + 18, lx + 84, ly + 30, fill: blu, stroke: none)
  txt(lx + 8, ly + 38, "FY*O", size: 8pt, anchor: "west"); rect(lx + 70, ly + 32, lx + 84, ly + 44, fill: grn, stroke: none)
  txt(lx + 8, ly + 52, "FY*O/FY*A", size: 8pt, anchor: "west"); rect(lx + 70, ly + 46, lx + 84, ly + 58, fill: rgb("#888888"), stroke: none)
  // 右上角小标题裁掉部分（原图被裁）
  txt(760, 22, "", size: 1pt)
})
