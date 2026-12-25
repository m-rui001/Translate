// 图 5.12 阶梯容量上下界随 Δ 的变化（T、2T、3T 与 T±J）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 226 / 646, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(646, 226, wcm: 14)
  bg()
  let side(off) = {
    let x0 = 30 + off
    arr(x0, 190, x0 + 290, 190, lw: 0.8, scale: 0.3)
    arr(x0, 190, x0, 20, lw: 0.8, scale: 0.3)
    txt(x0 + 296, 206, $Delta$, px: 19, style: "italic")
    // 纵轴刻度 1,2,3
    for i in range(3) {
      txt(x0 - 14, 160 - i * 50, str(i + 1), px: 16)
    }
    // 蓝色阶梯上界 α^u
    pl(((x0 + 20, 160), (x0 + 70, 160), (x0 + 70, 110), (x0 + 150, 110), (x0 + 150, 60), (x0 + 250, 60)), stroke: blue, lw: 1.0)
    // 红色虚线阶梯下界 α^l
    pl(((x0 + 20, 170), (x0 + 100, 170), (x0 + 100, 140), (x0 + 190, 140), (x0 + 190, 120), (x0 + 250, 120)), stroke: red, lw: 1.0, dash: (5pt, 3pt))
    txt(x0 + 40, 100, $alpha^u$, px: 19, style: "italic")
    txt(x0 + 170, 135, $alpha^l$, px: 19, style: "italic")
    // 时间刻度
    txt(x0 + 70, 208, [T], px: 18)
    txt(x0 + 150, 208, [2T], px: 18)
    txt(x0 + 240, 208, [3T], px: 18)
  }
  side(0)
  side(330)
  // 右图额外 T-J、T+J 标注
  txt(360, 208, [T-J], px: 17)
  txt(490, 208, [T+J], px: 17)
})
