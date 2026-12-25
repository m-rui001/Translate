// 图 3.61 —— 三种漂移模型下的基因谱系：A. 近期分裂 B. 远古分裂 C. 远古分裂+迁移
// 原图 1568×769 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 769
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#2a2ab8")
  let red = rgb("#e0503a")
  let w = 5pt
  let hd = ("Segoe Print", "Comic Sans MS")
  txt(10, 40, "A. 近期分歧", size: 12.7pt, anchor: "west", font: hd)
  txt(560, 40, "B. 远古分歧", size: 12.7pt, anchor: "west", font: hd)
  txt(1110, 40, "C. 远古分歧", size: 12.7pt, anchor: "west", font: hd)
  txt(1150, 95, "伴迁移", size: 12.7pt, anchor: "west", font: hd)
  // 面板助手
  let panel(ox) = {
    // 外侧轮廓（A形）
    ln((ox + 120, 130), (ox + 120, 520), stroke: st(o, w))
    ln((ox + 120, 520), (ox + 15, 700), stroke: st(o, w))
    ln((ox + 120, 520), (ox + 145, 700), stroke: st(o, w))
    ln((ox + 320, 130), (ox + 320, 520), stroke: st(o, w))
    ln((ox + 320, 520), (ox + 285, 700), stroke: st(o, w))
    ln((ox + 320, 520), (ox + 430, 700), stroke: st(o, w))
  }
  // A
  panel(0)
  // 蓝谱系（5条）
  for (j, dx) in (0, 12, 24, 36, 48).enumerate() {
    let pts = ()
    for i in range(0, 31) {
      let t = i / 30.0
      let x = 101 + dx * (1 - 0.6 * t) + 8 * calc.sin(t * 14 + j * 2) * (1 - t)
      let y = 700 - t * 560
      if j == 0 and t < 0.1 { x = 15 + 40 }
      pts.push((x + 20, y))
    }
    curve(pts, stroke: st(blue, 3pt))
  }
  // 红谱系
  for (j, dx) in (0, 12, 24, 36).enumerate() {
    let pts = ()
    for i in range(0, 31) {
      let t = i / 30.0
      let x = 265 + dx * (1 - 0.6 * t) + 8 * calc.sin(t * 14 + j * 2 + 1) * (1 - t)
      pts.push((x + 25, 700 - t * 560))
    }
    curve(pts, stroke: st(red, 3pt))
  }
  // 黑色祖先谱系（波状到顶部）
  let ptsb = ()
  for i in range(0, 41) {
    let t = i / 40.0
    ptsb.push((140 + 10 * calc.sin(t * 21), 150 + t * 550))
  }
  curve(ptsb, stroke: st(o, 3pt))
  // B
  panel(560)
  // 蓝色从底部到顶部合并
  for (j, dx) in (0, 12, 24, 36, 48).enumerate() {
    let pts = ()
    for i in range(0, 31) {
      let t = i / 30.0
      let x = 690 + dx * (1 - t) + 8 * calc.sin(t * 16 + j * 2) * (1 - t) + 0
      let y = 700 - t * 560
      pts.push((x, y))
    }
    curve(pts, stroke: st(blue, 3pt))
  }
  // 红色
  for (j, dx) in (0, 12, 24, 36).enumerate() {
    let pts = ()
    for i in range(0, 31) {
      let t = i / 30.0
      let x = 880 + dx * (1 - t) + 8 * calc.sin(t * 16 + j * 2 + 1) * (1 - t)
      pts.push((x, 700 - t * 560))
    }
    curve(pts, stroke: st(red, 3pt))
  }
  let ptsb2 = ()
  for i in range(0, 41) {
    let t = i / 40.0
    ptsb2.push((655 + 10 * calc.sin(t * 21), 130 + t * 100))
  }
  curve(ptsb2, stroke: st(o, 3pt))
  // C
  panel(1110)
  for (j, dx) in (0, 12, 24, 36, 48).enumerate() {
    let pts = ()
    for i in range(0, 31) {
      let t = i / 30.0
      let x = 1240 + dx * (1 - t * 0.7) + 8 * calc.sin(t * 16 + j * 2) * (1 - t)
      pts.push((x, 700 - t * 500))
    }
    curve(pts, stroke: st(blue, 3pt))
  }
  for (j, dx) in (0, 12, 24, 36).enumerate() {
    let pts = ()
    for i in range(0, 31) {
      let t = i / 30.0
      let x = 1420 + dx * (1 - t * 0.7) + 8 * calc.sin(t * 16 + j * 2 + 1) * (1 - t)
      pts.push((x, 700 - t * 500))
    }
    curve(pts, stroke: st(red, 3pt))
  }
  // 迁移红→蓝水平箭头
  ln((1370, 480), (1300, 480), stroke: st(red, 4pt))
  arr((1300, 480), (1255, 480), col: red, t: 4pt, scale: 0.8)
  // 虚线楔形与箭头
  ln((1310, 560), (1280, 360), stroke: st(o, 3pt), dash: "dashed"); arr((1280, 360), (1265, 320), col: o, t: 4pt, scale: 0.7)
  ln((1360, 560), (1420, 360), stroke: st(o, 3pt), dash: "dashed"); arr((1420, 360), (1440, 320), col: o, t: 4pt, scale: 0.7)
  // 顶部合并谱系
  let ptsb3 = ()
  for i in range(0, 41) {
    let t = i / 40.0
    ptsb3.push((1225 + 12 * calc.sin(t * 19), 160 + t * 130))
  }
  curve(ptsb3, stroke: st(o, 3pt))
})
