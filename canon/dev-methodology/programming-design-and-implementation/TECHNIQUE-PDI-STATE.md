# PDI-STATE技法

- updated_at: 2026-12-19-09-04-36

**PDI-STATE技法は、プログラムが保持する状態について、何が正しい状態か、誰がどの条件で変更を引き受けるかを定め、状態を作る経路と更新する経路でその条件を保つ技法である。** EIC「管理責務と依存関係の契約」（参照：`dev-philosophy/eic/PHILOSOPHY.md#environment-independence`）

## 状態と遷移を実装する

- **状態の意味を定める。** どの時点の何を表すか、どの値の組み合わせが成立するかを明らかにする。ほかの値から算出できる場合は、どれを基準にするかを決める。算出結果を保持するなら、再計算や無効化を引き受ける箇所も定める。
- **変更を担う箇所を決める。** 初期化、復元、通常の更新など、同じ状態を作る経路で守る条件を揃える。複数の処理が同じ状態を更新するなら、それぞれが変更できる範囲と、変更を確定する順序を担う箇所を決める。
- **一緒に成立させる値をまとめて扱う。** 変更前の条件を調べ、次の状態を構成し、利用側に見せてよい時点で反映する。並行更新があり得る場合は、条件を確認してから反映するまでの間に別の更新が入っても保証を保てるよう、更新の直列化や版の照合などを用いる。

## 体力上限が変化する例

ゲームでは常に「体力は0以上、現在の上限以下」とする。上限が下がれば超過分を切り詰め、上限が上がったときは現在の体力を維持する。

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Health:
    current: int
    maximum: int

    def __post_init__(self):
        if not 0 <= self.current <= self.maximum:
            raise ValueError("invalid health")

    def with_maximum(self, maximum: int) -> "Health":
        return Health(min(self.current, maximum), maximum)
```

初期化と復元のどちらでも `Health` を構築して条件を確認する。上限変更時には次の値を構成し、呼び出し側が `health = health.with_maximum(80)` として反映する。新しい上限が不正なら、代入前に構築が失敗し、元の値が残る。
