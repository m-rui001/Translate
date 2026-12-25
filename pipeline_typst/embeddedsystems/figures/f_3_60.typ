// 图 3.60 可编程时钟/计数器产生的多路 PWM 信号
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 410 / 532, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(532, 410, wcm: 12)
  bg()
  // 顶部 programmable clock 与 counter
  txt(20, 30, [Programmable], px: 20)
  txt(20, 54, [clock], px: 20)
  box(155, 14, 275, 58, [counter], px: 21)
  arr(120, 34, 153, 34, lw: 0.8, scale: 0.3)
  // 寄存器 0-3
  for i in range(4) {
    let y = 86 + i * 66
    box(150, y, 250, y + 34, [register #i], px: 20)
    arr(275, 34, 275, y + 17, lw: 0.7, scale: 0.2)
    pl(((275, y + 17), (268, y + 17)), lw: 0.7)
    arr(268, y + 17, 253, y + 17, lw: 0.8, scale: 0.3)
  }
  // 微控制器总线
  txt(14, 250, [microcontroller bus], px: 20, angle: -90deg)
  for i in range(4) {
    let y = 102 + i * 66
    arr(110, y, 148, y, lw: 0.8, scale: 0.3)
  }
  ln(110, 102, 110, 300, lw: 0.8)
  // 四个比较器梯形
  for i in range(4) {
    let y = 102 + i * 66
    pl(((280, y - 20), (280, y + 20), (310, y)), close: true, fill: white, stroke: ink, lw: 0.8)
    txt(288, y - 4, [+], px: 12)
    txt(288, y + 12, [−], px: 12)
    arr(250, y, 278, y, lw: 0.8, scale: 0.25)
    pl(((310, y), (350, y)), lw: 0.8)
    // PWM 输出线
    arr(350, y, 420, y, lw: 0.8, scale: 0.3)
  }
  txt(360, 66, [PWM signals], px: 19, angle: 90deg)
  // 右侧负载：灯泡、插头、电池、电容、晶体管
  // 小灯泡
  circ(450, 112, 16, fill: white, lw: 0.8)
  pl(((440, 100), (460, 124)), lw: 0.8)
  pl(((460, 100), (440, 124)), lw: 0.8)
  // 小矩形负载
  rect(432, 174, 470, 200, fill: rgb("#cfe2f3"), stroke: ink, lw: 0.8)
  // 电池符号
  ln(432, 246, 452, 246, lw: 0.9)
  ln(452, 236, 452, 256, lw: 1.2)
  ln(462, 240, 462, 252, lw: 0.8)
  ln(462, 246, 482, 246, lw: 0.9)
  // 两个 MOS 管
  for y in (300, 360) {
    ln(440, y - 14, 440, y + 14, lw: 1.2)
    ln(430, y - 10, 430, y + 10, lw: 0.9)
    ln(430, y, 412, y, lw: 0.8)
    ln(440, y - 14, 470, y - 14, lw: 0.8)
    ln(440, y + 14, 470, y + 14, lw: 0.8)
  }
  // 输出线连接负载
  pl(((420, 102), (434, 102)), lw: 0.8)
  pl(((420, 168), (432, 180)), lw: 0.8)
  pl(((420, 234), (432, 246)), lw: 0.8)
  pl(((420, 300), (412, 300)), lw: 0.8)
})
