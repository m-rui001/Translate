// 图 3.20 —— 时间切片上的基因谱系：祖先、现代样本与跨代数基因拷贝
// 原图 1568×647 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 647
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bl = rgb("#3a3ad0")
  let rd = rgb("#f07060")
  let gy = rgb("#b8b8b8")
  let w = 4pt
  let hd = ("Segoe Print", "Comic Sans MS")
  txt(20, 30, "过去", size: 11.8pt, font: hd)
  txt(10, 300, "时间", size: 12.7pt, font: hd)
  txt(15, 620, "现在", size: 11.8pt, font: hd)
  // 时间箭头
  ln((110, 50), (110, 590), stroke: st(o, 5pt))
  arr((110, 590), (110, 620), col: o, t: 5pt, scale: 0.8)
  txt(650, 20, "ANCESTORS", size: 11.8pt, font: hd)
  curve(((800, 40), (840, 30), (870, 35)), stroke: st(o, 2pt), mark: (end: "stealth", scale: 0.5, fill: o))
  txt(980, 590, "PRESENT-DAY", size: 11.8pt, font: hd)
  txt(1030, 625, "SAMPLES", size: 11.8pt, font: hd)
  // 三个时间序列列：每组 4 个平行四边形平面
  let plane(cx, cy, col, dots) = {
    // 平行四边形：左上偏移
    let pts = ((cx - 120, cy - 40), (cx + 100, cy - 70), (cx + 160, cy - 10), (cx - 60, cy + 20))
    pl(pts, fill: gy, stroke: st(o, 5pt), close: true)
    for (dx, dy) in dots {
      circle(cx + dx, cy + dy, 9, fill: col, stroke: none)
    }
  }
  // 列1 蓝
  let dotsp = (
    ((60, -28), (90, -5), (40, -20), (110, -40), (10, -25), (70, -45), (20, -60)),
    ((60, -18), (95, -25), (35, -5), (80, -45), (0, 0), (70, -35), (20, -20)),
    ((60, -30), (100, -15), (30, -20), (75, -40), (5, -25), (55, -42), (15, -5)),
    ((40, -12), (80, -22), (20, 0), (62, -34), (-10, -8), (50, -28), (5, -2)),
  )
  for (i, cy) in (90, 230, 380, 530).enumerate() {
    plane(300, cy, bl, dotsp.at(i))
  }
  // 列2 蓝（更复杂）
  let dots2 = (
    ((45, -22), (80, -45), (55, -12), (20, -28), (90, -15), (35, -48), (70, -20), (10, -40)),
    ((55, -20), (85, -38), (50, -8), (25, -25), (88, -10), (40, -40), (65, -18), (20, -35)),
    ((30, -10), (70, -30), (10, -2), (50, -25), (85, -18), (30, -35), (60, -8), (5, -15)),
    ((45, -8), (80, -28), (20, 0), (60, -22), (90, -12), (40, -30), (70, -5), (15, -18)),
  )
  for (i, cy) in (90, 230, 380, 530).enumerate() {
    plane(620, cy, bl, dots2.at(i))
  }
  // 列3 红
  let dots3 = (
    ((30, -20), (60, -30), (15, -10), (55, -40), (80, -25)),
    ((40, -15), (75, -30), (20, -5), (65, -38), (90, -22)),
    ((35, -10), (70, -25), (15, -2), (60, -32), (85, -18)),
    ((50, -8), (85, -22), (25, 0), (75, -28), (95, -12)),
  )
  for (i, cy) in (90, 230, 380, 530).enumerate() {
    plane(1010, cy, rd, dots3.at(i))
  }
  // 连接线：让每个点向下连接（用确定性随机父节点）
  let link(planes, xoff, col, npts, dy) = {
    for p in range(3) {
      let y1 = planes.at(p) + dy
      let y2 = planes.at(p + 1) - dy
      for j in range(npts) {
        let u = calc.rem(j * 37 + p * 11, 13) / 13.0
        let v = calc.rem(j * 53 + p * 17 + 3, 13) / 13.0
        let x1 = xoff + (-70 + 130 * u)
        let x2 = xoff + (-60 + 150 * v)
        curve(((x1, y1), (x1 + (x2 - x1) * 0.3, (y1 + y2) / 2), (x2, y2)), stroke: st(col, 2pt))
      }
    }
  }
  link((90, 230, 380, 530), 300, bl, 7, 35)
  link((90, 230, 380, 530), 620, bl, 8, 40)
  link((90, 230, 380, 530), 1010, rd, 5, 40)
  // 底部星状合并
  for j in range(4) {
    curve(((300 - 40 + j * 25, 550), (280 - 20 + j * 15, 600), (290, 625)), stroke: st(bl, 2pt))
  }
})
