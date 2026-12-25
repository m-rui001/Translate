// ============================================================
//  图：本体感觉在脊髓中的传导束（FoN_OER_28-3_Proprioception-Spinal-Cord，1281x~550）
//  左：颈髓（背侧脊髓小脑束绿色、腹侧脊髓小脑束青绿）；
//  右：胸髓（Clarke 核红色）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 脊髓横断面
#let cord-section(cx, cy, r: 130) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 2.4pt + black)
  // 灰质蝴蝶（灰色）
  let w = r * 0.28
  let h = r * 0.46
  draw.line(..(P(cx - w, cy - h), P(cx - w * 0.25, cy - h * 0.45), P(cx, cy - h * 0.2), P(cx + w * 0.25, cy - h * 0.45), P(cx + w, cy - h), P(cx + w * 1.25, cy + h * 0.2), P(cx + w * 0.75, cy + h * 0.55), P(cx, cy + h * 0.25), P(cx - w * 0.75, cy + h * 0.55), P(cx - w * 1.25, cy + h * 0.2)), close: true, fill: rgb("#b0b0b0"), stroke: 1.8pt + black)
  // 中央管
  draw.circle(P(cx, cy), radius: 0.05, fill: white, stroke: 1pt + black)
  // 前正中裂
  draw.line(P(cx, cy + h * 0.25), P(cx, cy + r * 0.95), stroke: 2pt + black)
  // 后正中沟
  draw.line(P(cx, cy - r * 0.95), P(cx, cy - h * 0.2), stroke: 2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // ---------- 左：颈髓 ----------
  T(P(360, 60), [颈段], size: 12pt)
  cord-section(380, 300, r: 130)
  // 背侧脊髓小脑束（绿色，位于背外侧表面）
  draw.arc(P(380, 300), start: 140deg, stop: 220deg, radius: 132 * u, stroke: 12pt + rgb("#5a9a5a"))
  // 腹侧脊髓小脑束（青绿色，位于腹外侧）
  draw.arc(P(380, 300), start: 195deg, stop: 250deg, radius: 128 * u, stroke: 12pt + rgb("#2f8f8a"))
  // 标签
  T(P(170, 155), [背侧], size: 11pt, anchor: "end")
  T(P(170, 183), [脊髓小脑], size: 11pt, anchor: "end")
  T(P(170, 211), [束], size: 11pt, anchor: "end")
  ARR(P(175, 175), P(320, 190), stroke: 0.9pt + black, scale: 0.42)
  T(P(160, 430), [腹侧], size: 11pt, anchor: "end")
  T(P(160, 458), [脊髓小脑], size: 11pt, anchor: "end")
  T(P(160, 486), [束], size: 11pt, anchor: "end")
  ARR(P(165, 440), P(320, 420), stroke: 0.9pt + black, scale: 0.42)

  // ---------- 右：胸髓 ----------
  T(P(1000, 60), [胸段], size: 12pt)
  cord-section(1000, 300, r: 130)
  // Clarke 核（红色，位于背角内侧基底部）
  draw.circle(P(1000, 250), radius: (22 * u, 16 * u), fill: rgb("#d63a3a"), stroke: 1.4pt + black)
  T(P(1010, 500), [克拉克], size: 11pt)
  T(P(1010, 528), [核团], size: 11pt)
  ARR(P(1000, 485), P(1000, 268), stroke: 0.9pt + black, scale: 0.42)
})
