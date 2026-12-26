// =====================================================================
// 图 6.24 —— 适应性时序：(a) 性能曲线与设计点；(b) 设定点响应；
//             (c) 扰动强度阶跃；(d) 信号强度与触发点
// 原图：figures/fig06-24.png（871×727）
// 说明：四个子图共用触发时刻对齐（竖直细线贯穿 (d)→(c)→(b)→(a)）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 727
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let ax(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(x0, y0), P(x0, y1), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (d) 右上：信号强度 ============
  ax(545, 190, 858, 8)
  draw.content(P(520, 100), text(size: 14pt, rotate(-90deg, reflow: true)[信号强度]), anchor: "center", padding: 0pt)
  txt(816, 214, [时间], size: 14pt)
  // 触发点水平虚线
  let ytrig = 125
  draw.line(P(520, ytrig), P(858, ytrig), stroke: (paint: black, thickness: 0.7pt, dash: (5pt, 3pt)))
  txt(696, 104, [触发点], size: 14pt)
  // 信号上升线（触发后变虚线）
  ln((545, 190), (600, 128), t: 1.4pt)
  draw.line(P(600, 128), P(680, 48), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 4pt)))
  // 触发菱形
  let dia(cx, cy) = draw.line(P(cx, cy - 9), P(cx + 9, cy), P(cx, cy + 9), P(cx - 9, cy), close: true, fill: black, stroke: none)
  dia(600, 128)
  txt(706, 244, [(d)], size: 14pt)

  // ============ (c) 右中：扰动强度 ============
  ax(545, 360, 858, 208)
  draw.content(P(520, 280), text(size: 14pt, rotate(-90deg, reflow: true)[扰动强度]), anchor: "center", padding: 0pt)
  txt(816, 378, [时间], size: 13pt)
  // 阶跃曲线
  ln((545, 360), (602, 360), t: 1.4pt)
  ln((602, 360), (624, 288), t: 1.4pt)
  ln((624, 288), (676, 288), t: 1.4pt)
  ln((676, 288), (696, 360), t: 1.4pt)
  ln((696, 360), (858, 360), t: 1.4pt)
  dia(600, 360)
  // 开始扰动 竖直点线
  draw.line(P(600, 300), P(600, 360), stroke: (paint: black, thickness: 0.7pt, dash: (2pt, 2pt)))
  // 两个竖排文字并排放在点线左侧，避免相互重叠
  txt(562, 322, [开始], size: 9pt, rot: 90deg)
  txt(586, 322, [扰动], size: 9pt, rot: 90deg)
  txt(760, 412, [(c)], size: 14pt)

  // 贯穿竖线（触发时刻）
  draw.line(P(600, 128), P(600, 555), stroke: st(0.7pt, rgb("#555555")))

  // ============ (a) 左下：性能—影响因子 ============
  ax(50, 555, 400, 360)
  draw.content(P(22, 470), text(size: 14pt, rotate(-90deg, reflow: true)[功能性能]), anchor: "center", padding: 0pt)
  txt(336, 578, [影响因子], size: 14pt)
  // 灰曲线（预防措施后）与黑曲线（原设计）
  let cx = 228
  let gray = ()
  let blk = ()
  for i in range(0, 201) {
    let xx = 50 + i * 1.75
    let tx = (xx - cx) / 170
    let yg = 555 - 180 * calc.exp(-2.6 * tx * tx)
    let yb = 555 - 122 * calc.exp(-2.8 * tx * tx)
    gray.push(P(xx, yg))
    blk.push(P(xx, yb))
  }
  draw.line(..gray, stroke: st(1.1pt, rgb("#8a8a8a")))
  draw.line(..blk, stroke: st(1.6pt, black))
  // f_min 水平线
  ln((100, 425), (392, 425), t: 0.8pt)
  txt(384, 416, [$f_"min"$], size: 15pt, style: "italic")
  // 设计点竖线与标注
  ln((cx, 376), (cx, 555), t: 1pt)
  txt(cx + 28, 346, [设计点], size: 11pt)
  draw.line(P(cx + 8, 368), P(cx, 378), stroke: st(0.6pt, black))
  // 适应后的系统性能 源于预防措施
  txt(150, 270, [适应后的系统性能], size: 11pt)
  txt(150, 296, [源于预防措施], size: 11pt)
  draw.line(P(120, 322), P(192, 398), stroke: st(0.6pt, black))
  // 底部虚线
  draw.line(P(100, 522), P(400, 522), stroke: (paint: black, thickness: 0.8pt, dash: (9pt, 5pt)))
  // 辅助竖线（灰色曲线峰与黑色曲线两侧）
  ln((110, 440), (110, 555), t: 0.8pt)
  txt(228, 690, [(a)], size: 15pt)

  // ============ (b) 右下：设定点响应 ============
  ax(530, 555, 822, 360)
  draw.content(P(505, 470), text(size: 14pt, rotate(-90deg, reflow: true)[功能性能]), anchor: "center", padding: 0pt)
  txt(780, 590, [时间], size: 14pt)
  // 灰色阶跃（原设定点）与黑色阶跃（适应性调整）
  let x1 = 650
  let x2 = 664
  let x3 = 760
  let x4 = 774
  // 灰
  let gst = st(1.1pt, rgb("#9a9a9a"))
  draw.line(P(530, 425), P(x1, 425), stroke: gst)
  draw.line(P(x1, 425), P(x2, 468), stroke: gst)
  draw.line(P(x2, 468), P(x3, 468), stroke: gst)
  draw.line(P(x3, 468), P(x4, 425), stroke: gst)
  draw.line(P(x4, 425), P(822, 425), stroke: gst)
  // 黑
  ln((530, 462), (x1, 462), t: 1.4pt)
  ln((x1, 462), (x2, 508), t: 1.4pt)
  ln((x2, 508), (x3, 508), t: 1.4pt)
  ln((x3, 508), (x4, 468), t: 1.4pt)
  ln((x4, 468), (822, 468), t: 1.4pt)
  // 虚线基准
  draw.line(P(530, 508), P(822, 508), stroke: (paint: black, thickness: 0.8pt, dash: (9pt, 5pt)))
  txt(782, 410, [设定点], size: 13pt)
  txt(700, 690, [(b)], size: 15pt)
})
