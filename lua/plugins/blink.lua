return {
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        -- LazyVim デフォルトの "enter" preset は <CR>(Enter) に補完確定を割り当てるため、
        -- 補完候補が出ている状態で改行/IME変換しようとすると候補が入ってしまう。
        -- "default" preset は <CR> を割り当てず、確定は <C-y> のみ。
        -- これでコードでも Markdown でも Enter=改行/IME確定、<C-y>=補完確定 に統一される。
        preset = "default",
      },
    },
  },
}
