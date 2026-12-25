// 图 2.13 分层状态 S：引入历史状态 H 的三步（局部裁切图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 561 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 561, wcm: 14)
  bg()

  // 画一层状态 S 面板：y0 为上边框 y；withH 是否包含历史状态 H
  let panel(y0, withH: false, shiftA: 0, srcX: 40) = {
    rect(12, y0, 525, y0 + 100, fill: white, stroke: ink, lw: 0.8, radius: 0.25cm)
    rect(32, y0 - 14, 72, y0 + 12, fill: white, stroke: ink, lw: 0.8)
    txt(52, y0 - 1, [S], px: 16, style: "italic")
    let ax = 108 + shiftA
    let xs = (ax, ax + 58, ax + 122, ax + 186, ax + 330)
    let names = ("A", "B", "C", "D", "E")
    for i in range(5) {
      circ(xs.at(i), y0 + 65, 23, fill: white, lw: 0.8)
      txt(xs.at(i), y0 + 65, names.at(i), px: 16, style: "italic")
    }
    // 初始点
    circ(srcX, y0 + 28, 5, fill: black, stroke: none)
    arr(srcX + 4, y0 + 31, ax - 16, y0 + 51, lw: 0.7, scale: 0.3)
    // 链式边 g,h,i,j
    let labs = ("g", "h", "i", "j")
    for k in range(4) {
      let x1 = xs.at(k) + 23
      let x2 = xs.at(k + 1) - 23
      arr(x1, y0 + 65, x2, y0 + 65, lw: 0.7, scale: 0.28)
      txt((x1 + x2) / 2, y0 + 49, labs.at(k), px: 15, style: "italic")
    }
    // 顶部回边 f
    pl(((xs.at(0), y0 + 42), (xs.at(0) + 4, y0 + 14), (xs.at(4) - 6, y0 + 14), (xs.at(4), y0 + 42)), lw: 0.7)
    arr(xs.at(0) + 2, y0 + 38, xs.at(0) + 8, y0 + 46, lw: 0.7, scale: 0.28)
    txt(xs.at(0) + 52, y0 + 20, [f], px: 15, style: "italic")
    // Z 节点及 k/m 边
    let zx = xs.at(2) + 6
    circ(zx, y0 + 150, 24, fill: white, lw: 0.8)
    txt(zx, y0 + 150, [Z], px: 16, style: "italic")
    arr(xs.at(4) - 10, y0 + 96, zx + 8, y0 + 128, lw: 0.7, scale: 0.3)
    txt(xs.at(4) - 30, y0 + 120, [k], px: 15, style: "italic")
    pl(((zx - 8, y0 + 130), (xs.at(0) - 10, y0 + 100), (xs.at(0) - 14, y0 + 92)), lw: 0.7)
    arr(xs.at(0) - 8, y0 + 96, xs.at(0) - 16, y0 + 88, lw: 0.7, scale: 0.3)
    txt(zx - 48, y0 + 118, [m], px: 15, style: "italic")
    // 历史状态 H（可选）
    if withH {
      circ(68, y0 + 80, 20, fill: white, lw: 0.8)
      txt(68, y0 + 80, [H], px: 16)
      pl(((68, y0 + 66), (100, y0 + 70)), lw: 0.7)
    }
  }

  // 三个面板：第一层原始，第二层带 H，第三层仅露出顶部
  panel(38, withH: false, srcX: 40)
  panel(305, withH: true, shiftA: 35, srcX: 105)
  panel(528, withH: true, shiftA: 35, srcX: 105)
})
