// 图 3.6 混凝土保护层锈胀开裂示意：a 裂缝形态照片（灰阶示意近似，文献 [100]）；b 对角裂缝简化模型
#set page(width: 13cm, height: 14.89cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(13, 14.89)

  // ---------- (a) 保护层裂缝照片（灰阶示意） ----------
  rect((0.5, 6.95), (12.4, 13.75), fill: luma(238), stroke: 0.6pt + lgray)
  // 混凝土截面（灰色底面 + 骨料颗粒）
  poly(((1.1, 7.3), (11.9, 7.1), (11.5, 13.25), (1.0, 13.4)), fill: luma(205), col: luma(140), th: 0.5pt)
  for i in range(22) {
    let gx = 1.5 + calc.rem(i * 37, 95) / 10
    let gy = 7.7 + (calc.rem(i * 53, 51)) / 10 * 1.0
    poly(((gx, gy), (gx + 0.28, gy + 0.06), (gx + 0.34, gy + 0.26), (gx + 0.08, gy + 0.3)), fill: luma(170), col: luma(130), th: 0.4pt)
  }
  // 底部钢绞线（圆形截面，锈层与裂缝起点）
  circle((6.4, 8.65), radius: 0.78, fill: luma(120), stroke: 0.8pt + ink)
  circle((6.4, 8.65), radius: 0.52, fill: luma(70), stroke: 0.5pt + ink)
  // 锈胀裂缝：从钢绞线向梁侧及上方扩展
  wavy((5.65, 8.9), (2.15, 10.05), amp: 0.07, n: 20, seed: 1, th: 1.0pt)
  wavy((5.6, 8.45), (2.35, 8.05), amp: 0.06, n: 18, seed: 2, th: 1.0pt)
  wavy((6.8, 9.3), (8.2, 11.4), amp: 0.07, n: 16, seed: 3, th: 1.0pt)
  wavy((7.1, 9.0), (10.35, 9.35), amp: 0.06, n: 18, seed: 4, th: 1.0pt)
  wavy((6.5, 9.45), (6.1, 12.4), amp: 0.08, n: 18, seed: 5, th: 1.2pt)
  wavy((6.95, 9.35), (7.6, 12.1), amp: 0.07, n: 18, seed: 6, th: 1.0pt)
  // 标签
  line((6.4, 8.65), (9.7, 7.75), stroke: 0.5pt + ink)
  lbl(9.75, 7.65, [钢绞线], anchor: "west", size: 7.2pt)
  line((3.2, 9.55), (2.5, 7.65), stroke: 0.5pt + ink)
  lbl(1.85, 7.55, [裂缝], size: 7.2pt)
  line((8.3, 12.35), (10.2, 13.0), stroke: 0.5pt + ink)
  lbl(10.25, 13.05, [保护层], anchor: "west", size: 7.2pt)
  lbl(6.45, 6.6, [(a)], size: 10pt)

  // ---------- (b) 对角裂缝简化模型 ----------
  // 坐标：混凝土角部楔形块（左上为角点）
  let O = (1.8, 1.0)
  let P1 = (12.0, 1.0)
  let P2 = (1.8, 5.25)
  poly((O, P1, P2), fill: luma(242), col: ink, th: 0.8pt, close: true)
  // 楔形内钢绞线圆弧位置（斜边中点附近）
  circle((6.6, 2.55), radius: 0.5, fill: luma(210), stroke: 0.7pt + ink)
  lbl(6.6, 2.55, [钢绞线], size: 6.8pt)
  // 裂缝线（从钢绞线两点沿对角方向到角点方向）
  wavy((5.9, 2.15), (2.3, 1.25), amp: 0.05, n: 14, seed: 7, th: 0.9pt)
  wavy((7.15, 2.95), (10.8, 4.6), amp: 0.05, n: 14, seed: 8, th: 0.9pt)
  // 尺寸/角度标注
  // 保护层厚度 c
  line((1.25, 1.0), (1.25, 2.72), stroke: 0.45pt + ink)
  line((1.15, 1.0), (1.35, 1.0), stroke: 0.45pt + ink)
  line((1.15, 2.72), (1.35, 2.72), stroke: 0.45pt + ink)
  lbl(0.95, 1.86, [$c$], size: 9pt, style: "italic")
  // 裂纹迹线与水平夹角 θ
  line((6.6, 2.55), (2.3, 1.25), stroke: 0.45pt + ink, dash: "dashed")
  line((6.6, 2.55), (9.4, 2.55), stroke: 0.5pt + ink, dash: "dashed")
  lbl(8.35, 2.75, [$θ$], size: 9pt, style: "italic")
  // 锈层厚度/产物充填
  lbl(3.3, 1.65, [锈蚀产物], size: 7pt)
  lbl(6.9, 0.48, [(b)], size: 10pt)
})
