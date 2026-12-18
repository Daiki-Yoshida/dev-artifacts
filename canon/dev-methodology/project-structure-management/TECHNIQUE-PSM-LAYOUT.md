# PSM-LAYOUT技法

- updated_at: 2026-12-18-09-46-08

**PSM-LAYOUT技法（標準ディレクトリ配置技法）**は、製品とその開発に使う設定・テスト・ツールについて、誰が変更を引き受け、何を次の開発でも使うかに合わせて、配置先とGitの追跡範囲を定める技法である。以下は配置手順の仕様案である。必要になった場所から作る。

対象を保守するリポジトリで共有ファイルを追跡し、プロジェクトルートのGitでローカル専用の領域を除外する。単一リポジトリと管理ルート構成のどちらにも適用できる。

## 保守元と配置先を選ぶ

`<project-root>` は今回開発するプロジェクトのルート、`<repo-root>` は対象を保守するリポジトリの作業ツリーのルートを表す。単一リポジトリでは両者が一致する。管理ルート構成では、たとえばサーバー固有のテストはサーバーのGitで、画面とサーバーを通すテストは結合を保守する管理ルートのGitで追跡する。PSM-ROOT技法の所有と配置（参照：`dev-methodology/project-structure-management/TECHNIQUE-PSM-ROOT.md#所有と配置を決める`）

| 用途 | 新設時の標準パス | 管理方法 |
| --- | --- | --- |
| 共有する設定・既定値 | `<repo-root>/config/<ファイル名>` | 設定項目の名前、値の範囲、必須条件を変更するリポジトリで保守する。 |
| 設定の見本 | `<repo-root>/config/<ファイル名>.example` | `.env.example` や `client.json.example` に、共有できる項目名・形式・ダミー値を示す。対応する設定と一緒に改訂する。 |
| 繰り返し実行するテスト | `<repo-root>/tests/<対象名>/<ファイル名>` | 振る舞いを引き受けるリポジトリで保守する。 |
| テスト用の固定入力 | `<repo-root>/tests/<対象名>/fixtures/<ファイル名>` | 複数のテスト群で共有する入力は `<repo-root>/tests/fixtures/<ファイル名>` に置く。どちらもGitで追跡する。 |
| 繰り返し使う開発用スクリプト | `<repo-root>/scripts/` | その操作を保守するリポジトリで追跡する。直下のファイル（例：`scripts/verify-save.sh`）も、責務ごとに分けた下位のフォルダ（例：`scripts/verification/`、`scripts/common/`）もここに置く。フレームワークが `scripts/` を製品コードに使う場合は、開発用に `tools/scripts/` などを設ける。 |
| 一時ファイル・一度限りの比較結果 | `<project-root>/tmp/<用途名>/<ファイル名>` | 保存先を指定できる場合はプロジェクトルートの `./tmp/` にまとめ、OSの `/tmp/` の利用はなるべく避ける。 |
| 追加のGit作業ツリー | `<project-root>/.worktrees/` 配下 | 配置先を親の追跡から除外し、各作業ツリーの変更は所有元のGitで管理する。一件のWorkに割り当てる手順はWork方法論に従う。Workドキュメントと専用worktreeの配置（参照：`dev-methodology/work/WORKSPACE.md#workドキュメントと専用worktreeの配置`） |
| ローカルで保護する実値・鍵 | `<project-root>/.secrets/` 配下 | プロジェクト全体で一カ所に集約する。例は `./.secrets/.env` と `./.secrets/.env.local`。PSM-SECRETS技法（参照：`dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md`） |

`<ファイル名>` は拡張子も含む。設定を保守するリポジトリに同じ用途の置き場があればそれを使う。たとえば `deploy/config/` に設定を集めていれば、見本も `deploy/config/.env.example` に置く。ツールが所定のパスを要求する設定はその位置に置く。同種のものをまとめるディレクトリ名には `tests/` や `fixtures/` のように英語の複数形を使い、複数語の用途名は `save-compatibility/` のようにハイフンでつなぐ。

## 利用が変わったファイルを移す

ゲーム全体でセーブ形式を開発する場合、`server/` で実行した変換の途中結果も、ゲームの `./tmp/save-migration/` に置く。サーバー自体を独立したプロジェクトとして扱うときは、サーバーのルートを基準にする。

- ある入力を今後の互換性テストでも使うと決めたら、共有できるテストデータを `server/tests/save-compatibility/fixtures/v1-save.json` に用意し、それを読むテストと一緒にサーバーのGitで追跡する。
- ゲーム全体の変換検証を毎回行うことにしたら、その操作を管理ルートの `scripts/verify-save.sh` で保守する。各回の比較結果はゲームの `./tmp/save-migration/` に出力する。

## プロジェクトルートを維持する

1. ツールの導入・更新時には `ls -A` などでルート直下の隠し項目も確認する。各項目を誰が読み書きし、そこで何の役割を果たすかを確かめる。`README.md` やルートで検出される設定など、その位置を必要とするものだけを直下に置く。Gitで除外する項目にも同じ規則を適用する。
2. 移動できる設定・生成物には、用途に合う読み込み先・出力先を指定する。たとえばテストツールが直下に `.test-report` を作るなら、一時的な結果を `./tmp/test-run/` に向ける。通常のテストを実行し、新しい場所に結果ができ、旧位置に再生成されないことを確かめる。
3. `<project-root>/.gitignore` に次のルート相対パターンを置く。`git check-ignore -v -- tmp/save-migration/result.json` で、未追跡の結果に適用される規則を確かめられる。

```gitignore
/tmp/
/.worktrees/
/.secrets/
```

既存プロジェクトへの導入時は `git ls-files -- tmp/` で共有中の資料を確認する。除外規則を追加しても追跡済みの資料は残る。今後も使う資料はその保守元へ移し、利用側の参照を更新してから一時領域として運用する。
