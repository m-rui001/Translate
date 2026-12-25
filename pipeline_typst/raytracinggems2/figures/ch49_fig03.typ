// ============================================================
// 图 49-3：时域降噪管线（884×630 像素，含顶部正文残句）
// 六个灰色圆角步骤：Pre-blur → Temporal Accumulation → Mip Generation
// and History Fix → Blur → Post-blur → Temporal Stabilization；
// 右侧绿色斜体标注各步骤参数；左侧回环箭头表示历史复用。
// ============================================================
#set page(width: 884pt, height: 630pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(200, 200, 200)
#let gd = rgb(120, 190, 40)

#let step(y, body, h: 50) = {
  draw.rect(P(208, y), P(428, y + h), fill: gray, stroke: 1.4pt + black, radius: 10pt)
  draw.content(P(318, y + h / 2), anchor: "center", text(size: 14pt, body))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 630), fill: white, stroke: none)
  // 顶部正文残句
  draw.content(P(30, 32), anchor: "west", text(size: 19pt)[across neighboring pixels if spatial weights allow.])
  draw.content(P(808, 10), anchor: "west", text(size: 16pt)[3g])
  // 六个步骤
  step(130, [预模糊])
  step(200, [时间累积])
  step(270, [mip 生成与历史修复])
  step(342, [模糊])
  step(412, [后模糊])
  step(482, [时间稳定])
  // 竖直连接箭头
  draw.line(P(318, 112), P(318, 128), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  for (y0, y1) in ((180, 200), (250, 270), (320, 342), (392, 412), (462, 482), (532, 556)) {
    draw.line(P(318, y0), P(318, y1), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  }
  // 左侧回环箭头
  draw.line(P(208, 225), P(130, 225), stroke: 1.4pt + black)
  draw.line(P(130, 225), P(130, 437), stroke: 1.4pt + black)
  draw.line(P(130, 437), P(200, 437), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(130, 437), P(130, 507), stroke: 1.4pt + black)
  draw.line(P(130, 507), P(200, 507), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(130, 437), P(130, 225), stroke: 1.4pt + black)

  // 右侧标注
  let note(y, spans) = {
    draw.line(P(455, y - 12), P(300, y - 12), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
    draw.content(P(460, y - 12), anchor: "west", text(size: 14pt, spans))
  }
  note(153, [Uses #text(fill: gd, style: "italic")[固定半径], pass is needed to fix outliers])
  note(238, [#text(fill: gd, style: "italic")[线性权重], up to 64 frames can be accumulated\ (input parameter)])
  note(320, [Efficient single pass generation of first 3 mip levels\ in shared memory (averaging) + #text(fill: gd, style: "italic")[丢弃区域的历史重建]])
  note(388, [#text(fill: gd, style: "italic")[自适应半径] (depends on number of\ accumulated frames)])
  note(464, [#text(fill: gd, style: "italic")[自适应半径] (depends on number of\ accumulated frames) + dynamic radius increase if\ intensity delta between the reprojected history and\ the final value is high])
  note(526, [#text(fill: gd, style: "italic")[时间稳定] (no additional lag, logically close\ to TAA but uses wider variance clamping if possible)])
  // 底部绿色分隔线
  draw.line(P(16, 612), P(868, 612), stroke: 4pt + rgb(0, 71, 49))
})
