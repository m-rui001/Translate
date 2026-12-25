// 图 4.39：个体产生特定签名发声的概率矩阵示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 719
#let H = 989
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上：发生类型聚类树；下：概率矩阵热图 + 右侧聚类树
  // 上树（简化分层）
  let tx_pos = (70, 130, 190, 250, 310, 370, 430, 490, 550, 610, 670)
  let labels_top = ("产品", "资源", "Dannebrog", "Paperclip", "Arkansas", "高", "宽吻海豚", "Zanzibar", "Blackwhistler", "Gizmo", "Tupac", "Garden", "Pirouette", "月相", "夜间", "巡航", "Soy", "Print", "极端", "Kwai")
  for (i, lab) in labels_top.enumerate() {
    let xx = 40 + i * 33
    if i < 20 { tx(P, xx, 150, lab, size: 5.5pt, rot: -60deg) }
  }
  // 树形连线
  for i in range(0, 19) {
    let x1 = 40 + i * 33
    let x2 = 40 + (i + 1) * 33
    let yy = 110 - calc.rem(i * 5, 3) * 10
    ln(P, ((x1, 130), (x1, yy), (x2, yy), (x2, 130)), paint: blu, thick: 0.8pt)
  }
  // 热图矩阵 14×20
  let rowlabs = ("直上", "上升—平坦", "Up fi", "平坦", "下降", "倒 U 形", "U 形上升", "U", "M", "正弦", "三角", "倒 U 形—下降", "平坦—下降", "倒 U 形阶梯", "上升阶梯", "正弦阶梯")
  for r in range(0, 14) {
    for c in range(0, 20) {
      let v = calc.rem(r * 7 + c * 13, 100) / 100
      if calc.rem(r + c * 3, 7) == 0 { v = 0.95 }
      box(P, 45 + c * 33, 330 + r * 32, 75 + c * 33, 360 + r * 32, fill: luma(240 - v * 200), stroke: none)
    }
  }
  for (r, lab) in rowlabs.enumerate() {
    tx(P, 715, 345 + r * 32, lab, size: 6.5pt, anchor: "east")
  }
  // 颜色条
  for k in range(0, 11) {
    box(P, 100 + k * 40, 850, 140 + k * 40, 870, fill: luma(240 - k * 20), stroke: none)
    tx(P, 100 + k * 40, 885, str(k / 10), size: 6pt)
  }
  tx(P, 300, 905, "概率", size: 8pt)
  // 右侧树形图
  for r in range(0, 14) {
    let yy = 345 + r * 32
    let xx = 480 + calc.rem(r * 37, 60)
    ln(P, ((450, yy), (xx, yy)), paint: blu, thick: 0.8pt)
    ln(P, ((xx, yy), (xx, yy + 32)), paint: blu, thick: 0.8pt)
  }
  // 顶部聚类树左侧小图
  for i in range(0, 19) {
    let x1 = 40 + i * 33
    let x2 = 40 + (i + 1) * 33
    ln(P, ((x1, 75 + calc.rem(i, 3) * 8), (x2, 75 + calc.rem(i, 3) * 8)), paint: blu, thick: 0.7pt)
  }
})
