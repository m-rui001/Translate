// 原图：code/ch14_15.png（876×33px）。
#set page(width: 315.36pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "event_log_trimmed |> process_map(frequency(\"absolute-case\"))")
