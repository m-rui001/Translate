// =====================================================================
// 图 6.5 —— 模型降阶验证：(a)(b) 位移/载荷误差范数与输出 y(t_k) 的时间历程
// 原图：figures/fig06-05.png（997×725）
// 说明：左轴 0~15 N（实线/点线），右轴 mm（虚线）；横轴 time step k 0~500。
//       三组曲线按公式近似重建（趋势、峰位与衰减一致）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 790
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let pi = calc.pi
// 面板：oy 为 x 轴基线；yl 左轴 0..15 → 高 hl；yr 右轴 0..ymax → 同高
#let panel(ox, oy, pw, ph, ymax, uid) = {
  let X(k) = ox + k / 500 * pw
  let YL(v) = oy - v / 15 * ph
  let YR(v) = oy - v / ymax * ph
  draw.line(P(ox, oy), P(ox + pw, oy), stroke: st(1pt, black))
  draw.line(P(ox, oy), P(ox, oy - ph), stroke: st(1pt, black))
  draw.line(P(ox + pw, oy), P(ox + pw, oy - ph), stroke: st(1pt, black))
  // x 刻度
  for k in range(0, 501, step: 50) {
    draw.line(P(X(k), oy), P(X(k), oy + 8), stroke: st(0.7pt, black))
    txt(X(k), oy + 28, str(k), size: 11.5pt)
  }
  // 左 y 刻度 0,5,10,15
  for v in (0, 5, 10, 15) {
    draw.line(P(ox, YL(v)), P(ox - 8, YL(v)), stroke: st(0.7pt, black))
    txt(ox - 26, YL(v) - 6, str(v), size: 11.5pt)
  }
  // 右 y 刻度
  if uid == "a" {
    for v in (0, 200, 400, 600) {
      draw.line(P(ox + pw, YR(v)), P(ox + pw + 8, YR(v)), stroke: st(0.7pt, black))
      txt(ox + pw + 32, YR(v) - 4, str(v), size: 11.5pt)
    }
  } else {
    for v in (0, 10, 20) {
      draw.line(P(ox + pw, YR(v)), P(ox + pw + 8, YR(v)), stroke: st(0.7pt, black))
      txt(ox + pw + 26, YR(v) - 4, str(v), size: 11.5pt)
    }
  }
  txt(ox + pw / 2, oy + 62, [时间步 $k$], size: 13pt, style: "italic")

  // 曲线
  let draw-fn(fn, ymap, t: 1pt, col: black, dash: none, n: 2000) = {
    let pts = ()
    for i in range(0, n) {
      let k = i * 500 / (n - 1)
      pts.push(P(X(k), ymap(fn(k))))
    }
    draw.line(..pts, stroke: (paint: col, thickness: t, dash: dash))
  }
  if uid == "a" {
    // 实线：衰减振荡（|sin| 包络近似）
    draw-fn(k => 4.2 * calc.exp(-k / 230) * (0.62 + 0.38 * calc.abs(calc.sin(k * 0.056 + 0.6))) + 0.3 * calc.exp(-k / 500), YL, t: 1.1pt)
    // 点线：趋于饱和
    draw-fn(k => 14.4 * (1 - calc.exp(-k / 130)), YL, t: 1.1pt, dash: (1.2pt, 3pt))
    // 虚线：振荡渐增（右轴）
    draw-fn(k => 1.3 + 0.024 * k + 2.2 * calc.abs(calc.sin(k * 0.055)) * calc.min(1, k / 90), YR, t: 1.1pt, dash: (5pt, 4pt))
    draw.content(P(ox - 78, oy - ph / 2), text(size: 13pt)[#rotate(-90deg, reflow: true)[$|delta p(t)|_(L^2)$ in N]], anchor: "center", padding: 0pt)
    draw.content(P(ox + pw + 74, oy - ph / 2), text(size: 13pt)[#rotate(-90deg, reflow: true)[$|||y(t_k)|||_(L^2)$ in mm]], anchor: "center", padding: 0pt)
    txt(ox + pw / 2, oy + 108, [(a)], size: 13pt)
  } else {
    draw-fn(k => 5.2 * calc.exp(-k / 55) * (0.72 + 0.28 * calc.abs(calc.sin(k * 0.075 + 0.4))) + 0.9 * calc.exp(-k / 45) * calc.abs(calc.sin(k * 0.028)), YL, t: 1.1pt)
    draw-fn(k => 14.5 * (1 - calc.exp(-k / 26)), YL, t: 1.1pt, dash: (1.2pt, 3pt))
    draw-fn(k => 4.6 + 1.8 * (1 - calc.exp(-k / 35)) + 2.4 * calc.abs(calc.sin(k * 0.05)) * (0.8 + 0.55 * calc.sin(k * 0.022 + 0.4)), YR, t: 1.1pt, dash: (5pt, 4pt))
    draw.content(P(ox - 78, oy - ph / 2), text(size: 13pt)[#rotate(-90deg, reflow: true)[$|delta p(t_k)|$ in N]], anchor: "center", padding: 0pt)
    draw.content(P(ox + pw + 80, oy - ph / 2), text(size: 13pt)[#rotate(-90deg, reflow: true)[$|||y(t_k)|||_(L^2)$ in mm]], anchor: "center", padding: 0pt)
    txt(ox + pw / 2, oy + 102, [(b)], size: 13pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部总图例（线型说明）
  draw.content(P(500, 20), text(size: 10pt)[(—)  $|delta p(t_k)|$（N）,   (---)  $|||y(t_k)|||_(L^2)$（mm）], anchor: "center", padding: 0pt)
  panel(116, 286, 750, 240, 600, "a")
  panel(116, 638, 750, 240, 30, "b")
})
