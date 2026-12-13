# 作業場所とリポジトリ

- updated_at: 2026-12-13-20-21-02

リポジトリで作業するときは、プロジェクト全体の文書と作業調整を担うリポジトリの基準作業ツリー（**Project Root**）から、そのWorkに適用される指示と変更先を確かめる。単一リポジトリでは、そのリポジトリが管理用の役割も担える。管理ルートとコンポーネントを分けた構成では、Project Rootの案内から必要なリポジトリを選ぶ。テストや編集は、その操作が対象とするcheckoutで行う。SIPM-ROOT技法の仕様案（参照：`dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ROOT.md`）

## Workドキュメントと専用worktreeの配置

WORK-DOCUMENTS技法の適用時は、作業文書を管理用リポジトリの `documents/works/<work-type>/<work-name>/` に置く。調査や文書編集だけで完結するWorkでも文書の配置は同じである。専用のcheckoutが必要な場合は、同じWork Identityで対象リポジトリのworktreeを用意する。以下の `.worktrees/` の配置は暫定の標準である。作業文書の構成と索引の例（参照：`dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと`）

```text
<project-root>/
├── documents/works/<work-type>/<work-name>/             Work Identityに対応する作業文書
│   ├── INDEX.md                                         Work全体の前提と作業文書への入口
│   ├── STATE.md                                         現在地・残件・次の作業
│   ├── context/                                         Work固有の知識をラベルから辿る
│   └── records/                                         発言・資料・検証結果の原記録
└── .worktrees/<work-type>/<work-name>/<repository-selector>/   必要に応じて用意するcheckout
```

たとえばゲーム本体と物理エンジンにまたがる修正の文書は `documents/works/fix/character-position/` で管理し、プロジェクト所定の基準ブランチから共有する。物理エンジン専用のworktreeにあるソースと履歴は、物理エンジンのリポジトリが所有する。

## 変更するリポジトリとcheckoutを選ぶ

ゲーム本体を `game`、物理エンジンを `physics` と呼ぶプロジェクトなら、その識別子（repository selector）とWork Identityの組で各変更先を決める。識別子はプロジェクト内でリポジトリを特定する名前で、各リポジトリの基準ブランチ名は別に確認する。

既存のcheckoutで作業できるならそれを使う。同じリポジトリに並行して書き込む、別ブランチを安定した場所に残す、独立して破棄できる環境が要る、といった事情があれば専用worktreeを作る。たとえば `physics` だけに分離が要るなら `.worktrees/fix/character-position/physics/` を使い、`game` は既存のcheckoutで扱える。管理用リポジトリ自身のツールや契約を変えるときも、独立した開発・レビューが必要な変更に応じてブランチを選ぶ。

## 専用worktreeを扱う場合

作成・確認・削除にはプロジェクトが提供する操作を使う。たとえば `DIR` で対象を渡すMakeインターフェイスを持つプロジェクトなら、次の操作で物理エンジンのcheckoutを指定できる。Work全体のディレクトリを渡すだけでは、どのリポジトリを扱うかは決まらない。

```sh
make DIR=.worktrees/fix/character-position/physics/ worktree-create
make DIR=.worktrees/fix/character-position/physics/ worktree-status
```

- **作成する。** プロジェクトの作成操作に対象を渡し、Work、リポジトリ、ブランチ、配置先が一致することを確かめる。新規ブランチの開始点には、明示した版またはプロジェクト所定の版を使う。追跡するリモートブランチは別に決める。既に正しく登録されていれば再利用し、別の内容や書き込み中のcheckoutと衝突したら既存の状態を保つ。
- **配置を確認する。** Gitの登録情報でリポジトリ・ブランチ・パス・HEADと未保存の変更を確認する。管理用リポジトリ自体を専用worktreeに展開するときは、入れ子のcheckout内ではプロジェクトの `.worktrees/` を展開対象から外す。Project Root側では作業文書の追跡を保つ。この扱いは管理用リポジトリの役割に従う。独立した構成リポジトリはそれ自身の配置に従う。
- **取り除く。** 登録済みの対象と所有元、変更・コミットの保存状態を確かめ、当該worktreeだけを通常の削除操作で外す。未コミットの変更があれば保存先を確かめるまで保留する。ブランチ、兄弟リポジトリ、Workドキュメントには別々の寿命がある。途中で作成に失敗した場合も、その試行で作ったものだけを安全に戻せる範囲で扱う。
