// 图 2.11 答录机的有限状态机（播放、哔声、录音、挂断）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 334 / 920, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(920, 334, wcm: 14)
  bg()

  // 状态节点：wait, play text, beep, record, beep, dead
  let st = (
    (70, 115, "wait"),
    (240, 90, "play\ntext"),
    (400, 90, "beep"),
    (565, 100, "record"),
    (730, 90, "beep"),
    (850, 190, "dead"),
  )
  for s in st {
    if s.at(2) == "wait" {
      circ(s.at(0), s.at(1), 38, fill: white, lw: 0.8)
    } else if s.at(2).len() > 4 {
      rect(s.at(0) - 48, s.at(1) - 28, s.at(0) + 48, s.at(1) + 28, fill: white, stroke: ink, lw: 0.8, radius: 0.15cm)
    } else {
      circ(s.at(0), s.at(1), 36, fill: white, lw: 0.8)
    }
    txt(s.at(0), s.at(1), s.at(2), px: 17)
  }

  // 初始箭头 -> wait
  arr(10, 115, 30, 115, lw: 0.8, scale: 0.4)
  // wait -> play text (ring x'=0)
  arr(108, 102, 190, 92, lw: 0.8, scale: 0.35)
  txt(145, 68, [ring], px: 15)
  txt(150, 86, [x'=0], px: 14)
  // play text -> beep
  arr(290, 90, 362, 90, lw: 0.8, scale: 0.35)
  txt(326, 74, [timeout], px: 14)
  // beep -> record
  arr(440, 90, 515, 100, lw: 0.8, scale: 0.35)
  txt(480, 72, [beep], px: 14)
  // record -> beep
  arr(615, 100, 692, 90, lw: 0.8, scale: 0.35)
  txt(655, 74, [release], px: 14)
  txt(660, 112, [or timeout], px: 14)
  // beep -> dead
  arr(762, 108, 820, 170, lw: 0.8, scale: 0.35)
  txt(800, 130, [x'=0], px: 14)
  // dead -> wait 回绕
  pl(((850, 155), (850, 28), (70, 28), (70, 73)), lw: 0.8)
  arr(70, 70, 70, 75, lw: 0.8, scale: 0.35)
  // 挂断回 wait
  pl(((190, 140), (120, 175), (75, 155)), lw: 0.8)
  arr(75, 158, 70, 153, lw: 0.8, scale: 0.35)
  txt(145, 180, [hangup], px: 14)
})
