// ============================================================
//  图：影响递质清除的药物（FoN_OER_14-3_Termination-Drug-Effects，1281x592）
//  左：对照（重摄取与降解）；右：可卡因阻断重摄取、MAOI 抑制降解、
//  有机磷抑制突触间隙中的降解酶。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 592 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let nt(x, y) = draw.circle(P(x, y), radius: 0.075, fill: rgb("#3fa9d8"), stroke: 0.7pt + DBLUE)
// 单个突触间隙面板
#let panel(x0, drug: false) = {
  // 突触前末梢（左侧开口囊袋）
  draw.bezier(P(x0 + 30, 120), P(x0 + 200, 80), P(x0 + 100, 85), P(x0 + 160, 80), stroke: 2pt + black)
  draw.bezier(P(x0 + 200, 80), P(x0 + 215, 220), P(x0 + 218, 140), P(x0 + 220, 180), stroke: 2pt + black)
  draw.bezier(P(x0 + 215, 220), P(x0 + 200, 300), P(x0 + 214, 260), P(x0 + 208, 285), stroke: 2pt + black)
  draw.bezier(P(x0 + 200, 300), P(x0 + 220, 380), P(x0 + 205, 340), P(x0 + 215, 365), stroke: 2pt + black)
  draw.bezier(P(x0 + 220, 380), P(x0 + 190, 500), P(x0 + 218, 450), P(x0 + 208, 485), stroke: 2pt + black)
  draw.bezier(P(x0 + 190, 500), P(x0 + 30, 480), P(x0 + 120, 498), P(x0 + 70, 492), stroke: 2pt + black)
  draw.bezier(P(x0 + 30, 480), P(x0 + 10, 350), P(x0 + 18, 420), P(x0 + 12, 390), stroke: 2pt + black)
  draw.bezier(P(x0 + 10, 350), P(x0 + 15, 220), P(x0 + 8, 290), P(x0 + 10, 255), stroke: 2pt + black)
  // 重摄取转运体（上方膜）
  draw.rect(P(x0 + 150, 70), P(x0 + 190, 110), fill: rgb("#e8e6a0"), stroke: 1.2pt + rgb("#8a8a20"), radius: 0.05)
  // 降解酶（黑色 Y 形）与箭头
  draw.bezier(P(x0 + 40, 175), P(x0 + 70, 180), P(x0 + 55, 180), P(x0 + 65, 180), stroke: 1.4pt + black)
  draw.bezier(P(x0 + 65, 180), P(x0 + 95, 200), P(x0 + 80, 190), P(x0 + 90, 196), stroke: 1.4pt + black)
  draw.bezier(P(x0 + 65, 180), P(x0 + 90, 160), P(x0 + 80, 172), P(x0 + 86, 166), stroke: 1.4pt + black)
  draw.rect(P(x0 + 68, 168), P(x0 + 92, 192), fill: rgb("#3a3a3a"), stroke: 0.8pt + black, radius: 0.03)
  // 间隙中的酶（Y 形，突触后膜左侧）
  draw.line(P(x0 + 320, 270), P(x0 + 320, 310), stroke: 2.4pt + rgb("#4a4a4a"))
  draw.line(P(x0 + 320, 270), P(x0 + 306, 250), stroke: 2.4pt + rgb("#4a4a4a"))
  draw.line(P(x0 + 320, 270), P(x0 + 334, 250), stroke: 2.4pt + rgb("#4a4a4a"))
  // 突触后膜与受体
  draw.line(P(x0 + 440, 90), P(x0 + 430, 480), stroke: 2.2pt + black)
  for y in (160, 240, 320, 400) {
    draw.rect(P(x0 + 420, y - 16), P(x0 + 440, y + 16), fill: LORANGE, stroke: 1pt + ORANGE, radius: 0.04)
    draw.line(P(x0 + 420, y), P(x0 + 440, y), stroke: 0.7pt + BROWN)
  }
  // 间隙递质与标签
  nt(x0 + 240, 150)
  nt(x0 + 255, 230)
  nt(x0 + 245, 320)
  T(P(x0 + 245, 45), [重摄取], size: 9.5pt)
  T(P(x0 + 50, 215), [降解], size: 9.5pt)
  T(P(x0 + 320, 430), [降解], size: 9.5pt)
  T(P(x0 + 160, 520), [突触前膜], size: 9.5pt)
  T(P(x0 + 400, 530), [带受体的突触后膜], size: 9.5pt)
  if drug {
    // 可卡因（粉色块）阻断重摄取转运体
    draw.rect(P(x0 + 155, 60), P(x0 + 185, 82), fill: rgb("#d64d9a"), stroke: 0.9pt + black, radius: 0.05)
    T(P(x0 + 250, 70), [例: 可卡因], size: 9.5pt, anchor: "start")
    ARR(P(x0 + 205, 80), P(x0 + 185, 82), stroke: 0.9pt + black, scale: 0.4)
    // MAOI 抑制降解酶
    draw.rect(P(x0 + 60, 175), P(x0 + 100, 195), fill: rgb("#c98a3a"), stroke: 0.8pt + black, radius: 0.04)
    T(P(x0 + 100, 245), [例: MAOI], size: 9.5pt, anchor: "start")
    // 有机磷抑制间隙酶
    draw.circle(P(x0 + 320, 232), radius: 0.14, fill: YELLOW, stroke: 1pt + black)
    T(P(x0 + 345, 255), [例: 有机磷], size: 9.5pt, anchor: "start")
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 592), fill: white, stroke: none)
  panel(0, drug: false)
  draw.line(P(610, 20), P(610, 555), stroke: 1pt + black)
  panel(620, drug: true)
})
