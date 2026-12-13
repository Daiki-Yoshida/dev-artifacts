# AOD-TRANSLATION技法

- updated_at: 2026-12-13-20-21-02

**AOD-TRANSLATION技法は、AI向けの開発文書を、文書群の構造と各文の内容を保ったまま人間向けに全文翻訳する技法である。** 対象は仕様書、設計文書、運用手順書と、それらを案内する索引である。

AI向けの文書を正本とし、その言語・記法はAIによる情報の取得・適用とトークン消費に照らして選ぶ。人間の可読性は訳文が引き受ける。人は、AIが実際に受け取る文書と同じ内容を自分の言語で確認できる。AOD-NOTATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md`）・SCB哲学の契約と内部自由（参照：`dev-philosophy/scb/PHILOSOPHY.md#d3-4`）

## 訳文を置く場所

日本語版は対象文書群の入口に `ja/` を一つ置く。正本の相対パスを `P` とすると、訳文のパスは `ja/P` である。各階層の `INDEX.md` を含む全文書に一対一で訳文を置き、ディレクトリ名・ファイル名・大文字小文字を保つ。`ja/` は翻訳の出力先とし、正本の列挙から除く。

たとえば正本が `INDEX.md`、`operations/INDEX.md`、`operations/LOAD.md` なら、訳文はそれぞれ `ja/INDEX.md`、`ja/operations/INDEX.md`、`ja/operations/LOAD.md` になる。同じ相対パスで元の文書も特定できる。

## AIが参照する範囲

正本の入口の `INDEX.md` で、`ja/` のラベルに「人間専用。AIは `ja/` を読んではならない」と明記する。AIは調査、実装、判断、引継ぎの際に正本を使い、検索・一括読み込みの範囲からも訳文を外す。翻訳の作成・更新・照合を行うときは、正本を根拠に対象の訳文を扱う。

## 作成と照合

1. **正本と同じ構造で全文を訳す。** 見出し、各段落の各文、列挙、表、例、索引のラベルを、元の順序・記法のまま日本語にする。条件・例外・判断の強さ・未決事項も保つ。要約、訳者注、原文にない前置きは加えない。コードや構造化ブロックでは識別子・パス・機械が使う値を保ち、説明文を訳す。
2. **リンクは同じ対象・節を案内する。** 文書群の中では対応する日本語版へ、文書群の外では元と同じ参照先へ導く。訳文の置き場所や翻訳された見出しに合わせて相対リンクを調整する。AOD-VERSIONING技法を適用する場合は、`updated_at` にそのファイル自身の最終編集時刻を記す。AOD-VERSIONING技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-VERSIONING.md`）
3. **正本と突き合わせて更新する。** 追加・移動・改名・削除を訳文側の同じパスに反映する。各文、構造、リンクを順に照合し、同じ条件で同じ判断になることを確認する。

## 外部表記を含む文を訳す

通常の文章でも、実物との照合に使う文字列は、引用符やインラインコードでその範囲を示し、正本の表記をそのまま残す。周囲の説明は日本語に訳す。原表記を保つかどうかは、その文字列を実物と照合する用途で引いているかで判断する。AOD-NOTATION技法の外部表記の示し方（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md#外部表記の示し方`）

たとえば、正本の `The screen displays "Save failed".` は、`画面に "Save failed" と表示される。` と訳す。読み手は訳文から、実際の画面で探す文字列を正確に取り出せる。

## 手順書の記入例

正本 `operations/LOAD.md` の一節。

```markdown
## Load a v1 save

1. Migrate the save before loading.
2. If migration fails, stop loading.
```

対応する `ja/operations/LOAD.md` の同じ一節。

```markdown
## v1形式のセーブを読み込む

1. 読み込む前にセーブデータを移行する。
2. 移行に失敗した場合は、読み込みを中止する。
```
