// =====================================================================
// 图 11.7  单元调谐 (νx, νy) 随束流能量增加而减小（νx–νy 共振图）
// 原图：fig_11_6.png（709×464 px）
// 0–0.5 方格内画 n 阶共振线，红色菱形为 10→5 GeV 的工作点轨迹。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(709, 464, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")

#context canvas({
  rect(0, 0, 709, 464, fill: white, stroke: none)
  let x0 = 54
  let x1 = 658
  let y0 = 8
  let y1 = 433
  let U = x1 - x0
  let V = y1 - y0
  let PX(nx) = x0 + nx * U
  let PY(ny) = y1 - ny * V

  // 共振线（ν 平面 0–0.5）：竖线、横线、对角线
  let res = st(ink, 0.9pt)
  // νx = 常数（1/2, 1/3, 2/5, 1/4, 3/5）
  for mx in (0.2, 0.25, 1 / 3, 0.4, 0.45, 0.5) {
    ln((PX(mx), y0), (PX(mx), y1), stroke: res)
  }
  // νy = 常数
  for my in (0.25, 0.5) {
    ln((x0, PY(my)), (x1, PY(my)), stroke: res)
  }
  // 共振线网络：端点（νx, νy）与原图逐线对应
  let segs = (
    ((0.0, 0.0), (0.5, 0.5)), ((0.0, 0.5), (0.5, 0.0)),
    ((0.0, 0.5), (0.5, 0.25)), ((0.0, 0.25), (0.5, 0.5)),
    ((0.0, 0.0), (0.5, 0.25)), ((0.0, 0.25), (0.5, 0.0)),
    ((0.0, 0.5), (0.25, 0.0)), ((0.25, 0.0), (0.5, 0.5)),
    ((0.0, 0.25), (0.25, 0.0)), ((0.0, 0.0), (0.25, 0.5)),
    ((0.25, 0.0), (0.5, 0.25)), ((0.25, 0.5), (0.5, 0.25)),
    ((0.0, 0.5), (1 / 3, 0.0)), ((1 / 3, 0.0), (0.5, 0.5)),
    ((0.0, 0.25), (1 / 3, 0.0)), ((0.0, 0.0), (1 / 3, 0.5)),
    ((0.0, 0.5), (0.5, 1 / 3)), ((0.0, 1 / 3), (0.5, 0.5)),
    ((0.0, 0.0), (0.5, 1 / 3)),
  )
  for sg in segs {
    ln((PX(sg.at(0).at(0)), PY(sg.at(0).at(1))), (PX(sg.at(1).at(0)), PY(sg.at(1).at(1))), stroke: res)
  }

  // 红色菱形工作点（能量从 10 GeV 到 5 GeV，ν 增大）
  let pts = (
    (0.20, 0.075), (0.21, 0.085), (0.215, 0.095), (0.225, 0.105), (0.235, 0.112),
    (0.245, 0.125), (0.252, 0.135), (0.262, 0.142), (0.275, 0.155), (0.282, 0.160),
    (0.300, 0.172), (0.310, 0.193), (0.342, 0.220), (0.395, 0.262),
  )
  for p in pts {
    let cx = PX(p.at(0))
    let cy = PY(p.at(1))
    let r = 5.2
    pl(((cx, cy - r), (cx + r, cy), (cx, cy + r), (cx - r, cy)), fill: rgb("#e04a3a"), stroke: rgb("#b02a1a"), close: true)
  }

  // 方框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 1.1pt)
  for i in range(0, 6) {
    let v = i * 0.1
    ln((PX(v), y1), (PX(v), y1 - 8), stroke: 1pt)
    ln((x0, PY(v)), (x0 + 8, PY(v)), stroke: 1pt)
    txt(PX(v), y1 + 23, calc.round(v, digits: 1), size: 8.8pt)
    txt(x0 - 22, PY(v), calc.round(v, digits: 1), size: 8.8pt)
  }
  // 轴内标签
  txt(PX(0.08), PY(0.38), [ν_y], size: 12pt)
  txt(PX(0.42), PY(0.035), [ν_x], size: 12pt)
  txt(PX(0.38), PY(0.287), [5 GeV], size: 12pt)
  txt(PX(0.26), PY(0.052), [10 GeV], size: 12pt)
})
