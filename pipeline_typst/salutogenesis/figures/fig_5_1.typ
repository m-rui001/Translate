// =====================================================================
// 图 5.1 —— 崩溃（breakdown）的四个维度（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_5_1.png（1500×1316 px）
//
// 左侧是对“breakdown”的四句限定语，右侧用大括号分别给出
// A. Pain / B. Functional Limitation / C. Prognostic Implication /
// D. Action Implication 四个维度的等级列表。
// 坐标沿用原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 1316
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#141414")
#let brace-stroke = stroke(paint: c-ink, thickness: 1.4pt)

// 花括号：尖角一侧为 x-nib，端点为 x-tip
#let brace(x-nib, x-tip, y0, y1, nib-left: true) = {
  let h = y1 - y0
  let ym = (y0 + y1) / 2
  let w = x-tip - x-nib
  let xb = x-nib + w * 0.34
  let dh = h * 0.085
  let dm = h * 0.10
  draw.bezier(P(x-tip, y0), P(xb, y0 + dh), P(xb, y0), P(xb, y0 + dh * 0.25), stroke: brace-stroke)
  draw.line(P(xb, y0 + dh), P(xb, ym - dm), stroke: brace-stroke)
  draw.bezier(P(xb, ym - dm), P(x-nib, ym), P(xb, ym - dm * 0.35), P(x-nib, ym), stroke: brace-stroke)
  draw.bezier(P(x-nib, ym), P(xb, ym + dm), P(x-nib, ym), P(xb, ym + dm * 0.35), stroke: brace-stroke)
  draw.line(P(xb, ym + dm), P(xb, y1 - dh), stroke: brace-stroke)
  draw.bezier(P(xb, y1 - dh), P(x-tip, y1), P(xb, y1 - dh * 0.25), P(xb, y1), stroke: brace-stroke)
}

#let txt(body) = text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9pt, fill: c-ink, body)
#let title(body) = text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9pt, style: "italic", fill: c-ink, body)

// 左侧四段文字（左对齐 x=10，逐行绘制）
#let left-lines(x, ys, lines) = {
  for (i, body) in lines.enumerate() {
    draw.content(P(x, ys.at(i)), txt(body), anchor: "west")
  }
}

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 左侧限定语 ----
  left-lines(10, (76, 113, 152), (
    [崩溃是个体所感受到的],
    [人类有机体的任何状态或],
    [状况，表现为],
  ))
  left-lines(10, (444, 481), (
    [他/她感到其],
    [程度为],
  ))
  left-lines(10, (772, 811, 849), (
    [专业卫生机构将其],
    [界定为以下一种],
    [（健康）状况：],
  ))
  left-lines(10, (1177, 1216), (
    [此类机构会认为其],
    [需要：],
  ))

  // ---- A. Pain ----
  draw.content(P(738, 20), title[A. 疼痛], anchor: "center")
  brace(574, 600, 53, 235, nib-left: true)
  let a-items = (
    [1. 完全没有],
    [2. 轻度],
    [3. 中度],
    [4. 重度],
  )
  for (i, body) in a-items.enumerate() {
    draw.content(P(624, 84 + i * 37), txt(body), anchor: "west")
  }
  brace(874, 847, 53, 235, nib-left: false)
  draw.content(P(927, 147.5), txt[疼痛；], anchor: "west")

  // ---- B. Functional Limitation ----
  draw.content(P(725, 328), title[B. 功能受限], anchor: "center")
  brace(574, 601, 362, 544, nib-left: true)
  let b-items = (
    [1. 完全没有],
    [2. 轻度],
    [3. 中度],
    [4. 重度],
  )
  for (i, body) in b-items.enumerate() {
    draw.content(P(624, 393 + i * 37), txt(body), anchor: "west")
  }
  brace(874, 847, 362, 544, nib-left: false)
  // 右侧四行说明
  let b-right = (
    [在自定活动中],
    [的表现受限，],
    [视情况而定；],
  )
  for (i, body) in b-right.enumerate() {
    draw.content(P(926, 394 + i * 37), txt(body), anchor: "west")
  }

  // ---- C. Prognostic Implication ----
  draw.content(P(736, 639), title[C. 预后意义], anchor: "center")
  brace(574, 601, 670, 957, nib-left: true)
  let c-items = (
    [1. 非急性或慢性],
    [2. 轻度、急性、自限性],
    [3. 轻度、慢性、稳定],
    [4. 重度、慢性、稳定],
    [5. 重度、慢性、退行性],
    [6. 重度、急性、危及生命],
  )
  for (i, body) in c-items.enumerate() {
    draw.content(P(626, 702.5 + i * 46.1), txt(body), anchor: "west")
  }
  brace(1260, 1233, 670, 957, nib-left: false)
  draw.content(P(1300, 817.5), txt[（健康）状况；], anchor: "west")

  // ---- D. Action Implication ----
  draw.content(P(733, 1042), title[D. 行动意义], anchor: "center")
  brace(574, 601, 1076, 1305, nib-left: true)
  let d-items = (
    [1. 无需健康相关行动],
    [2. 努力减少已知风险因素],
    [3. 观察、监测或调查],
    [（由医疗卫生系统实施）],
    [4. 积极治疗干预],
  )
  draw.content(P(626, 1108.5), txt(d-items.at(0)), anchor: "west")
  draw.content(P(624, 1151), txt(d-items.at(1)), anchor: "west")
  draw.content(P(624, 1200), txt(d-items.at(2)), anchor: "west")
  draw.content(P(690, 1245), txt(d-items.at(3)), anchor: "west")
  draw.content(P(624, 1290.5), txt(d-items.at(4)), anchor: "west")
  brace(1296, 1270, 1076, 1305, nib-left: false)
  draw.content(P(1300, 1200), txt[。], anchor: "west")
})
