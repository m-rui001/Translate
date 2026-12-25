// 图 2.27 —— CpG 岛 / 非 CpG 岛分数的混合分布直方图（原图 640×800，base R 风格）
// 两个平移的正态直方图叠加：红/粉色为 CpG 岛分数（均值约 -0.15），蓝/紫色为非 CpG 岛（均值约 +0.15）。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 800
#let u = 8.5 / W
#let redc = rgb("#F4B1A8")
#let bluec = rgb("#A9ABE5")
#let purple = rgb("#B98BC0")

// 两组直方图的高度（按高斯形状 + 确定性噪声近似原图锯齿）
#let hval(x, mu) = {
  let base = 100 * calc.exp(-0.5 * ((x - mu) / 0.105) * ((x - mu) / 0.105))
  let noise = 1 + 0.10 * calc.sin(x * 83.0) + 0.06 * calc.sin(x * 177.0 + 0.8)
  calc.max(0, base * noise)
}

#fig(W, H, u, P => {
  let x0 = 130
  let y0 = 618 // y=0 基线（柱底）
  let sy = 3.908 // 每频数像素（120 → 469）
  let xp(v) = 350 + v * 487.5
  // 坐标轴（L 形，x 轴线略低于柱底）
  seg(P, x0, y0 + 19, 575, y0 + 19, sw: 0.9pt)
  seg(P, x0, y0 + 19, x0, 140, sw: 0.9pt)
  let bw = 0.02
  // 先画两组柱，再在重叠区画紫色重叠层
  for k in range(25) {
    let xa = -0.42 + k * bw
    let xb = xa + bw
    let ha = hval(xa + bw / 2, -0.15)
    let hb = hval(xa + bw / 2, 0.15)
    if xa >= -0.42 and xb <= 0.18 and ha > 0.5 {
      box(P, xp(xa) + 0.6, y0 - ha * sy, xp(xb) - 0.6, y0, fill: redc, paint: black, sw: 0.5pt)
    }
    if xa >= -0.18 and xb <= 0.45 and hb > 0.5 {
      box(P, xp(xa) + 0.6, y0 - hb * sy, xp(xb) - 0.6, y0, fill: bluec, paint: black, sw: 0.5pt)
    }
  }
  for k in range(25) {
    let xa = -0.18 + k * bw
    let xb = xa + bw
    let ha = hval(xa + bw / 2, -0.15)
    let hb = hval(xa + bw / 2, 0.15)
    let hm = calc.min(ha, hb)
    if hm > 0.5 and xb <= 0.18 {
      box(P, xp(xa) + 0.6, y0 - hm * sy, xp(xb) - 0.6, y0, fill: purple, paint: black, sw: 0.5pt)
    }
  }
  // y 轴刻度 0..120 每 20
  for (v, lab) in ((0, "0"), (20, "20"), (40, "40"), (60, "60"), (80, "80"), (100, "100"), (120, "120")) {
    seg(P, x0, y0 - v * sy, x0 - 9, y0 - v * sy, sw: 0.8pt)
    t(P, x0 - 14, y0 - v * sy, lab, size: 9pt, anchor: "center", rot: 90deg)
  }
  // x 轴刻度 -0.4,-0.2,0.0,0.2,0.4
  for v in (-0.4, -0.2, 0.0, 0.2, 0.4) {
    bx-tick(P, xp(v), y0 + 19, str(v), size: 9pt, tick: 9)
  }
  // 标题与轴标题
  t(P, 352, 58, "scoresCGI 直方图", size: 13pt, weight: "bold", anchor: "center")
  t(P, 352, 735, "scoresCGI", size: 11pt, anchor: "center")
  t(P, 50, 360, "频数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
