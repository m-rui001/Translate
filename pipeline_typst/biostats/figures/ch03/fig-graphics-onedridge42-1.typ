// 图 3.22 —— 多样本表达值的密集脊线图（原图 560×720，ggplot 风格）
// 约 50 条灰色填充、黑色描边的脊线纵向堆叠；x=value（13–15）。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 720
#let u = 9 / W
#let rnd(i, k) = {
  let s = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 118
  let px1 = 508
  let py0 = 28
  let py1 = 630
  let x(v) = px0 + (v - 13.0) / 2.0 * (px1 - px0)
  gpanel(P, px0, py0, px1, py1, xg: (x(13.0), x(13.5), x(14.0), x(14.5), x(15.0)))
  let n = 48
  let step = (py1 - py0 - 20) / n
  // 从下往上绘制
  for i in range(n) {
    let idx = n - 1 - i
    let b = py1 - 8 - i * step
    let mu = 14.45 + (rnd(idx, 1) - 0.5) * 0.55
    let sd = 0.20 + 0.08 * rnd(idx, 2)
    let amp = 0.70 + 0.35 * rnd(idx, 3)
    let pts = ()
    for k in range(0, 101) {
      let v = 13.0 + k * 2.0 / 100
      let d = amp * calc.exp(-0.5 * calc.pow((v - mu) / sd, 2)) + 0.25 * calc.exp(-0.5 * calc.pow((v - 14.0) / 0.3, 2))
      pts.push((x(v), b - d * step * 1.45))
    }
    let poly = ((x(13.0), b),) + pts + ((x(15.0), b),)
    ln(P, poly, closed: true, fill: rgb("#BDBDBD"), paint: black, sw: 0.9pt)
    seg(P, px0, b, px1, b, paint: black, sw: 0.7pt)
  }
  for v in (13.0, 13.5, 14.0, 14.5, 15.0) { t(P, x(v), py1 + 18, str(v), size: 9pt, anchor: "center") }
  t(P, 310, 680, "值", size: 11pt, anchor: "center")
}, size: 8pt)
