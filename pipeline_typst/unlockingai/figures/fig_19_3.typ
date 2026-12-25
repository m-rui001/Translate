// =====================================================================
// 图 19.3  能量核算算法伪代码（record_energy_cost）
// 原图：fig_19_3.png（972×591 px）。代码清单以等宽字体逐行重排；
// 算法逻辑：按能量消耗速率与功率变化记录能量成本。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 972
#let H = 591
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Consolas", "Courier New"), size: 8.5pt, lang: "zh")

#let lines = (
  "def record_energy_cost(dT, E, P, E_0, E_min, E_max, rate):",
  "    # dT: elapsed time; E: current energy; P: current power",
  "    # E_0: initial energy; rate: cost per unit energy",
  "    cost = 0.0",
  "    if E < E_min:",
  "        # energy requirement lower than minimum",
  "        cost = (E_min - E) * rate",
  "    elif E > E_max:",
  "        # energy requirement higher than maximum",
  "        cost = (E - E_max) * rate",
  "    else:",
  "        # energy requirement within bounds",
  "        cost = (P - P_0) * dT * rate",
  "    return cost",
  "",
  "def account_energy(E, P, dT, E_min, E_max, rate):",
  "    E_next = E + P * dT",
  "    if E_next < E_min:",
  "        E_next = E_min",
  "    elif E_next > E_max:",
  "        E_next = E_max",
  "    return E_next",
)

#canvas({
  draw.rect(P(0, 0), P(972, 591), fill: white, stroke: none)
  for (i, ln) in lines.enumerate() {
    let yy = 26 + i * 24
    draw.content(P(34, yy), text(size: 7.5pt, fill: luma(110))[#(i + 1)], anchor: "east")
    draw.content(P(48, yy), text(size: 8.5pt, raw(ln)), anchor: "west")
  }
})
