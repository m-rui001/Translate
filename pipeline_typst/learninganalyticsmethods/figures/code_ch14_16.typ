// 原图：code/ch14_16.png（876×66px）；重排为两行相对频率过程图代码。
#set page(width: 315.36pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "event_log_trimmed |> process_map(frequency(\"relative\"))
event_log_trimmed |> process_map(frequency(\"relative-case\"))")
