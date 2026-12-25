// 图 1.22 —— 千人基因组计划 26 个人类群体：世界地图上的群体位置与样本量
// 原图 960×585；红色为 HapMap 群体，蓝色为千人基因组群体（虚线框为迁徙后采集群体）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st, wmap
#let W = 960
#let H = 585
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 地图轮廓
  wmap(k, 0, 100, 960, 420, stroke: st(rgb("#4a4a4a"), 0.7pt))
  let red = rgb("#e8b4b0")
  let blue = rgb("#b8cbe8")
  let redc = rgb("#8c2f2a")
  let bluec = rgb("#2c4a7c")
  // (名称, x, y, 样本数, 颜色, 是否虚线)
  let pop = (
    ("MXL", 78, 360, 64, red, false), ("ASW", 195, 360, 61, red, false),
    ("PUR", 305, 345, 104, red, false), ("CLM", 215, 505, 94, red, false),
    ("PEL", 225, 545, 85, blue, false), ("GBR", 435, 245, 91, red, false),
    ("CEU", 430, 320, 99, red, true), ("FIN", 515, 195, 99, red, false),
    ("IBS", 420, 330, 107, red, false), ("TSI", 445, 365, 107, red, false),
    ("PJL", 695, 335, 96, blue, false), ("GIH", 700, 415, 103, blue, true),
    ("ITU", 675, 465, 102, blue, true), ("STU", 735, 510, 102, blue, true),
    ("BEB", 790, 455, 86, blue, false), ("CHS", 810, 395, 105, red, false),
    ("CDX", 855, 415, 93, blue, false), ("KHV", 905, 440, 99, blue, false),
    ("CHB", 760, 400, 103, red, false), ("JPT", 955, 390, 104, red, false),
    ("ACB", 350, 390, 96, blue, false), ("GWD", 370, 430, 113, blue, false),
    ("MSL", 350, 480, 85, blue, false), ("ESN", 475, 505, 99, blue, false),
    ("YRI", 480, 555, 108, red, false), ("LWK", 650, 495, 99, red, false),
  )
  for (name, x, y, n, col, dashed) in pop {
    if dashed {
      // 虚线圆：用多段短线近似
      let r = 20
      for i in range(16) {
        let a0 = i * 22.5deg
        let a1 = (i + 0.55) * 22.5deg
        ln((x + r * calc.cos(a0), y + r * calc.sin(a0)), (x + r * calc.cos(a1), y + r * calc.sin(a1)), stroke: st(bluec, 0.7pt))
      }
    } else {
      circle(x, y, 20, fill: col, stroke: st(if col == red { redc } else { bluec }, 0.7pt))
    }
    txt(x, y - 1, str(n), size: 5.2pt, fill: rgb("#222222"))
    txt(x, y - 32, name, size: 5.4pt, weight: "bold")
    circle(x + 12, y + 32 + 4, 4.5, fill: ink)
    ln((x, y + 20), (x + 10, y + 28), stroke: st(ink, 0.6pt))
  }
})
