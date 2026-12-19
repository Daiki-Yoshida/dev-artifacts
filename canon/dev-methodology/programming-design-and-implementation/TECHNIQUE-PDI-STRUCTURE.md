# PDI-STRUCTURE技法

- updated_at: 2026-12-19-22-34-53

**PDI-STRUCTURE技法は、求める全体の意味に照らして、どの責務を独立させ、どの責務を一体で担い、それぞれをどう組み合わせるかをコードの構造に反映する技法である。** SCB「各階層自身の責務に立つ分割判断」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d5-4`）

## 責務の分割と統合

1. **扱う全体を定める。** 今回の利用側に何を提供するかを起点に、必要な処理と状態、その関係を辿る。既存のコードを扱うときは、入口から実際の呼び出し先とデータの流れを確かめる。
2. **独立した契約で担える責務を分ける。** それぞれが必要とする入力、引き受ける処理と状態、外へ渡す結果を定める。その関係を関数の呼び出し、型、モジュールの公開範囲などで表す。ファイルやフォルダを分ける場合も、どの入口を通じて協働するかをコードに反映する。
3. **一体で担う部分を定める。** 分けた双方が互いの処理途中の状態や内部手順まで指定し合うときは、それぞれが独立して引き受けられる意味を見直す。一つの計算を成立させるために途中の値を共有するなら、その計算の内側にまとめられる。
4. **内側でも同じ判断を行う。** その階層で一体として実現する部分と、既存の機能へ委ねる部分を選ぶ。どの深さまで自ら実装するかは、責務ごとに異なってよい。SCB「分割停止・委譲・外から見る範囲」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d5-5`）

### マップ上で移動先を選ぶ例

障害物のない平面で、移動可能なマスの候補列から目的地に最も近いマスを選ぶ。距離はほかの行為の射程判定でも同じ意味で使う。候補は一つ以上あり、同距離なら候補の順を優先する。

```python
from collections.abc import Callable

Tile = tuple[int, int]
# 障害物のない平面で、上下左右の移動に必要な最小歩数を返す。
WalkingDistance = Callable[[Tile, Tile], int]


def walking_distance(start: Tile, goal: Tile) -> int:
    dx = abs(goal[0] - start[0])
    dy = abs(goal[1] - start[1])
    return dx + dy


def closest_tile(candidates: list[Tile], goal: Tile, distance: WalkingDistance) -> Tile:
    return min(candidates, key=lambda tile: distance(tile, goal))


destination = closest_tile([(1, 0), (0, 1)], (0, 0), walking_distance)
```

上下左右の移動に必要な歩数を求める責務と、候補から一つ選ぶ責務を関数で分けた。選択処理は距離の契約を表す関数型 `WalkingDistance` を通じて計算を委ねる。各軸の差は一つの距離を構成する途中の値として関数内に置く。候補を比較して最小の要素を選ぶ処理は、同値なら先頭を返す言語の機能に委ねている。

## 委譲

**委譲では、自身が引き受けた責務のうち独立して担える部分を、別のまとまりの契約を通じて委ねる。** 委譲先は委ねられた責務を、委譲元は外部に約束した全体の責務を引き受ける。SCB「責務の内包・分割・委譲」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d2-3`）

### 委ねる処理と手元に残る処理を組み立てる

1. **委ねる範囲を定める。** 委譲元が外部に保証する結果から、委譲先に渡す入力が満たす条件と、相手に求める結果、作用、失敗時の振る舞いを特定する。既存の機能に委ねるときは、その機能が保証する範囲と照合する。
2. **委譲先の入口を使う。** 委譲元は必要な条件を整えて操作を求める。委譲先が引き受けた判断や内部手順は、その入口の内側で完結させる。委譲元が指定する必要のある条件は、両者の契約に含める。
3. **全体の約束を履行する。** 委譲元は受け取った結果を使って残る処理を行う。複数の相手に委ねる場合は、結果を組み合わせる責務と実行順序を担う箇所を定める。途中で失敗した場合も、外部に約束した状態を保ち、実際に生じた作用を伝える。

### タイトルの変換を委ねる例

セーブ管理は、指定スロットのタイトルを更新し、保存形式への変換に失敗したら元の内容を保つ。この例では、長さを1バイトで表す保存形式を使う。変換処理は文字列の符号化と、保存形式が許す長さの判定を引き受ける。

```python
from collections.abc import Callable

# UTF-8で255バイト以内なら長さ1バイトと本文を返す。変換できなければValueError。
TitleEncoder = Callable[[str], bytes]


def encode_title(title: str) -> bytes:
    body = title.encode("utf-8")
    if len(body) > 255:
        raise ValueError("title too long")
    return bytes([len(body)]) + body


class SaveSystem:
    def __init__(self):
        self._encode: TitleEncoder = encode_title
        self._slots: dict[int, bytes] = {}

    def save(self, slot: int, title: str) -> None:
        data = self._encode(title)
        self._slots[slot] = data
```

`SaveSystem` は変換に成功してからスロットを更新する。長さを文字数とバイト数のどちらで数えるかは変換側が扱い、保存側は失敗時に更新前の内容を維持する。ここでは保存形式の選択もセーブ管理が担うため、委譲先を内部で選んでいる。

委譲先を誰が選び、どこから提供するかは、変換を誰が担うかと区別して定める。外部が提供する相手への接続はPDI-DEPENDENCY技法「依存性注入」（参照：`dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-DEPENDENCY.md#依存性注入`）で扱う。

## 継承

**実装を伴う継承では、継承先が共通して引き受ける契約について、どの履行方法を継承元の構造で固定し、どこを継承先に委ねるかを定める。**

### 実装を伴う継承を選ぶ条件

**継承先を継承元として扱えることに加え、継承先すべてに共通の履行方法を課す意味上・構造上の理由がある場合に、実装を伴う継承を選ぶ。** 継承先は継承元の処理や状態の扱いに強く依存し、継承元も継承先に約束した拡張の条件に拘束される。双方の内部自由をどこまで制限する必要があるかを確かめる。SCB「内部自由の契約相対性」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d3-4`）

- **共通の契約を提示する場合**は、PDI-CONTRACT技法「インターフェイス」（参照：`dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-CONTRACT.md#インターフェイス`）に従い、利用側が依存する保証を実装から独立して表す。各実装がそれぞれの方法で履行してよいなら、その選択を各実装に委ねる。
- **共通の処理を利用したい場合**は、関数の共有や別のまとまりへの委譲で目的を満たせるかを確かめる。コードを再利用できることだけでは、継承関係を設ける根拠にならない。
- **どの継承先でも特定の手順を必ず通す場合**は、その手順を継承元が引き受けることで何を保証できるかを特定する。継承先ごとの判断を残しながら、その手順を共通の入口で強制する必要があれば、継承の強制力を利用する。

### 固定する履行方法と内部自由を実装する

1. **継承元として利用する場面を確かめる。** 継承元の利用者が満たす条件で継承先も操作でき、結果・作用・失敗時の保証を維持できるかを確かめる。継承先だけに例外が必要なら、どの契約まで共有できるかを捉え直す。
2. **固定する処理を継承元に置く。** 利用側が呼ぶ入口で、必ず通す処理と順序を組み立てる。言語の上書き制限やアクセス制御を使い、継承先が自分の担当部分だけを実装すれば、共通の入口を通るたびに継承元の手順が実行されるようにする。
3. **継承先が決める部分を切り出す。** 継承先に実装を求める操作について、いつ呼ばれ、何を受け取り、どの結果や作用を引き受けるかを示す。必要な情報と操作をこの範囲に合わせて公開する。
4. **構造による保証の限界を確かめる。** 上書きできる箇所、別の入口、共有状態への書き込みなどから、固定したはずの処理を迂回できないかを調べる。継承先の振る舞いに委ねた保証は、継承元を通じて利用したときの実際の結果と照合する。SCB「契約の履行」（参照：`dev-philosophy/scb/PHILOSOPHY.md#d3-3`）

### 被ダメージ後の体力を求める例

ゲームで、被ダメージ後の体力は0以上、被弾前の体力以下とする。このゲームでは、個別のダメージ計算を追加するときにも、最終的な減少量を必ず共通の処理で範囲内に収めると決めた。次の例はC++17でこの処理を固定する。

```cpp
#include <algorithm>

struct IDamageRule {
    virtual ~IDamageRule() = default;
    // 体力と威力は非負。被弾後の体力を 0 以上、被弾前の体力以下で返す。
    virtual int health_after_hit(int health, int power) const = 0;
};

class BoundedDamageRule : public IDamageRule {
public:
    int health_after_hit(int health, int power) const override final {
        const int damage = calculate_damage(power);
        return health - std::clamp(damage, 0, health);
    }

private:
    // 被弾ごとに威力から減少量の候補を求める。範囲の補正は継承元が担う。
    virtual int calculate_damage(int power) const = 0;
};

class HalfDamageRule : public BoundedDamageRule {
    int calculate_damage(int power) const override {
        return power / 2;
    }
};
```

`IDamageRule` が利用側に示すのは被弾後の体力の保証である。`BoundedDamageRule` は自身の継承先に対して、候補を求めてから減少量を補正する順序まで固定する。`HalfDamageRule` は威力の半分を端数切り捨てで返す。体力10、威力25なら、候補は12、実際の減少量は10、残る体力は0になる。

`final` が防ぐのは、この入口の上書きである。継承先が威力の半分を正しく計算しているかは、たとえば体力10、威力5で残り体力が8になるかを確かめる。上限で補正される例だけでは、候補の計算が誤っていても同じ結果になり得る。
