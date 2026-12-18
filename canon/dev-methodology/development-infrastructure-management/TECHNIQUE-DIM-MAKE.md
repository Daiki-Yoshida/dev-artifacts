# DIM-MAKE技法

- updated_at: 2026-12-18-13-56-21

**DIM-MAKE技法は、DIM-PROCEDURE技法（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md`）の子技法として、Makeのターゲットを通じてプロジェクトの公開手順を提供する。**

## 採用条件と採用依存

- **採用条件**　操作の実行環境でMakeを利用できる場合、DIM-PROCEDURE技法とDIM-MAKE技法をともに必須とする。実行環境の利用規則と権限に従ってMakeを導入し、利用できる場合も含む。
- **採用依存**　初版では公開手順の入口にMakeを指定する。依存先の導入と利用には開発方法論の共通規則（参照：`dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存`）を適用する。

## 公開ターゲットを命名する

DIM-PROCEDURE技法の命名規則（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md#公開する手順を命名する`）を、次のようにターゲット名に反映する。

1. 英小文字の単語をハイフンでつなぎ、原則として広い対象から具体的な対象へ並べる。同じ対象や責務の操作には共通の接頭辞を付け、一覧や入力補完で候補を絞れるようにする。
2. 同じ行為・特性には一貫した接尾辞を使う。たとえば `backend-unit-test` と `backend-integration-test` は検証範囲を、`backend-unit-test` と `frontend-unit-test` は検証対象を区別する。操作を選ぶために必要な違いを短く表す。
3. 同じ操作を管理ルートとコンポーネントの両方で公開する場合は、両方で対象を含めた同じターゲット名を使う。

## 各入口に `make help` を用意する

**公開操作を提供する各Makefileに、DIM-PROCEDURE技法の操作確認手段として `help` ターゲットを用意する。** `help` は呼び出した入口自身を案内するため、どの管理境界でも接頭辞を付けず `make help` で利用する。操作名、用途、必要な引数、呼び出し方を示し、必要に応じて詳細な手順書へ案内する。案内の表示だけで開発操作が始まらないようにする。

たとえば管理ルートで `make help` を実行すると、その入口から実行できる操作と、コンポーネントの操作を調べる方法が分かる。次の例では管理ルートもバックエンドの単体テストを提供し、実行をバックエンドの公開ターゲットに委ねる。

管理ルートの `Makefile`

```makefile
.PHONY: help backend-unit-test

help:
	@printf '%s\n' 'make backend-unit-test  Run backend unit tests' \
	  'make -C backend help    List backend operations'

backend-unit-test:
	$(MAKE) -C backend backend-unit-test
```

コンポーネントの `backend/Makefile`

```makefile
.PHONY: help backend-unit-test backend-integration-test

help:
	@printf '%s\n' 'make backend-unit-test         Run backend unit tests' \
	  'make backend-integration-test  Run backend integration tests'

backend-unit-test:
	bash ./scripts/verification/unit.sh

backend-integration-test:
	bash ./scripts/verification/integration.sh
```

管理ルートからは `make backend-unit-test`、コンポーネント内からも `make backend-unit-test` で同じ検証を実行できる。結合テストは `make -C backend help` で見つけ、管理ルートから `make -C backend backend-integration-test` で実行できる。

## 単一リポジトリでスクリプト群に委ねる例

ターゲットは呼び出しに必要な引数を受け取り、`scripts/` 内部の実装に処理を委ね、成否を呼び出し側に返す。

以下はGNU MakeとBashを使う単一リポジトリの例である。リポジトリのルートから実行する。スクリプトの配置はPSM-LAYOUT技法（参照：`dev-methodology/project-structure-management/TECHNIQUE-PSM-LAYOUT.md#保守元と配置先を選ぶ`）に従う。

```text
<repo-root>/
├── Makefile
└── scripts/
    ├── common/
    │   └── logging.sh
    ├── verification/
    │   ├── verify.sh
    │   ├── backend/
    │   │   └── test.sh
    │   └── frontend/
    │       └── test.sh
    └── environment/
        ├── all-down.sh
        └── docker/
            ├── workers.sh
            └── compose.sh
```

```makefile
.PHONY: help project-all-test local-stack-down
export TARGET_ENV

help:
	@printf '%s\n' 'make project-all-test  Run all backend and frontend tests' \
	  'make local-stack-down TARGET_ENV=<name>  Remove one local stack, keep its data'

project-all-test:
	bash ./scripts/verification/verify.sh

local-stack-down:
	@test "$(origin TARGET_ENV)" = "command line" || { echo 'Specify TARGET_ENV on the command line' >&2; exit 2; }
	@test -n "$$TARGET_ENV" || { echo 'Specify TARGET_ENV' >&2; exit 2; }
	bash ./scripts/environment/all-down.sh "$$TARGET_ENV"
```

## スクリプト群を一つのプログラムとして設計する

**公開する操作の単位と、内部で処理を分割する単位はそれぞれの責務に合わせて決める。** 一つのターゲットから複数のファイルに分けた処理を利用でき、複数の手順から同じ実装を共有できる。共通関数や個々の処理の呼び出し方は `scripts/` 内部で管理する。

### 検証をまとめて実行する

この例でプロジェクトのテスト対象はバックエンドとフロントエンドである。`make project-all-test` では、`verification/verify.sh` が検証の順序と失敗時の扱いを引き受ける。次の例は `Makefile` と同じ作業ディレクトリで動く。両方の検証で使うログ関数を読み込み、バックエンドの検証に成功したらフロントエンドの検証に進む。

`scripts/common/logging.sh`

```bash
log_step() {
    printf '[%s] %s\n' "$1" "$2" >&2
}
```

`scripts/verification/verify.sh`

```bash
set -eu
source ./scripts/common/logging.sh

for component in backend frontend; do
    log_step "$component" start
    if bash "./scripts/verification/$component/test.sh"; then
        log_step "$component" passed
    else
        status=$?
        log_step "$component" failed
        exit "$status"
    fi
done
```

各 `test.sh` は担当する検証の対象の版と範囲を示し、必要な環境で検証を実行して成否を返す。検証に失敗する入力を使い、どの処理で止まったかをログから特定でき、Makeの終了状態から失敗を判別できることを確かめる。

### 検証環境を一括撤収する

`make local-stack-down TARGET_ENV=maple-game-save-test` では、撤収するローカル環境を一つ指定する。対象にはその環境のAPI・DB・補助処理が含まれる。環境変数だけで対象を引き継いだ場合や値が空の場合は、入口で停止する。

`environment/all-down.sh` も `source ./scripts/common/logging.sh` で同じログ関数を利用する。受け取った識別子全体を管理対象と照合し、対象を確定してから `docker/workers.sh` と `docker/compose.sh` の処理を組み合わせる。補助処理の終了に必要なサービスを維持しながら撤収し、保持対象と並行環境が利用できることを確かめる。DIM-DOCKER技法（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#一括展開撤収の実装例`）

たとえば補助処理の生成方法が変わったときは、`workers.sh` の対象特定と終了処理を更新する。一括撤収の契約が同じなら、利用主体は引き続き同じターゲットと引数で撤収できる。
