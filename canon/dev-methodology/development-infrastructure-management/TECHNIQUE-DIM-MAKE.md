# DIM-MAKE技法

- updated_at: 2026-12-18-03-13-01

**DIM-MAKE技法は、DIM-COMMAND技法（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-COMMAND.md`）の子技法として、Makeのターゲットからプロジェクトの操作を利用する方法の案である。** Makeを採用する環境の範囲は検討中である。以下はGNU MakeとBashが利用できる環境の例である。

## 入口と処理を組み合わせる

操作を保守するリポジトリのルートで `make help` から目的と呼び出し方を確認できるようにする。ターゲットが公開する名前と引数を `Makefile` に置き、実行対象の照合、処理の順序、結果の確認は操作を実装するスクリプトで扱う。配置はPSM-LAYOUT技法（参照：`dev-methodology/project-structure-management/TECHNIQUE-PSM-LAYOUT.md#保守元と配置先を選ぶ`）に従う。

```makefile
.PHONY: help verify all-down
export TARGET_ENV

help:
	@printf '%s\n' 'make verify  Run the project checks' \
	  'make all-down TARGET_ENV=<name>  Remove one environment, keep its data'

verify:
	bash ./scripts/verify.sh

all-down:
	@test "$(origin TARGET_ENV)" = "command line" || { echo 'Specify TARGET_ENV on the command line' >&2; exit 2; }
	@test -n "$$TARGET_ENV" || { echo 'Specify TARGET_ENV' >&2; exit 2; }
	bash ./scripts/all-down.sh "$$TARGET_ENV"
```

この例では `make all-down TARGET_ENV=maple-game-save-test` で検証環境をコマンドラインで明示する。環境変数だけで対象を引き継いだ場合や値が空の場合は、撤収前に停止する。`all-down.sh` は受け取った識別子全体を管理対象と照合し、対象の確定後に撤収する。名前が似ている通常環境の稼働と保存データが保たれることを確かめる。

`make verify` では `verify.sh` が対象の版と検証範囲を示して実行する。検証に失敗する入力を使い、スクリプトの失敗がMakeの終了状態からも分かることを確かめる。
