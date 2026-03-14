「Tower2」 説明書<br>
(c)2025 itsuki nakagawa<br>

# 概要
ひたすら塔の上を目指す縦スクロールアクションです。<br>
頂上に到達するとクリアーとなります。<br>
トゲに触れるとミスとなり、直前に通過したチェックポイントからやり直しとなります。<br>
敵や敵の攻撃に触ると吹き飛ばされてしまいます。<br>

# 起動方法
「Tower.exe」を実行してください。

# 操作
キーボードのみ対応。<br>

A、D：左右移動。<br>
W：ジャンプ　ワープ時はその場からジャンプ。押す長さで飛距離が変化。<br>
S：ワープ後にその場から落下。
P：宝石を投げて命中したところにワープする。被ダメージ時にも使用可能。<br>
敵に命中するとしばらく行動不能にできる。<br>

# 制作
## 制作者
中川 樹
## 制作ツール
C++ DirectX12<br>
Visual Studio(プログラミングに使用) <br>
PIX on Windows(デバッグに使用)<br>
CLIP STUDIO PAINT(企画書の作成およびデザインに使用)<br>
Aseprite(ドット絵に使用)<br>
PowerPoint(企画書の作成に使用)<br>
## 制作期間
計5か月

# 更新履歴
2024/05/28 Ver1.00<br>
完成<br>

2025/02/12 Ver2.00<br>
描画部分の実装を変更<br>

2025/09/15 Ver3.00<br>
ゲームデザインを変更<br>

2025/12/07 Ver4.00<br>
背景に雲エフェクトを追加<br>

# アピールポイント
## ゲームエンジン不使用
ゲームエンジンを使用せずに、DirectX12を直接扱うことで開発しています。
## 定数バッファの管理法
描画中に定数バッファを変更して描画が崩れることを防ぐため、一つのスプライトに対して二つの定数バッファを用意し、毎フレーム切り替えています。
## 地形のランダム生成とデータ管理
このゲームのマップは一定の地形パターンの組み合わせでランダム生成されています。詳細な地形データを常に保持することによるメモリの圧迫を避けるため、画面に描画されている部分から上下の一定範囲に収まる領域のみ詳細な地形を読み込み、その範囲外については各地形パターンに割り当てた番号のみを記録しています。描画範囲が動いた時に、記録されている地形パターンの番号から詳細な地形を読み込み、表示しています。
## 雲エフェクト
背景の雲エフェクトは、プログラム上で生成したPerlin-WorleyNoiseに対し、レイマーチングを行うことでリアルタイムに生成しています。<br>
エフェクト生成のための一連のコードは6日間で作成しました。
## ドット絵
使用しているドット絵は全て自作の物です。

# ライセンス表記

    Copyright (c) Microsoft Corporation.

    Permission is hereby granted, free of charge, to any person obtaining a copy
    of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction, including without limitation the rights
    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    copies of the Software, and to permit persons to whom the Software is
    furnished to do so, subject to the following conditions:

    The above copyright notice and this permission notice shall be included in all
    copies or substantial portions of the Software.

    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
    SOFTWARE



    Copyright (c) 2021 Pocol

    Permission is hereby granted, free of charge, to any person obtaining a copy
    of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction, including without limitation the rights
    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    copies of the Software, and to permit persons to whom the Software is
    furnished to do so, subject to the following conditions:

    The above copyright notice and this permission notice shall be included in all
    copies or substantial portions of the Software.

    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
    SOFTWARE.


    Copyright (c) 2022 Suboptimal Engineer

    Permission is hereby granted, free of charge, to any person obtaining a copy
    of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction, including without limitation the rights
    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    copies of the Software, and to permit persons to whom the Software is
    furnished to do so, subject to the following conditions:

    The above copyright notice and this permission notice shall be included in all
    copies or substantial portions of the Software.

    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
    SOFTWARE.


    Created by modifying "Understanding Perlin Noise"(© Adrian Biagioli (Flafla2) (Licensed under CC BY 4.0))
   https://creativecommons.org/licenses/by/4.0/
