// 原图：figures/ch18_01.png（621×409px）。FirstGame 组的 ENA 平均网络。
// 六个标准 ENA 节点（黑蓝圆点 + 中文/英文标签）由坐标轴十字展开；红色连线为平均连接强度。
// 节点位置由 ENA 统一坐标给出（见 _la18_ena.typ），边权按原图像素颜色强度提取。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 621
#let H = 409
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 409 / 621 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-axes(P, 310, 216, 6, 615, 6, 403)
  ena-net(P, u, 310, 216, 1.0, W, (
    ("TC", "DR", 1.0), ("TC", "Data", 0.12), ("TC", "Perf", 1.0),
    ("DR", "Data", 1.0), ("DR", "Perf", 0.88), ("DR", "Client", 0.10),
  ), color: rgb("#d62728"), max-w: 5.6)
})
