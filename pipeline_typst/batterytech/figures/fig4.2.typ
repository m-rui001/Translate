// =====================================================================
// 图 4.2 —— 电池储能的四类服务与价值流（CeTZ 手工重绘）
// 原图：figures/fig4.2.png（1382×1085 px）
// 四列：Bulk Energy Services / Ancillary Services /
//       Transmission & Distribution Infrastructure Services / Behind-the Meter Services。
// 每列顶部为类别圆角标题框，下方圆角框列出具体服务。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 1085
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-teal = rgb("#123f66")

// 顶部类别标题框（深青色粗边框）
#let head(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2.4pt + c-teal, radius: 14 * u * 1cm)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 8.6pt, fill: c-teal, weight: "bold", body), anchor: "center")
}

// 服务项圆角框（细黑边）
#let item(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.9pt, radius: 13 * u * 1cm)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 8pt, body), anchor: "center")
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四列 x 范围
  let cols = ((4, 314), (359, 668), (714, 1027), (1069, 1378))

  // ---------------- 列标题 ----------------
  head(cols.at(0).at(0), 0, cols.at(0).at(1), 160, [大宗能源 \ 服务])
  head(cols.at(1).at(0), 0, cols.at(1).at(1), 160, [辅助服务])
  head(cols.at(2).at(0), 0, cols.at(2).at(1), 160, [输配电 \ 基础设施 \ 服务])
  head(cols.at(3).at(0), 0, cols.at(3).at(1), 160, [表后 \ 服务])

  // ---------------- 行 1 ----------------
  item(4, 208, 314, 368, [套利])
  item(359, 208, 668, 368, [频率 \ 调节])
  item(714, 208, 1027, 368, [电网升级 \ 延迟])
  item(1069, 208, 1378, 368, [分时能源 \ 成本管理])

  // ---------------- 行 2 ----------------
  item(4, 395, 314, 555, [供电 \ 容量])
  item(359, 395, 668, 555, [旋转与非旋转 \ 备用])
  item(714, 395, 1027, 555, [缓解拥堵])
  item(1069, 395, 1378, 555, [最大化 \ 自发自用])

  // ---------------- 行 3 ----------------
  item(4, 583, 314, 730, [常规与可再生 \ 发电支撑])
  item(359, 583, 668, 730, [电压支撑])
  item(714, 583, 1027, 730, [无功 \ 补偿])
  item(1069, 583, 1378, 730, [电能质量])

  // ---------------- 行 4 ----------------
  item(359, 747, 668, 898, [黑启动])
  item(714, 747, 1027, 898, [功率振荡 \ 阻尼])
  item(1069, 747, 1378, 898, [不间断 \ 电源])

  // ---------------- 行 5（仅第四列） ----------------
  item(1069, 925, 1378, 1085, [限制上游 \ 扰动])
})
