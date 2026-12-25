// 图 13.1：五个环境、3 年、3 个性状测定的籽粒产量 3D 张量
#import "../fig_common.typ": *
#let W = 1381
#let H = 966
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 五个环境切片：每个切片为 3 年 × 3 性状的 3×3 网格，沿对角线偏移
  let fillc = rgb("#c6e0b4")
  for k in range(5) {
    let ox = 180 + k * 155
    let oy = 650 - k * 105
    // 切片顶面与侧面
    poly(P, ((ox, oy), (ox + 350, oy), (ox + 410, oy - 70), (ox + 60, oy - 70)), fill: rgb("#e2efda"), stroke: black, w: 1.2pt, close: true)
    poly(P, ((ox + 350, oy), (ox + 350, oy - 300), (ox + 410, oy - 370), (ox + 410, oy - 70)), fill: rgb("#a9d08e"), stroke: black, w: 1.2pt, close: true)
    // 正面 3×3
    for r in range(3) {
      for c in range(3) {
        let x1 = ox + c * 116
        let y1 = oy - (r + 1) * 100
        draw.rect(P(x1, y1), P(x1 + 116, y1 + 100), fill: fillc, stroke: (paint: rgb("#3a6a3a"), thickness: 1pt))
      }
    }
    // 环境编号
    draw.content(P(ox + 175, oy + 42), text(font: sans-font, size: 15pt, "环境 " + str(k + 1)), anchor: "center", padding: 0pt)
  }
  // 轴标注
  draw.content(P(60, 120), text(font: sans-font, size: 22pt, rotate(-90deg, reflow: true, "性状")), anchor: "center", padding: 0pt)
  draw.content(P(640, 55), text(font: sans-font, size: 22pt, "年份"), anchor: "center", padding: 0pt)
  draw.content(P(1190, 880), text(font: sans-font, size: 22pt, rotate(-90deg, reflow: true, "环境")), anchor: "center", padding: 0pt)
  // 前切片行列标签
  for c in range(3) {
    draw.content(P(180 + c * 116 + 58, 900), text(font: sans-font, size: 14pt, "年份 " + str(c + 1)), anchor: "center", padding: 0pt)
  }
  for r in range(3) {
    draw.content(P(140, 650 - (r + 1) * 100 + 50), text(font: sans-font, size: 14pt, rotate(-90deg, reflow: true, "性状 " + str(r + 1))), anchor: "center", padding: 0pt)
  }
})
