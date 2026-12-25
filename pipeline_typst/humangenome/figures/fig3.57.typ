// 图 3.57 —— 杂合度(A)与 10 kb 距离 LD(B)随距东非地理距离的下降
// 原图 832×363
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 832
#let H = 363
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#222222")
  let cols = (
    ("非洲", rgb("#e87a2a")), ("中东", rgb("#e8c020")), ("欧洲", rgb("#2a90a8")), ("中南亚", rgb("#e02020")),
    ("东亚", rgb("#e890c0")), ("大洋洲", rgb("#6a8a5a")), ("美洲", rgb("#8a5a6a")),
  )
  // 面板助手
  let panel(ox, oy, pw, ph, title, ylab, ymin, ymax, yticks, slope, intercept, data) = {
    txt(ox + pw / 2, 18, title, size: 10.5pt, weight: "bold")
    rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 0.8pt))
    let tx(d) = ox + d / 26 * pw
    let ty(v) = oy - (v - ymin) / (ymax - ymin) * ph
    for i in range(6) {
      let x = tx(i * 5)
      ln((x, oy), (x, oy + 4), stroke: st(o, 0.7pt))
      txt(x, oy + 14, str(i * 5), size: 8pt)
    }
    for (i, v) in yticks.enumerate() {
      let y = ty(v)
      ln((ox, y), (ox - 4, y), stroke: st(o, 0.7pt))
      txt(ox - 7, y, str(v), size: 8pt, anchor: "east")
    }
    txt(ox - 34, oy - ph / 2, ylab, size: 9pt, angle: 90deg)
    txt(ox + pw / 2, oy + 36, "距东非的地理距离\n（10³ km）", size: 9pt)
    // 回归线
    ln((tx(0), ty(intercept)), (tx(25), ty(intercept + slope * 25)), stroke: st(o, 0.8pt))
    for (d, v, ci) in data {
      circle(tx(d), ty(v), 4.5, fill: cols.at(ci).at(1), stroke: st(o, 0.5pt))
    }
  }
  // A 数据（近似原图）簇：Africa(1-4, .72-.77), ME (2-3,.71-.74), Europe(3.5-5.5,.70-.74), CSA(5.5-7,.70-.73), EA(7-11,.69-.72), Oceania(15-16,.67), Americas(17-24,.50-.68)
  let dA = (
    (1.0,0.730,0),(1.4,0.760,0),(1.8,0.745,0),(2.2,0.765,0),(2.6,0.750,0),(3.0,0.760,0),(3.4,0.740,0),(3.8,0.752,0),(4.2,0.730,0),(1.2,0.712,1),(2.0,0.760,1),(2.6,0.722,1),(3.2,0.715,1),(3.4,0.712,2),(4.0,0.722,2),(4.5,0.730,2),(5.0,0.705,2),(5.5,0.700,3),(5.8,0.715,3),(6.0,0.690,3),(6.4,0.680,3),(6.8,0.698,3),(7.5,0.700,4),(8.0,0.705,4),(8.6,0.708,4),(9.4,0.698,4),(10.2,0.712,4),(15.0,0.672,5),(15.6,0.668,5),(18.0,0.612,6),(20.0,0.668,6),(23.5,0.618,6),(23.8,0.548,6),(24.0,0.510,6)
  )
  panel(35, 190, 355, 140, "A. 短串联重复的平均杂合度", "杂合度", 0.45, 0.8, (0.5, 0.6, 0.7, 0.8), -0.0095, 0.765, dA)
  // 图例
  for (i, (name, col)) in cols.enumerate() {
    circle(50, 215 + i * 11, 3.5, fill: col, stroke: o)
    txt(57, 215 + i * 11, name, size: 7pt, anchor: "west")
  }
  // B 数据
  let dB = (
    (1.5,0.240,0),(2.0,0.245,0),(2.5,0.230,0),(3.0,0.250,0),(3.5,0.248,0),(4.0,0.242,0),(4.5,0.236,1),(2.5,0.285,1),(3.0,0.300,1),(3.4,0.295,2),(4.0,0.290,2),(5.0,0.300,2),(5.2,0.320,2),(5.6,0.325,3),(6.0,0.318,3),(6.0,0.300,3),(4.0,0.265,4),(7.0,0.320,4),(8.0,0.330,4),(9.0,0.360,4),(13.2,0.415,5),(15.2,0.420,5),(17.5,0.435,6),(20.0,0.375,6),(22.8,0.440,6)
  )
  panel(450, 190, 355, 140, "B. 10 kb 处 SNP 间的平均 LD（r²）", "10 kb 处的\n连锁不平衡（r²）", 0.2, 0.5, (0.2, 0.3, 0.4, 0.5), 0.0088, 0.238, dB)
})
