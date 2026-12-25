// ============================================================
//  图：条件性失败范式（ConditionedDefeat-1024x331）
//  三列展示：预条件失败（分别饲养）→ 条件失败（放入resident笼中）→ 测试。
//  每列上下两只小鼠，标注实验鼠与resident鼠的状态。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 331 / 1024 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1024
#let P(x, y) = (x * u, -y * u)
// 画一只俯视小鼠：c 为身体中心，grey 为毛色，tail 为尾巴方向（-1 左，1 右）
#let mouse(cx, cy, grey: rgb("#d9d9d9"), tail: -1) = {
  let k = u
  // 尾巴
  draw.bezier(P(cx + tail * 40, cy + 20), P(cx + tail * 110, cy + 46), P(cx + tail * 60, cy + 30), P(cx + tail * 90, cy + 44), stroke: 1.5pt + black)
  // 身体
  draw.circle(P(cx, cy + 30), radius: (0.43, 0.38), fill: grey, stroke: 1.1pt + black)
  // 头部
  draw.circle(P(cx + tail * -6, cy - 6), radius: (0.30, 0.24), fill: grey, stroke: 1.1pt + black)
  // 两耳
  draw.circle(P(cx - 20, cy - 24), radius: (0.14, 0.11), fill: grey, stroke: 1pt + black)
  draw.circle(P(cx + 20, cy - 24), radius: (0.14, 0.11), fill: grey, stroke: 1pt + black)
  // 眼睛
  draw.circle(P(cx - 14, cy - 8), radius: 0.045, fill: black, stroke: none)
  draw.circle(P(cx + 14, cy - 8), radius: 0.045, fill: black, stroke: none)
  // 胡须
  draw.line(P(cx - 8, cy + 2), P(cx - 30, cy + 6), stroke: 0.5pt + black)
  draw.line(P(cx + 8, cy + 2), P(cx + 30, cy + 6), stroke: 0.5pt + black)
}

// 白色实验鼠与深灰 resident 鼠
#let white = rgb("#f4f4f4")
#let resident = rgb("#6b6b6b")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1024, 331), fill: white, stroke: none)

// ---------- 第一列：预条件失败 ----------
T(P(120, 45), [预条件化挫败], size: 11pt, weight: "bold", anchor: "start")
T(P(120, 80), [动物分笼饲养], size: 9pt, anchor: "start")
mouse(120, 220, grey: white, tail: -1)
T(P(215, 230), [实验], size: 9.5pt, anchor: "start")
mouse(120, 400, grey: resident, tail: -1)
T(P(215, 410), [常驻], size: 9.5pt, anchor: "start")
draw.line(P(430, 20), P(430, 470), stroke: 1pt + black)

// ---------- 第二列：条件失败 ----------
T(P(490, 45), [条件化挫败], size: 11pt, weight: "bold", anchor: "start")
T(P(490, 80), [动物放入常驻鼠笼中], size: 9pt, anchor: "start")
mouse(490, 220, grey: white, tail: -1)
T(P(590, 230), [顺从 /\ 挫败], size: 9.5pt, anchor: "start")
mouse(490, 400, grey: resident, tail: -1)
T(P(590, 410), [攻击], size: 9.5pt, anchor: "start")
draw.line(P(860, 20), P(860, 470), stroke: 1pt + black)

// ---------- 第三列：测试 ----------
T(P(920, 82), [测试], size: 11pt, weight: "bold", anchor: "start")
T(P(920, 115), [动物放入实验鼠笼中], size: 9pt, anchor: "start")
mouse(920, 260, grey: white, tail: -1)
T(P(1000, 270), [顺从], size: 9.5pt, anchor: "start")
mouse(920, 400, grey: rgb("#cfcfcf"), tail: -1)
T(P(1000, 410), [不攻击], size: 9.5pt, anchor: "start")
})
