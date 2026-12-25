// 代码截图转录：fig_ch07_x03（R 代码：模型编译与训练，9 行）
// 原图 1440×328，顶部横线 (1, 56, 1438)，底部横线 (326, 56, 1437)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 328, 56,
  (1, 56, 1438), (326, 56, 1437),
  (
    "path0 <- \"path_for_callback\"",
    "CBs   <- callback_model_checkpoint(path0, monitor = \"val_loss\", verbose = 0,",
    "                      save_best_only = TRUE, save_weights_only = TRUE)",
    "#",
    "model %>% compile(loss = 'poisson', optimizer = 'nadam')",
    "fit <- model %>% fit(list(Xlearn, Vlearn),  Ylearn, validation_split=0.1,",
    "                batch_size=10000, epochs=1000, verbose=0, callbacks=CBs)",
    "#",
    "load_model_weights_hdf5(model, path0)",
  ),
)
