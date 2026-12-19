# 配布

- updated_at: 2026-12-20-08-18-11

## 利用先のプロジェクトで導入・更新する

[インストーラー](../../install.sh)は管理対象の `documents/artifacts/` をディレクトリごと置き換える。プロジェクト固有の指示・メモ・編集内容はその外で管理する。ローカルに変更があれば更新前に保全する。Gitへのコミットと公開は利用先が管理する。

1. 信頼できるこのインストーラーを用意する。ローカルでチェックアウトしたものを使うか、この版のインストーラーを含む確認済みのリビジョンからスクリプトを取得する。利用先のプロジェクトルートに通常のディレクトリとして `documents/` を用意する。POSIXシェル、標準的なUnixコマンドと部分クローンに対応したGitを使用する。
2. 利用先のルートで以下のいずれかを実行する。スクリプトのパスは確認済みのものに置き換える。スクリプトは常にGitHubから配布物を取得する。スクリプトをチェックアウトした版と、取得する配布物の版は個別に指定できる。
3. 成功時に表示される取得元のコミットと `artifacts/` のツリーIDを確認する。利用先の更新とともに両方を記録する。差分を確認し、利用先のAIに `documents/artifacts/INDEX.md` を案内する。利用先のプロジェクトで採用条件を適用し、現在の行為に必要な指針を選ぶ。

```sh
sh /path/to/dev-artifacts/install.sh
sh /path/to/dev-artifacts/install.sh --ref refactor/rebuild-dev-artifacts
sh /path/to/dev-artifacts/install.sh --ref "$commit"
```

一つ目は `main`、二つ目は公開済みの開発ブランチを追う。三つ目は `commit` に小文字40桁の完全なコミットIDを設定し、特定の版を再現する。タグは `refs/tags/<tag>` で指定できる。`--help` で使い方を確認できる。未公開の作業ツリーの変更はローカルテストでのみ使用できる。

利用先で導入したファイルをそのままコミットした後、`git rev-parse HEAD:documents/artifacts` の結果と表示されたツリーIDを照合すると、記録された内容を確認できる。

## 公開済みのインストーラーを取得する

インストーラーだけを取得する場合は、このインストーラーを含む確認済みの完全なコミットIDを `installer_commit` に設定する。利用先のプロジェクトで以下を実行し、先ほどの導入コマンドには取得したスクリプトのパスを指定する。

```sh
mkdir -p ./tmp
curl -fsSL "https://raw.githubusercontent.com/Daiki-Yoshida/dev-artifacts/${installer_commit:?}/install.sh" \
  -o ./tmp/dev-artifacts-install.sh
sh ./tmp/dev-artifacts-install.sh --help
```

## 導入時に変更される範囲

インストーラーはファイル本体を除いたGitのメタデータを要求し、取得する版を一つに確定して、一時リポジトリでその版の `artifacts/` ツリーだけを展開する。導入先に配置するのは配布物のファイルだけである。現行形式では通常のMarkdownファイルを使い、ルートの索引とSERA・開発方法論の入口を置く。インストーラーは索引のLabelからの到達性とMarkdownの相対リンク先のファイルを確認する。旧形式は各分類の索引で確認し、SERAを含む配布物が旧形式で置き換わるのを防ぐ。

取得や検証に失敗した場合は既存の配布物を維持する。`documents/.dev-artifacts-install/` が既に存在する場合は、導入処理が進行中か確認する。中断後は、復旧や作業領域の片付けに先立って現在の配布物と `previous/` に保全された内容を確認する。

## DevArtifactsで配布をテストする

Make、Bash、Gitを用意し、DevArtifactsのルートで `make distribution-test` を実行する。テストはファイルプロトコルでローカルのGit配布元を使い、`./tmp/` に一時的な利用先を作る。作業中の配布物とのバイト単位の一致、版の指定、更新、不正な入力の拒否と、利用先のファイル・Gitインデックスの保全を確認する。GitHubからの配布を確認する場合は別の利用先に公開済みのコミットを指定して導入し、結果を記録する。AIが指針をどう適用するかは別途評価する。
