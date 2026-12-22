#set page(width: 16.5cm, height: 10cm, margin: 1cm)
#let fs = 1.279
#let d = (file: "figures/fig_3_2.svg", x0: 186.2, y0: 91.1, w: 196.2, h: 118.1)
#let W = d.w * fs
#let H = d.h * fs
#box(width: W * 1pt, height: H * 1pt, {
  place(top + left, image(d.file, width: W * 1pt))
  let labels = (
    ((199.7, 96.2, 240.2, 104.2), 8.0, true, [期望]),
    ((332.8, 96.2, 364.5, 104.2), 8.0, true, [注意]),
    ((268.1, 145.2, 304.9, 153.2), 8.0, true, [知觉]),
    ((251.5, 195.6, 321.4, 203.6), 8.0, true, [感觉信息]),
  )
  for (bb, sz, bold, txt) in labels {
    let (x0, y0, x1, y1) = bb
    let dx = (x0 - d.x0) * fs
    let dy = (y0 - d.y0) * fs
    let lw = (x1 - x0) * fs
    let lh = (y1 - y0) * fs
    place(top + left, dx: dx * 1pt, dy: dy * 1pt,
      box(width: lw * 1pt, height: lh * 1pt, align(center + horizon,
        text(font: ("Noto Sans SC", "Times New Roman"), size: sz * fs * 0.96pt, weight: if bold { "bold" } else { "regular" }, txt))))
  }
})
