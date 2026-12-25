#import "../_vec_common.typ": *
// 有泄漏的数据分析管线卡通：原始数据沿破裂管道漏失，只剩少量最终结果
#fig(1304, 1304, 12 / 1304, P => {
  draw.rect(P(0, 0), P(1304, 1304), fill: rgb("#4a6741"), stroke: none)
  let blue = rgb("#a8d4e8")
  // 左上角圆（Original Data）
  draw.circle(P(330, 380), radius: 1.55cm, fill: rgb("#2a9ad0"), stroke: (paint: black, thickness: 5pt))
  draw.content(P(330, 350), anchor: "center", text(size: 11pt, fill: white, font: ("Arial",))[Original\ Data])
  // 管道（沿 x 方向的多段粗管）
  let pipe = rgb("#2a9ad0")
  let walls = (paint: black, thickness: 4pt)
  draw.line(P(400, 730), P(1180, 780), stroke: (paint: pipe, thickness: 26pt, cap: "butt"))
  draw.line(P(400, 680), P(1180, 730), stroke: walls)
  draw.line(P(400, 785), P(1180, 835), stroke: walls)
  // 管段接头（竖向黑线）
  for x in (600, 760, 920, 1060) {
    draw.line(P(x, 715), P(x, 815), stroke: (paint: black, thickness: 2pt))
  }
  // 管道左端灰色接头
  draw.line(P(380, 700), P(380, 800), stroke: (paint: rgb("#b0b0b0"), thickness: 3pt))
  // 右侧阀门（手轮）
  draw.line(P(1160, 760), P(1160, 640), stroke: (paint: rgb("#333333"), thickness: 4pt))
  draw.line(P(1110, 640), P(1210, 640), stroke: (paint: rgb("#333333"), thickness: 4pt))
  draw.line(P(1130, 620), P(1190, 620), stroke: (paint: rgb("#333333"), thickness: 3pt))
  // 漏出的水滴（蓝色泪滴/圆）
  let drop(x, y, r) = {
    let rr = r * 0.01cm
    draw.line(P(x, y - r * 1.6), P(x - r, y), P(x + r, y), closed: true, fill: blue, stroke: (paint: black, thickness: 4pt))
    draw.circle(P(x, y), radius: rr, fill: blue, stroke: (paint: black, thickness: 2pt))
  }
  drop(470, 880, 26); drop(470, 900, 0)
  drop(620, 900, 34); drop(760, 900, 22); drop(830, 950, 26); drop(980, 910, 20); drop(1010, 980, 22)
  drop(1080, 930, 24); drop(1180, 950, 30)
  // 文字
  draw.content(P(860, 880), anchor: "west", text(size: 9pt, fill: white)[Final\ Results])
  // 底部椭圆 LOST INFORMATION
  draw.rect(P(240, 1010), P(820, 1110), fill: rgb("#3a8ad0"), stroke: (paint: black, thickness: 8pt), radius: 6pt)
  draw.content(P(530, 1048), anchor: "center", text(size: 10pt, fill: white)[LOST\ INFORMATION])
})
