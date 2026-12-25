// 图 2.59 双向总线上的三态驱动器（左右各一组）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 218 / 718, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(718, 218, wcm: 14)
  bg()
  // 左右共用结构：VDD/Ground 轨道、两 AND、两 NMOS、PD 标签
  let side(x0, enLab, outLab, flip: false) = {
    txt(x0, 36, [VDD], px: 19, style: "italic")
    ln(x0 + 50, 28, x0 + 180, 28, lw: 0.9)
    txt(x0, 172, [Ground], px: 19, style: "italic")
    ln(x0 + 50, 164, x0 + 180, 164, lw: 0.9)
    // 两个 AND
    rect(x0 + 95, 46, x0 + 150, 82, fill: white, stroke: ink, lw: 0.8)
    txt(x0 + 122, 64, [&], px: 21)
    rect(x0 + 95, 100, x0 + 150, 136, fill: white, stroke: ink, lw: 0.8)
    txt(x0 + 122, 118, [&], px: 21)
    // 输入标签
    txt(x0 + 62, 58, $f$, px: 19, style: "italic")
    txt(x0 + 62, 108, [enable], px: 16)
    txt(x0 + 62, 146, $overline(f)$, px: 19)
    arr(x0 + 78, 64, x0 + 93, 64, lw: 0.7, scale: 0.25)
    arr(x0 + 78, 118, x0 + 93, 118, lw: 0.7, scale: 0.25)
    arr(x0 + 78, 130, x0 + 93, 130, lw: 0.7, scale: 0.25)
    // NMOS 串联
    ln(x0 + 172, 28, x0 + 172, 76, lw: 0.8)
    ln(x0 + 172, 76, x0 + 172, 104, lw: 0.8)
    ln(x0 + 172, 104, x0 + 172, 164, lw: 0.8)
    // 沟道短线
    ln(x0 + 164, 62, x0 + 164, 90, lw: 1.0)
    ln(x0 + 164, 114, x0 + 164, 142, lw: 1.0)
    ln(x0 + 150, 64, x0 + 164, 64, lw: 0.7)
    ln(x0 + 150, 124, x0 + 164, 124, lw: 0.7)
    txt(x0 + 185, 118, [PD], px: 18)
    // 输出到总线
    ln(x0 + 172, 88, x0 + 228, 88, lw: 0.9)
    txt(x0 + 238, 88, outLab, px: 19)
  }
  side(12, "enable='0'", $overline(Z)$, flip: false)
  // 中间总线
  ln(250, 80, 450, 80, lw: 1.4)
  txt(330, 68, [bus], px: 19)
  txt(304, 100, [Z →], px: 17)
  side(468, "enable", $g$, flip: true)
  // 右侧标签
  txt(660, 74, $g$, px: 19, style: "italic")
  txt(664, 141, $g$, px: 19, style: "italic")
})
