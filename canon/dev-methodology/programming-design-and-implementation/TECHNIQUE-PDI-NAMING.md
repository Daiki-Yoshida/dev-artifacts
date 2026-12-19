# PDI-NAMING技法

- updated_at: 2026-12-19-09-06-47

**PDI-NAMING技法は、プログラムの各存在が何を引き受け、利用側が何として扱えるかを、その名前で示す技法である。** 名前を決めるとき、その名前が表す責務の境界も定める。SCB「定義の一体性」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d1-2`）

## 利用する位置で名前を決める

- **モジュール・クラス・型**には、利用側が一つのまとまりとして扱う機能や概念の名前を付ける。たとえば、地図上のマスを指す `TilePosition` と画面上の点を指す `ScreenPosition` は、同じ二つの整数で表現できても、座標を解釈する基準が異なる。
- **関数・メソッド**には、呼び出すと何が得られ、何が起きるかを表す名前を付ける。たとえば装備後の能力を試算する `preview_equipped_stats` と、実際に装備を変更する `equip` を呼び分けられるようにする。
- **引数・変数・定数**には、その値が式や処理の中で果たす役割を示す。単位、時点、基準、補正の有無など、取り違えると意味が変わる違いを、型や所属先から分かる範囲も含めて表す。

名前を決めたら、呼び出しや式の中で、所属先・型・引数と合わせて読む。同じ意味を指す箇所では語を揃え、異なる意味が同じ名前に重なるときは、どこで意味が分かれるかを特定して名付け直す。

## 同じ数値が別の役割を持つ例

ゲームで、装備補正を含む体力上限まで回復できるとする。次の関数は、体力と回復量が非負で、現在の体力が上限内にある場合に、実際に回復する量を返す。

```python
def healing_amount(current_health, max_health, requested_healing):
    missing_health = max_health - current_health
    return min(missing_health, requested_healing)


base_max_health = 100
equipment_bonus = 20
max_health = base_max_health + equipment_bonus
recovered = healing_amount(95, max_health, 30)
```

呼び出し側では基礎値と補正後の上限を区別する。関数側は渡された上限を使い、補正の内訳は呼び出し側に委ねる。装備補正がゼロのときも、二つの名前の違いは残る。
