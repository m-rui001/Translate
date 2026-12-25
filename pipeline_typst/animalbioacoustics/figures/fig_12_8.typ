// 图 12.8 两种蝙蝠回声定位信号比较：左 Myotis daubentonii 为宽带调频（FM）短脉冲；右 Rhinolophus ferrumequinum 为恒频（CF）+ 末段调频
#set page(width: 14cm, height: 8.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1136
#let H = 552
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2a55b0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两列面板：左列 x 40..548，右列 x 590..1100
  let cols = ((40, 548, "Myotis daubentonii", "fm"), (590, 1100, "Rhinolophus ferrumequinum", "cf"))
  for (x0, x1, title, kind) in cols {
    // 振幅面板（上）：y 40..220
    let ay0 = 40
    let ay1 = 220
    draw.rect(P(x0, ay0), P(x1, ay1), fill: white, stroke: 1.0pt + ink)
    // 频率面板（下）：y 280..460
    let fy0 = 280
    let fy1 = 460
    draw.rect(P(x0, fy0), P(x1, fy1), fill: white, stroke: 1.0pt + ink)
    // 时间 0..400 ms
    let tx(t) = x0 + t / 400 * (x1 - x0)
    // 振幅轴刻度 ±1
    for v in (-1, 0, 1) {
      let y = (ay0 + ay1) / 2 - v * (ay1 - ay0) * 0.38
      draw.line(P(x0 - 4, y), P(x0, y), stroke: 0.6pt + ink)
      draw.content(P(x0 - 7, y), anchor: "east", text(size: 6.4pt, fill: ink)[#v])
    }
    draw.content(P(x0 - 46, (ay0 + ay1) / 2), anchor: "center", text(size: 7.4pt, fill: ink, rotate(-90deg, reflow: true)[幅值（Pa）]))
    // 频率轴 0..100 kHz
    for f in (0, 25, 50, 75, 100) {
      let y = fy1 - f / 100 * (fy1 - fy0)
      draw.line(P(x0 - 4, y), P(x0, y), stroke: 0.6pt + ink)
      draw.content(P(x0 - 7, y), anchor: "east", text(size: 6.4pt, fill: ink)[#f])
    }
    draw.content(P(x0 - 46, (fy0 + fy1) / 2), anchor: "center", text(size: 7.4pt, fill: ink, rotate(-90deg, reflow: true)[频率（kHz）]))
    // 时间刻度 0,50,...,400
    for t in (0, 50, 100, 150, 200, 250, 300, 350, 400) {
      draw.line(P(tx(t), fy1), P(tx(t), fy1 + 4), stroke: 0.6pt + ink)
      draw.content(P(tx(t), fy1 + 13), anchor: "center", text(size: 6.2pt, fill: ink)[#t])
    }
    draw.content(P((x0 + x1) / 2, fy1 + 30), anchor: "center", text(size: 7.4pt, fill: ink)[时间（ms）])
    // 标题
    draw.content(P((x0 + x1) / 2, 24), anchor: "center", text(size: 8.4pt, fill: ink)[#title])
    if kind == "fm" {
      // 一序列 FM 脉冲：每次下扫；末尾一个结束脉冲
      let starts = (36, 78, 124, 180, 252, 330)
      for (i, st) in starts.enumerate() {
        let dur = 4 + i * 0.5
        // 频率：80 -> 30 kHz
        let pts = ()
        let amp = ()
        for k in range(0, 10) {
          let s = k / 9
          let f = 80 - s * 48
          pts.push(P(tx(st + s * dur), fy1 - f / 100 * (fy1 - fy0)))
          amp.push(P(tx(st + s * dur), (ay0 + ay1) / 2 - 0.9 * calc.sin(s * 180deg) * (ay1 - ay0) * 0.35 * (0.6 + 0.4 * i / 5)))
        }
        // 在恒星时刻把时间轴位置展开以便可见：使用脉冲实际时长映射（此处用 dur 显示）
        draw.line(..pts, stroke: 1.5pt + ink)
        draw.line(..amp, stroke: 1.3pt + ink)
      }
      // 文字标注
      draw.content(P(x0 + 170, ay0 + 24), anchor: "west", text(size: 7.4pt, fill: ink)[FM 脉冲])
    } else {
      // Rhinolophus：CF ~80 kHz，长脉冲；只有末端有短促 FM 下扫（对应振幅包络）
      // 振幅：4 个纺锤形包络
      for (st, dur, ampv) in ((46, 70, 0.85), (150, 66, 0.9), (242, 92, 1.0), (352, 30, 0.45)) {
        let env = ()
        let top = ()
        let bot = ()
        for k in range(0, 41) {
          let s = k / 40
          let sv = calc.sin(s * 180deg)
          let e = sv * sv
          let x = tx(st + s * dur)
          let yc = (ay0 + ay1) / 2
          env.push(P(x, yc - ampv * e * (ay1 - ay0) * 0.36))
          top.push(P(x, yc + 0.8 * ampv * e * (ay1 - ay0) * 0.36))
        }
        draw.line(..env, stroke: 1.2pt + ink)
        // 频率：CF 80 kHz 平线 + 末端 FM 下扫
        let fp = ()
        let t0 = st + dur * 0.9
        // 恒频部分
        if st + dur < 380 {
          draw.line(P(tx(st), fy1 - 80 / 100 * (fy1 - fy0)), P(tx(st + dur), fy1 - 80 / 100 * (fy1 - fy0)), stroke: 1.6pt + ink)
          // 末端下扫
          draw.line(..(P(tx(st + dur), fy1 - 80 / 100 * (fy1 - fy0)), P(tx(st + dur + 10), fy1 - 50 / 100 * (fy1 - fy0))), stroke: 1.6pt + ink)
        } else {
          // 终止蜂鸣：短促宽带 FM
          draw.line(..(P(tx(370), fy1 - 82 / 100 * (fy1 - fy0)), P(tx(382), fy1 - 45 / 100 * (fy1 - fy0))), stroke: 1.5pt + ink)
        }
      }
      // 其余恒频脉冲细节（用细线显示短持续）
      for st in (100, 130, 200, 222) {
        draw.line(P(tx(st), fy1 - 80 / 100 * (fy1 - fy0)), P(tx(st + 8), fy1 - 80 / 100 * (fy1 - fy0)), stroke: 1.2pt + ink)
        draw.line(..(P(tx(st + 8), fy1 - 80 / 100 * (fy1 - fy0)), P(tx(st + 14), fy1 - 55 / 100 * (fy1 - fy0))), stroke: 1.0pt + ink)
      }
      draw.content(P(x0 + 170, ay0 + 24), anchor: "west", text(size: 7.4pt, fill: ink)[CF-FM 脉冲])
    }
  }
})
