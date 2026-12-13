# 作業場所とリポジトリ

- updated_at: 2026-12-13-20-55-32

リポジトリで作業するときは、プロジェクト全体の文書と作業調整を担うリポジトリの基準作業ツリー（**Project Root**）から、そのWorkに適用される指示と変更先を確かめる。単一リポジトリでは、そのリポジトリが管理用の役割も担える。管理ルートとコンポーネントを分けた構成では、Project Rootの案内から必要なリポジトリを選ぶ。テストや編集は、その操作が対象とするcheckoutで行う。SIPM-ROOT技法の仕様案（参照：`dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ROOT.md`）

## Workドキュメントと専用worktreeの配置

各Workの作業文書を管理用リポジトリの `documents/works/<work-type>/<work-name>/` に置く。調査や文書編集だけで完結するWorkでも文書の配置は同じである。作業文書の構成と索引の例（参照：`dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと`）

```text
<project-root>/
├── documents/works/<work-type>/<work-name>/             Work Identityに対応する作業文書
│   ├── INDEX.md                                         Work全体の前提と作業文書への入口
│   ├── STATE.md                                         現在地・残件・次の作業
│   ├── context/                                         Work固有の知識をラベルから辿る
│   └── records/                                         発言・資料・検証結果の原記録
└── .worktrees/<work-type>/<work-name>/<worktree-name>/  一つの専用worktree
```

専用worktreeは `<project-root>/.worktrees/<work-type>/<work-name>/` の直下に並べる。**`<worktree-name>` は、そのWork内で一つの作業ツリーを識別する名前である。** 同じリポジトリから複数のworktreeを用意するときも、それぞれに異なる名前を付ける。

たとえば `feature/recommendation` で実装と実験を並行して進める。バックエンドとフロントエンドの各リポジトリから、実装用と実験用のブランチを一つずつ展開する。

```text
<project-root>/
├── documents/works/feature/recommendation/
└── .worktrees/feature/recommendation/
    ├── backend/         バックエンドの実装
    ├── backend-test/    同じバックエンドの別ブランチで実験
    ├── frontend/        フロントエンドの実装
    └── frontend-test/   同じフロントエンドの別ブランチで実験
```

ここでは用途を示すために `-test` を使った。各worktreeの名前は、そのWorkで作業先を区別できるように選ぶ。作業文書は一件のWorkで共有し、各worktreeの変更は所有元のリポジトリで管理する。

## 変更するリポジトリとcheckoutを選ぶ

変更対象を所有するリポジトリを特定し、作業するブランチや版に対応するcheckoutを選ぶ。たとえば `backend-test/` で実験を続けるときは、Gitの登録情報で所有元がバックエンドのリポジトリであり、実験用ブランチが展開されていることを確かめる。

既存のcheckoutで作業できるならそれを使う。同じリポジトリに並行して書き込む、別ブランチを安定した場所に残す、独立して破棄できる環境が要る、といった事情があれば専用worktreeを作る。たとえばゲーム本体（`game`）と物理エンジン（`physics`）にまたがる修正で、物理エンジンだけに分離が要るなら `.worktrees/fix/character-position/physics/` を使い、`game` は既存のcheckoutで扱える。管理用リポジトリ自身のツールや契約を変えるときも、独立した開発・レビューが必要な変更に応じてブランチを選ぶ。

## 専用worktreeを扱う場合

作成・確認・削除にはプロジェクトが提供する操作を使う。作成時は所有元のリポジトリ、ブランチまたは対象の版、配置先を指定する。たとえばプロジェクトの設定で配置先と所有元・ブランチが対応付けられていれば、次のように `DIR` で個々のworktreeを指定できる。

```sh
make DIR=.worktrees/fix/character-position/physics/ worktree-create
make DIR=.worktrees/fix/character-position/physics/ worktree-status
```

- **作成する。** プロジェクトの作成操作に対象を渡し、Work、リポジトリ、ブランチまたは対象の版、配置先が一致することを確かめる。新規ブランチの開始点には、明示した版またはプロジェクト所定の版を使う。追跡するリモートブランチは別に決める。既に正しく登録されていれば再利用し、別の内容や書き込み中のcheckoutと衝突したら既存の状態を保つ。
- **配置を確認する。** Gitの登録情報でリポジトリ・ブランチ・パス・HEADと未保存の変更を確認する。管理用リポジトリ自体を専用worktreeに展開するときは、入れ子のcheckout内ではプロジェクトの `.worktrees/` を展開対象から外す。Project Root側では作業文書の追跡を保つ。この扱いは管理用リポジトリの役割に従う。独立した構成リポジトリはそれ自身の配置に従う。
- **取り除く。** 登録済みの対象と所有元、変更・コミットの保存状態を確かめ、当該worktreeだけを通常の削除操作で外す。未コミットの変更があれば保存先を確かめるまで保留する。ブランチ、兄弟リポジトリ、Workドキュメントには別々の寿命がある。途中で作成に失敗した場合も、その試行で作ったものだけを安全に戻せる範囲で扱う。
