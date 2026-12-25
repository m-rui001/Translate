// 图 3.40 —— 在 darkorange3、white、darkblue 之间插值的准连续配色（原图 480×112）
// 水平渐变色带：左端深橙 → 中间白 → 右端深蓝。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 112
#let u = 8 / W

// 手工线性插值两段：橙→白（t 0..0.5），白→蓝（t 0.5..1）
#let mixc(c1, c2, t) = rgb(
  int(calc.round(c1.at(0) + (c2.at(0) - c1.at(0)) * t)),
  int(calc.round(c1.at(1) + (c2.at(1) - c1.at(1)) * t)),
  int(calc.round(c1.at(2) + (c2.at(2) - c1.at(2)) * t)),
)

#fig(W, H, u, P => {
  let orange = (205, 102, 0)
  let white = (255, 255, 255)
  let blue = (0, 0, 139)
  let x0 = 14
  let x1 = 466
  let y0 = 15
  let y1 = 96
  let n = 180
  for i in range(n) {
    let t = i / (n - 1)
    let c = if t < 0.5 { mixc(orange, white, t * 2) } else { mixc(white, blue, (t - 0.5) * 2) }
    let xa = x0 + (x1 - x0) * i / n
    let xb = x0 + (x1 - x0) * (i + 1.5) / n
    box(P, xa, y0, xb, y1, fill: c, paint: none)
  }
  box(P, x0, y0, x1, y1, paint: black, sw: 1pt)
}, size: 8pt)
