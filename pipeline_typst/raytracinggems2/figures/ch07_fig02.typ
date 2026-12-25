// ============================================================
// 图 7-2：不同采样方式选中的 mipmap 层（示意近似）
// 三个深蓝面板中为黄色/青色/红色嵌套的 mip 区域，品红圆点表示
// 边缘采样位置；(a) SampleLevel (b) SampleGrad (c) Sample。
// 坐标沿用原图 849×595 像素。
// ============================================================
#set page(width: 849pt, height: 595pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let navy = rgb(6, 48, 108)
#let yellow = rgb(250, 235, 30)
#let cyan = rgb(20, 220, 235)
#let red = rgb(245, 20, 20)
#let mag = rgb(235, 40, 200)

// 一个嵌套三角形扇形：外层黄、中层青、内层红，带品红边缘点
#let mip-fan(cx, top, scale) = {
  let s = scale
  // 外层黄色倒三角形（顶边微弧、侧边内收、底端圆尖）
  draw.line(
    ..(P(cx - 150 * s, top + 12 * s), P(cx - 75 * s, top - 6 * s), P(cx, top - 14 * s),
        P(cx + 75 * s, top - 6 * s), P(cx + 150 * s, top + 12 * s),
        P(cx + 128 * s, top + 55 * s), P(cx + 94 * s, top + 104 * s),
        P(cx + 52 * s, top + 152 * s), P(cx, top + 190 * s),
        P(cx - 52 * s, top + 152 * s), P(cx - 94 * s, top + 104 * s),
        P(cx - 128 * s, top + 55 * s)),
    close: true, fill: yellow, stroke: rgb(230, 220, 20),
  )
  // 中层青色（同形按 0.78 缩放）
  let k = 0.78
  draw.line(
    ..(P(cx - 150 * s * k, top + 38 * s + (12 * s) * k), P(cx - 75 * s * k, top + 38 * s - 6 * s * k), P(cx, top + 38 * s - 14 * s * k),
        P(cx + 75 * s * k, top + 38 * s - 6 * s * k), P(cx + 150 * s * k, top + 38 * s + 12 * s * k),
        P(cx + 128 * s * k, top + 38 * s + 55 * s * k), P(cx + 94 * s * k, top + 38 * s + 104 * s * k),
        P(cx + 52 * s * k, top + 38 * s + 152 * s * k), P(cx, top + 38 * s + 190 * s * k),
        P(cx - 52 * s * k, top + 38 * s + 152 * s * k), P(cx - 94 * s * k, top + 38 * s + 104 * s * k),
        P(cx - 128 * s * k, top + 38 * s + 55 * s * k)),
    close: true, fill: cyan, stroke: rgb(20, 190, 205),
  )
  // 内层红色倒三角
  draw.line(
    ..(P(cx - 8 * s, top + 62 * s), P(cx + 42 * s, top + 56 * s), P(cx + 30 * s, top + 88 * s),
        P(cx + 12 * s, top + 122 * s), P(cx - 6 * s, top + 90 * s)),
    close: true, fill: red, stroke: red,
  )
  // 品红点
  let dots = (
    (-95, -16), (10, -22), (110, -10),
    (-150, 12), (-140, 48), (-112, 84),
    (152, 24), (128, 64), (110, 96),
  )
  for d in dots {
    draw.circle(P(cx + d.at(0) * s, top + d.at(1) * s), radius: 5.5 * s, fill: mag, stroke: none)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 595), fill: white, stroke: none)

  // 面板 1
  draw.rect(P(22, 10), P(405, 255), fill: navy, stroke: none)
  mip-fan(235, 40, 1.0)
  draw.content(P(22, 276), anchor: "west", text(size: 13.5pt, style: "italic")[（a）由光线锥与])
  draw.content(P(22, 293), anchor: "west", text(size: 13.5pt, style: "italic")[Texture2D.SampleLevel()])

  // 面板 2
  draw.rect(P(430, 10), P(813, 255), fill: navy, stroke: none)
  mip-fan(635, 40, 1.0)
  draw.content(P(430, 276), anchor: "west", text(size: 13.5pt, style: "italic")[（b）由光线锥与])
  draw.content(P(430, 293), anchor: "west", text(size: 13.5pt, style: "italic")[Texture2D.SampleGrad()])

  // 面板 3
  draw.rect(P(205, 296), P(645, 532), fill: navy, stroke: none)
  mip-fan(455, 330, 1.25)
  draw.content(P(425, 546), anchor: "center", text(size: 13.5pt, style: "italic")[（c）由 Texture2D.Sample() 选择的 mipmap])

  // 底部绿色分隔线
  draw.line(P(14, 575), P(836, 575), stroke: 4pt + rgb(0, 71, 49))
})
