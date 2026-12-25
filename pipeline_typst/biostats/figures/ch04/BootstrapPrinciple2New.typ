// 图 4.x —— 自助法原理示意（深色背景版本，原图 3678×2599）
// 与 BootstrapPrincipleNew 同构图，背景为深绿灰色；灰色纸叠 + 指向 ζ 重抽样标签的曲线。
#import "/figures/_vec_common.typ": *
#let W = 3678
#let H = 2599
#let u = 14 / W

#fig(W, H, u, P => {
  box(P, 0, 0, W, H, fill: rgb("#435B4B"), paint: none)
  let sw = 660
  let sh = 1320
  for kk in range(5) {
    let k = 4 - kk
    let x0 = 40 + k * 118
    let y0 = 1110 - k * 118
    box(P, x0, y0, x0 + sw, y0 + sh, fill: rgb("#BDBDBD"), paint: rgb("#202020"), sw: 4pt)
    box(P, x0 + sw, y0 + 18, x0 + sw + 26, y0 + sh + 18, fill: rgb("#777777"), paint: none)
    box(P, x0 + 26, y0 + sh, x0 + sw + 26, y0 + sh + 22, fill: rgb("#888888"), paint: none)
  }
  t(P, 1010, 380, "F", size: 22pt, anchor: "center", style: "italic")
  for k in range(4) {
    let tx = 150 + k * 118
    let ty = 1110 - k * 118
    let pts = ((820, 400), (760, 520), (tx + 160, ty - 30), (tx + 200, ty + 10))
    parrow(P, pts, paint: rgb("#111111"), sw: 3pt, hs: 16)
  }
  let labels = (("5", 300), ("1", 720), ("2", 1130), ("3", 1600), ("4", 2060))
  for (idx, ly) in labels {
    seg(P, 2520, ly - 10, 2620, ly - 12, paint: rgb("#111111"), sw: 2pt)
    t(P, 2640, ly, "ζ", size: 15pt, anchor: "start", style: "italic")
    t(P, 2700, ly + 14, idx, size: 9pt, anchor: "start")
    draw.circle(P(2618, ly - 12), radius: 7 * u, fill: rgb("#111111"), stroke: none)
  }
  let anchors = ((1172, 760), (1054, 950), (936, 1180), (818, 1580), (700, 2140))
  for (ai, (ax, ay)) in anchors.enumerate() {
    let (_, ly) = labels.at(ai)
    let pts = (bezpts((ax, ay), (ax + 260, ay - 120), (2050, ly - 220), (2618, ly - 12), n: 26))
    ln(P, pts, paint: rgb("#111111"), sw: 2.2pt)
  }
}, size: 8pt)
