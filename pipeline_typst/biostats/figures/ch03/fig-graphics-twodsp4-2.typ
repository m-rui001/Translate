// 图 3.30 —— 二维密度等高线的颜色填充版本（原图 560×560，ggplot 风格）
// 颜色由深蓝到浅黄表示密度水平 level；右侧带连续色条与 0.05/0.10/0.15 刻度。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 8.5 / W

// 密度场：沿左下–右上方向（约 41°）的细长高斯脊 + 右侧较弱的第二峰
#let dens(x, y) = {
  let a = 41 * calc.pi / 180
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  // 主脊：中心 (3.1, 3.4)，长轴 σ=2.1，短轴 σ=0.55
  let u1 = (x - 3.1) * ca + (y - 3.4) * sa
  let v1 = -(x - 3.1) * sa + (y - 3.4) * ca
  let d1 = 0.158 * calc.exp(-0.5 * (calc.pow(u1 / 1.65, 2) + calc.pow(v1 / 0.50, 2)))
  // 第二团块：中心 (7.3, 7.2)，较宽、较弱
  let u2 = (x - 7.3) * ca + (y - 7.2) * sa
  let v2 = -(x - 7.3) * sa + (y - 7.2) * ca
  let d2 = 0.040 * calc.exp(-0.5 * (calc.pow(u2 / 1.15, 2) + calc.pow(v2 / 0.85, 2)))
  // 右上小尾部
  let u3 = (x - 10.6) * ca + (y - 10.3) * sa
  let v3 = -(x - 10.6) * sa + (y - 10.3) * ca
  let d3 = 0.012 * calc.exp(-0.5 * (calc.pow(u3 / 0.8, 2) + calc.pow(v3 / 0.55, 2)))
  d1 + d2 + d3
}

// 颜色映射：0 深蓝 -> 0.06 蓝 -> 0.12 青绿 -> 0.17 浅黄
#let cmap(v) = {
  let t = calc.max(0.0, calc.min(1.0, v / 0.17))
  let stops = ((rgb("#12305A"), 0.0), (rgb("#1F4E8C"), 0.22), (rgb("#2E86C1"), 0.45), (rgb("#6BC5C9"), 0.66), (rgb("#C7E9A0"), 0.84), (rgb("#FFF7B0"), 1.0))
  let c = stops.at(0).at(0)
  for i in range(stops.len() - 1) {
    let (c0, t0) = stops.at(i)
    let (c1, t1) = stops.at(i + 1)
    if t >= t0 and t <= t1 {
      let f = (t - t0) / (t1 - t0)
      c = color.mix((c0, (1 - f) * 100%), (c1, f * 100%))
    }
  }
  c
}

#fig(W, H, u, P => {
  let px0 = 82
  let px1 = 440
  let py0 = 15
  let py1 = 475
  let x(v) = px0 + (v - 1.5) / 11.5 * (px1 - px0)
  let y(v) = py1 - (v - 1.2) / 11.8 * (py1 - py0)
  // 背景：浅灰面板
  box(P, px0 - 20, py0, px1, py1, fill: rgb("#EBEBEB"), paint: none)
  // 网格线
  for v in (5, 10) { seg(P, x(v), py0, x(v), py1, paint: white, sw: 0.7pt) }
  for v in (5, 10) { seg(P, px0 - 20, y(v), px1, y(v), paint: white, sw: 0.7pt) }
  // 填充像素块（分辨率 2 像素一步，仅在密度 > 0.001 处绘制）
  let xv = 1.4
  while xv < 13.4 {
    let yv = 1.0
    while yv < 13.4 {
      let d = dens(xv, yv)
      if d > 0.0012 {
        box(P, x(xv), y(yv + 0.09), x(xv + 0.12), y(yv - 0.09), fill: cmap(d), paint: none)
      }
      yv += 0.095
    }
    xv += 0.11
  }
  // 轴刻度与标签
  for v in (5, 10) { t(P, x(v), py1 + 16, str(v), size: 9.5pt, anchor: "center") }
  for v in (5, 10) { t(P, px0 - 24, y(v), str(v), size: 9.5pt, anchor: "end") }
  t(P, 260, 522, "59 E4.5 (PE)", size: 11pt, anchor: "center")
  t(P, 20, 245, "92 E4.5 (FGF4-KO)", size: 9.5pt, anchor: "center", rot: 90deg)
  // 色条
  let bx = 478
  let by0 = 125
  let by1 = 395
  t(P, bx, by0 - 22, "level", size: 10pt, anchor: "start")
  let n = 40
  for i in range(n) {
    let t = 1 - i / (n - 1)
    box(P, bx, by0 + i * (by1 - by0) / n, bx + 26, by0 + (i + 1) * (by1 - by0) / n, fill: cmap(t * 0.17), paint: none)
  }
  for (lab, tv) in (("0.05", 0.05 / 0.17), ("0.10", 0.10 / 0.17), ("0.15", 0.15 / 0.17)) {
    let yy = by0 + (1 - tv) * (by1 - by0)
    seg(P, bx + 26, yy, bx + 32, yy, paint: black, sw: 0.8pt)
    t(P, bx + 36, yy, lab, size: 8.6pt, anchor: "start")
  }
}, size: 8pt)
