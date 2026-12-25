// 图 12.8：开启 lambda_6 参数效应下的薄壁剖面（phi 与 mu 随 r）
#set page(width: 15cm, height: (15 * 409 / 1223) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1223
#let H = 409
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：phi/phi_init vs r
  let ox = 50
  let oy = 45
  let w = 480
  let h = 340
  let Xp = (v) => ox + v / 8e10 * w
  let Yp = (v) => oy + (1.05 - v) / 1.1 * h
  axis-box(P, ox, oy, ox + w, oy + h, (0, 2, 4, 6, 8), (0, 0.2, 0.4, 0.6, 0.8, 1.0), xlab: $r$, ylab: $phi slash phi_"init"$, fs: 7pt)
  // 红色曲线：lambda6=0（点线）、1.6e12（点划）、1.83e12（虚线）、Thin Wall（实线）
  plot-line(Xp, Yp, P, ((0, 1.0), (0.05e10, 0.95), (0.15e10, 0.55), (0.3e10, 0.25), (0.6e10, 0.09), (1.2e10, 0.03), (2.5e10, 0.012), (5e10, 0.005), (8e10, 0.002)), red, smooth: true, w: 1.2pt, dash: "dotted")
  plot-line(Xp, Yp, P, ((0, 1.0), (0.08e10, 0.98), (0.12e10, 0.7), (0.18e10, 0.25), (0.3e10, 0.1), (0.6e10, 0.04), (1.5e10, 0.015), (4e10, 0.006), (8e10, 0.003)), red, smooth: true, w: 1.2pt, dash: "dash-dotted")
  plot-line(Xp, Yp, P, ((0, 1.0), (1.5e10, 0.995), (1.9e10, 0.92), (2.15e10, 0.7), (2.4e10, 0.35), (2.8e10, 0.14), (3.5e10, 0.06), (5e10, 0.02), (8e10, 0.008)), red, smooth: true, w: 1.2pt, dash: "dashed")
  plot-line(Xp, Yp, P, ((0, 1.0), (2.45e10, 1.0), (2.45e10, 0.0), (8e10, 0.0)), red, smooth: false, w: 1.2pt)
  draw.content(P(ox + 240, oy + 85), anchor: "west", text(size: 8pt)[$lambda_6 = 0$])
  draw.content(P(ox + 240, oy + 120), anchor: "west", text(size: 8pt)[$lambda_6 = 1.6 times 10^(12)$])
  draw.content(P(ox + 240, oy + 155), anchor: "west", text(size: 8pt)[$lambda_6 = 1.83 times 10^(12)$])
  draw.content(P(ox + 240, oy + 190), anchor: "west", text(size: 8pt)[Thin Wall])
  // 图例线段
  for (i, dsh) in ("dotted", "dash-dotted", "dashed", "solid").enumerate() {
    draw.line(P(ox + 180, oy + 85 + i * 35), P(ox + 225, oy + 85 + i * 35), stroke: (paint: red, thickness: 1pt, dash: if dsh == "solid" { none } else { dsh }))
  }
  draw.content(P(ox + 360, oy + 80), text(size: 8pt)[gamma = 10])
  // 右：mu/mu_init vs r
  let rx0 = 650
  let rw = 460
  let rh = 340
  let RX = (v) => rx0 + v / 8e10 * rw
  let RY = (v) => oy + (1.05 - v) / 3.05 * rh
  axis-box(P, rx0, oy, rx0 + rw, oy + rh, (0, 2, 4, 6, 8), (-2, -1.5, -1, -0.5, 0, 0.5, 1), xlab: $r$, ylab: $mu slash mu_"init"$, fs: 7pt)
  // 蓝色曲线
  plot-line(RX, RY, P, ((0, 0.0), (0.05e10, 0.8), (0.1e10, 0.95), (0.3e10, 0.99), (0.5e10, 1.0), (3e10, 1.0), (8e10, 1.0)), blue, smooth: true, w: 1.2pt, dash: "dotted")
  plot-line(RX, RY, P, ((0, 0.0), (0.1e10, 0.15), (0.2e10, 0.65), (0.25e10, 0.25), (0.32e10, -0.55), (0.36e10, 0.55), (0.48e10, 0.9), (0.55e10, 0.98), (1e10, 1.0), (8e10, 1.0)), blue, smooth: true, w: 1.2pt, dash: "dash-dotted")
  plot-line(RX, RY, P, ((0, 0.0), (0.3e10, 0.05), (0.34e10, 0.18), (0.38e10, 0.1), (0.42e10, -0.6), (0.45e10, -1.3), (0.5e10, -0.85), (0.62e10, 0.65), (0.8e10, 0.9), (1.1e10, 0.98), (8e10, 1.0)), blue, smooth: true, w: 1.2pt, dash: "dashed")
  plot-line(RX, RY, P, ((0, 0.0), (0.5e10, -0.02), (0.9e10, -0.12), (1.4e10, -0.3), (1.9e10, -0.6), (2.4e10, -1.05), (2.8e10, -1.55), (3.1e10, -1.95), (3.15e10, 1.0), (8e10, 1.0)), blue, smooth: true, w: 1.2pt)
  let lx = rx0 + 250
  let legr = (($lambda_6 = 0$, "dotted"), ($lambda_6 = 1.6 times 10^(12)$, "dash-dotted"), ($lambda_6 = 1.83 times 10^(12)$, "dashed"), ("Thin Wall", none))
  for (i, e) in legr.enumerate() {
    let (lab, dsh) = e
    draw.line(P(lx, 260 + i * 26), P(lx + 55, 260 + i * 26), stroke: (paint: blue, thickness: 1.1pt, dash: if dsh == none { none } else { dsh }))
    draw.content(P(lx + 62, 260 + i * 26), anchor: "west", text(size: 8pt, lab))
  }
})
