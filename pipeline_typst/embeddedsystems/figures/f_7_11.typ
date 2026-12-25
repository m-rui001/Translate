// 图 7.11 Filter 进程的代码清单（含 IN/OUT 端口）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 740 / 578, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(578, 740, wcm: 14)
  bg()
  // 顶部端口
  circ(40, 40, 14, fill: white, lw: 0.8)
  txt(30, 30, [IN], px: 16)
  circ(250, 40, 14, fill: white, lw: 0.8)
  txt(240, 30, [OUT], px: 16)
  let code = "tau_in(){\\n  READ(IN, sample, 1);\\n  sum+=sample; i++;\\n  DATA=sample; d=DATA;\\n  if(i==N) {\\n    i=0; d=d+c; WRITE(OUT, d, 1);\\n  }\\n  else i++;\\nL0:if (i<N) return;\\n  DATA=sum/N; d=DATA;\\n  if (j==N) {\\n    j=0; d=d+c; WRITE(OUT, d, 1);\\n  }\\n  else j++;\\n  sum=0; i=0; goto L0;\\n}"
  draw.content(P(14, 76), anchor: "north-west", text(size: 8pt, fill: ink, code))
})
