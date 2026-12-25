// ============================================================
//  图 7.1（原 ch07_fig1.png） 走向韧性：成年初显期积极变化的模型。
//  三角形“改变的能力”由机会、动机、策略性执行控制三个顶点支撑，
//  周围标注工作/学校/爱、导师/成人支持/希望/自我效能/抱负、
//  好运/时机/未来取向/自我导向/计划性等背景因素。
//  原图 920×645；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 920
#let H = 645
#let wcm = 14.5
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // ---------- 页眉 ----------
  txt(470, 20, [成年初显期的韧性], size: 10.2pt, style: "italic", fill: luma(60))

  // ---------- 中央三角形（浅灰点状底纹）----------
  let ay = 193
  let by = 500
  // 三角形内部细密点状底纹（规则点阵，位于三角形内）
  for r in range(0, 39) {
    let yy = ay + 8 + r * 8
    let t = (yy - ay) / (by - ay)
    let xl = 445 - (445 - 270) * t
    let xr = 445 + (627 - 445) * t
    for c in range(0, 48) {
      let xx = xl + 4 + c * 8
      if xx < xr - 3 {
        circle(xx, yy, 0.9, fill: luma(180), stroke: none)
      }
    }
  }
  // 三角形边框
  pl(((445, ay), (270, by), (627, by)), stroke: st(c-ink, 2.0pt), close: true)
  txt(445, 356, [改变的], size: 14.0pt, weight: "bold")
  txt(445, 390, [能力], size: 14.0pt, weight: "bold")

  // ---------- 三个顶点椭圆 ----------
  ellipse(445, 140, 104, 45, fill: white, stroke: st(c-ink, 1.5pt))
  txt(445, 140, [机会], size: 14.5pt, weight: "bold")
  ellipse(205, 545, 104, 46, fill: white, stroke: st(c-ink, 1.5pt))
  txt(205, 545, [动机], size: 14.5pt, weight: "bold")
  ellipse(697, 540, 105, 54, fill: white, stroke: st(c-ink, 1.5pt))
  mtext(697, 510, ([策略性], [执行控制]), dy: 26, size: 13.5pt, weight: "bold")

  // ---------- 机会周围 ----------
  txt(300, 98, [工作], size: 10.5pt)
  txt(282, 168, [学校], size: 10.5pt)
  txt(592, 98, [爱], size: 10.5pt)
  mtext(642, 166, ([转变性], [情境]), dy: 25, size: 10.5pt)

  // ---------- 左侧：导师与支持系统 ----------
  txt(222, 278, [导师], size: 10.5pt)
  txt(138, 334, [成人支持], size: 10.5pt)
  // 希望（倾斜小椭圆）
  curve(((140, 447), (155, 422), (210, 412), (258, 430), (248, 455), (188, 468), (150, 458)), stroke: st(c-ink, 1.2pt), close: true)
  txt(198, 440, [希望], size: 11pt)
  txt(78, 480, [自我效能], size: 10.5pt)
  txt(100, 580, [抱负], size: 10.5pt)

  // ---------- 右侧：机遇与未来取向 ----------
  txt(670, 274, [好运], size: 10.5pt)
  txt(688, 330, [时机], size: 10.5pt)
  txt(746, 434, [未来取向], size: 10.5pt)
  txt(806, 474, [自我导向], size: 10.5pt)
  txt(795, 580, [计划性], size: 10.5pt)

  // ---------- 底部：能动性 ----------
  txt(442, 554, [能动性], size: 11.5pt, weight: "bold")
}, length: 1cm))
