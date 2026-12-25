// =====================================================================
// 图 2.13 —— FFF 设备初始层建造的 G 代码片段
// 原图：figures/fig2.13.jpg（510×545）
// 结构：纯文本代码清单（等宽字体、白底黑字），共 16 行（含注释）。
// =====================================================================
#set page(width: 10.5cm, height: 11.2cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans Mono CJK SC"), size: 9.4pt, lang: "zh", region: "cn", hyphenate: false)

#let gcode = (
  "; Layer 0",
  "M106 S0; turn off fan",
  "; rapid-leaky",
  "G1 X3.000 Y3.800 Z0.200; rapid",
  "G1 E4.50000 F1500; engage filament",
  "; bead-prime",
  "G1 X222.000 E15.48537 F450",
  "G1 E10.98537 F1500; retract filament",
  "; rapid-dry",
  "G1 X103.610 Y42.295 F9000; rapid",
  "G1 E15.48537 F1500; engage filament",
  "; bead-skirt/brim",
  "G1 X103.569 Y42.349 E15.48621 F1800",
  "G1 X103.626 Y42.423 E15.48738",
  "G1 X103.359 Y42.628 E15.49161",
  "G1 X97.025 Y51.050 E15.62375",
  "G1 X92.988 Y51.840 E15.67534",
  "G1 X84.664 Y51.858 E15.77972",
)

// 版心底色 + 逐行文本（与原图行序一一对应）
#block(width: 100%, height: 100%, fill: white, inset: (x: 8pt, y: 8pt))[
  #set par(justify: false, leading: 0.62em)
  #for i in range(gcode.len()) [
    #gcode.at(i)\
  ]
]
