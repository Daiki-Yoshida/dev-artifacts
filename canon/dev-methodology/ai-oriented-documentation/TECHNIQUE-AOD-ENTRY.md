# AOD-ENTRY技法

- updated_at: 2026-12-18-09-46-08

**AOD-ENTRY技法は、プロジェクトルートの `README.md` と `AGENTS.md` などを通じて、人とエージェントにプロジェクトの全体像を示し、最初に参照する文書群へ案内する技法である。**

## プロジェクトの入口を整える

プロジェクトルートで伝えるのは、ここで何を開発しているか、全体がどう構成されているか、どこから読み始めればよいかである。

- **`README.md`** には、人がプロジェクトを理解できるように、名称、目的、誰に何を提供するかを書く。利用者や開発者に向けて、それぞれの文書群の入口を案内する。人間向けの訳文がある場合はその入口を示す。
- **`AGENTS.md`** には、エージェントが作業対象を把握できるように、プロジェクトの目的と扱う範囲を簡潔に書く。作業を始めるときに最初に読む正本の索引を示す。ツールごとに指示ファイルが異なる場合も、同じ範囲には共通の入口を案内する。

## 文書群の中で案内を引き継ぐ

`documents/` などの文書群に入ったら、`INDEX.md` のラベルから、対象や行為に応じて読む文書を選べるようにする。探索に先立って守る規則があれば、最初の索引でその規則を収めた文書を明示する。具体的な規則、仕様、操作手順、個別の進捗はそれぞれの本文で管理する。AOD-NAVIGATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md`）

## 同じゲームプロジェクトの記述例

ゲーム本体とマップエディタを一緒に開発するプロジェクトを例にする。

`./README.md`

```markdown
# 島の地図帳

- updated_at: 2026-12-01-09-00-00

島々を探索する2D RPGです。付属のマップエディタで、自分の島を作って遊べます。

- [遊び方と島の作り方](./guide/ja/INDEX.md) — プレイヤーとマップ制作者向けのガイドです。
- [開発文書](./documents/ja/INDEX.md) — ゲーム本体とエディタの構成や開発の進め方を案内します。
```

`./AGENTS.md`

```markdown
# 島の地図帳

- updated_at: 2026-12-01-09-00-00

This project develops a 2D RPG and its map editor. Both use the same map format.

Start with the [development documentation](./documents/INDEX.md) before exploring the repository.
```

マップ形式を改訂したときは、開発文書の中で仕様と検証手順を更新する。マップ制作者の操作も変わるなら、利用ガイドも更新する。プロジェクトの説明と文書群の入口が変わらなければ、ルートの二つのファイルはそのまま使える。

## 案内を確かめる

ルートから人とエージェントの両方の経路を辿る。最初の案内で適切な文書群を選べるか、その先の索引から必要な本文へ進めるかを確かめる。文書群の構成を変えたときは、入口の説明とリンク先を合わせて見直す。

入口の保守元と配置はPSM方法論（参照：`dev-methodology/project-structure-management/PSM.md`）で扱う。案内先での操作の提供はDIM-PROCEDURE技法（参照：`dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md`）で扱う。
