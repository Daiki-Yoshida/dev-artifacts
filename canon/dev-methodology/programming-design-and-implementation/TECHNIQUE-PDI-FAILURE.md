# PDI-FAILURE技法

- updated_at: 2026-12-19-09-06-00

**PDI-FAILURE技法は、要求された操作を完了できないとき、何が起き、どこまで作用したかを利用側が判断し、次の行為を選べるようにする技法である。** EIC「安全性と構造による履行」（参照：`dev-philosophy/eic/PHILOSOPHY.md#safety-and-recovery`）

## 結果と残った作用を伝える

- **次の行為が異なる結果を区別する。** 利用側が入力を直す、別の候補を選ぶ、処理を中止するなどの対応を取れるように、結果の値、型、例外などを使い分ける。入口で示した失敗の意味と、利用側の分岐を対応させる。
- **失敗が判明した時点の作用を扱う。** 守るべき状態を保ち、必要な後始末を行う。途中まで反映された場合は完了した範囲を、反映の有無を確認できない場合はその不確かさを伝える。再実行で作用が重複し得るときは、既に起きた作用を確認できる手掛かりを引き継ぐ。
- **境界に応じて原因を伝える。** 依存先の失敗を利用側に分かる意味へ変換する際は、その意味を裏付ける失敗だけを捕捉する。原因の調査に必要な情報は、例外の連鎖などで調査を担う側に残す。

## セーブスロットを読み込む例

空きスロットなら新規作成を案内し、既存データを読めなければ上書きを保留する。保存先にはバイト列を格納し、指定キーが存在しないときだけ `KeyError` を送出する辞書を使う。

```python
class InvalidSave(Exception):
    pass


def load_title(slots: dict[int, bytes], slot_id: int) -> str | None:
    try:
        data = slots[slot_id]
    except KeyError:
        return None

    try:
        return data.decode("utf-8")
    except UnicodeDecodeError as cause:
        raise InvalidSave(slot_id) from cause
```

この例で `None` は空きスロットを意味する。空文字列のタイトルも既存データなので、利用側は `title is None` で空きを判定する。文字列に復号できない場合は `InvalidSave` が対象のスロットを伝え、元の例外を原因として保持する。読み込みはどの経路でも保存内容を維持する。
