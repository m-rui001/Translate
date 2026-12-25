// 图 2.13 —— Kozak 基序的序列标识图（原图 800×800，ggplot 风格）
// 9 个位置上按概率堆叠 A/C/G/T 字母（高度 = 该位置出现概率）；字母颜色：G 黄、A 绿、T 红、C 蓝。
#import "/figures/_vec_common.typ": *
#let W = 800
#let H = 800
#let u = 8 / W
#let cG = rgb("#F2C71B")
#let cA = rgb("#2E9E32")
#let cT = rgb("#E45A5A")
#let cC = rgb("#3B6FD4")

// 每个位置自下而上的 (字母, 高度) 堆叠（按原图目测）
#let stacks = (
  (("C", 0.13), ("T", 0.22), ("A", 0.33), ("G", 0.32)),
  (("A", 0.29), ("C", 0.27), ("G", 0.24), ("T", 0.20)),
  (("T", 0.10), ("C", 0.25), ("A", 0.27), ("G", 0.38)),
  (("A", 0.24), ("G", 0.22), ("T", 0.22), ("C", 0.32)),
  (("T", 0.28), ("A", 0.18), ("G", 0.24), ("C", 0.30)),
  (("T", 0.10), ("A", 0.90)),
  (("G", 0.10), ("T", 0.90)),
  (("C", 0.08), ("G", 0.92)),
  (("A", 0.18), ("C", 0.27), ("G", 0.55)),
)

#let colof(ch) = if ch == "G" { cG } else if ch == "A" { cA } else if ch == "T" { cT } else { cC }

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 680
  let by0 = 80
  let by1 = 600
  let y(v) = by1 - v * (by1 - by0)
  let xc(i) = 170 + (i - 1) * 58
  // 灰色面板与白色网格线（ggplot 风格）
  gpanel(P, bx0, by0, bx1, by1, xg: (), yg: (y(0.2), y(0.4), y(0.6), y(0.8), y(1.0)))
  // y 轴刻度 0.0..1.0
  for i in range(6) {
    let v = i * 0.2
    seg(P, bx0, y(v), bx0 - 6, y(v), sw: 0.8pt)
    t(P, bx0 - 10, y(v), if v == 0 { "0.0" } else { "0." + str(i * 2) }, size: 9pt, anchor: "center", rot: 90deg)
  }
  // x 轴位置标签 1..9
  for i in range(1, 10) {
    seg(P, xc(i), by1, xc(i), by1 + 7, sw: 0.8pt)
    t(P, xc(i), by1 + 20, str(i), size: 9.5pt, anchor: "center")
  }
  // 堆叠字母
  for i in range(1, 10) {
    let st = stacks.at(i - 1)
    let base = 0.0
    for (ch, hh) in st {
      let y0 = y(base)
      let y1 = y(base + hh)
      let segpx = y0 - y1
      let cy = (y0 + y1) / 2
      // 字母高度按该段像素高度换算为 pt，使字形填满该段
      let fs = segpx * 0.30
      draw.content(P(xc(i), cy), anchor: "center", text(size: fs * 1pt, fill: colof(ch), weight: "bold", font: ("Arial", "Noto Sans SC"), ch))
      base = base + hh
    }
  }
  t(P, 405, 700, "位置", size: 12pt, anchor: "center")
  t(P, 45, 340, "概率", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
