// 图 2.2 —— 统计模型三要素图：分布 F_θ、参数 θ̂ 与数据 χ（原图 833×776）
// F（带帽 θ 下标）在上方；P（带帽 θ 下标）在左；绿色 χ 在下方绿色线框内；
// 青色双曲线箭头连接 F 与 P、θ̂ 与 F；橙色箭头由 χ 指向 θ̂。
#import "/figures/_vec_common.typ": *
#let W = 833
#let H = 776
#let u = 9.5 / W

// 弯箭头（采样三次贝塞尔并加实心三角头）
#let carrow(P, p0, p1, p2, p3, c, sw: 6pt, hs: 30) = {
  let pts = bezpts(p0, p1, p2, p3, n: 36)
  ln(P, pts, paint: c, sw: sw)
  let b = pts.at(pts.len() - 1)
  let a = pts.at(pts.len() - 3)
  head(P, b.at(0), b.at(1), b.at(0) - a.at(0), b.at(1) - a.at(1), size: hs, paint: c)
}

#fig(W, H, u, P => {
  let ink = rgb("#111111")
  let cyan = rgb("#00A6E0")
  let green = rgb("#1BA64B")
  let orange = rgb("#F39200")
  let tf = ("Times New Roman", "Noto Serif SC")
  // 顶部大 F 与帽 θ 下标
  draw.content(P(455, 120), anchor: "center", text(size: 100pt, weight: "bold", style: "italic", font: tf, "F"))
  draw.content(P(520, 235), anchor: "center", text(size: 42pt, weight: "bold", style: "italic", font: tf, "θ̂"))
  // 左侧 P 与帽 θ 下标
  draw.content(P(70, 330), anchor: "center", text(size: 88pt, weight: "bold", style: "italic", font: tf, "P"))
  draw.content(P(80, 450), anchor: "center", text(size: 42pt, weight: "bold", style: "italic", font: tf, "θ̂"))
  // 右侧帽 θ
  draw.content(P(748, 380), anchor: "center", text(size: 84pt, weight: "bold", style: "italic", font: tf, "θ̂"))
  // 绿色线框（左上斜切的五边形）与 χ
  let gp = ((305, 610), (400, 570), (690, 570), (690, 752), (305, 752))
  ln(P, gp, closed: true, fill: none, paint: green, sw: 4.5pt)
  draw.content(P(500, 660), anchor: "center", text(size: 76pt, weight: "bold", style: "italic", font: tf, "χ"))
  // 青色弯箭头：F → P
  carrow(P, (420, 100), (310, 70), (170, 130), (140, 250), cyan, sw: 6pt, hs: 34)
  // 青色弯箭头：θ̂(右) → F
  carrow(P, (735, 320), (720, 230), (650, 170), (545, 160), cyan, sw: 6pt, hs: 34)
  // 橙色弯箭头：χ 框 → θ̂(右)
  carrow(P, (690, 620), (770, 600), (800, 540), (790, 455), orange, sw: 7pt, hs: 34)
}, font: ("Times New Roman", "Noto Serif SC"))
