//
//  PresetPolicies.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import Foundation

struct PolicyData {
    let title: String
    let description: String
    let category: String
}

class PresetPolicies {
    static let policies: [PolicyData] = [
        // テクニカル分析系（買いシグナル）
        PolicyData(title: "ゴールデンクロス", description: "短期移動平均線が長期移動平均線を下から上に突き抜けた時に買う", category: "テクニカル分析"),
        PolicyData(title: "RSI30以下で買い", description: "RSIが30以下の売られすぎ水準に達したら買いを検討", category: "テクニカル分析"),
        PolicyData(title: "MACDシグナル買い", description: "MACDラインがシグナルラインを下から上に抜けたら買い", category: "テクニカル分析"),
        PolicyData(title: "ボリンジャーバンド下限タッチ", description: "価格がボリンジャーバンドの-2σに達したら買い検討", category: "テクニカル分析"),
        PolicyData(title: "出来高急増での押し目買い", description: "出来高が平均の2倍以上で押し目が来たら買い", category: "テクニカル分析"),
        PolicyData(title: "一目均衡表・雲抜け", description: "価格が雲を上抜けたら買いシグナル", category: "テクニカル分析"),
        PolicyData(title: "ストキャスティクス20以下", description: "ストキャスティクスが20以下で反転したら買い", category: "テクニカル分析"),
        PolicyData(title: "パラボリックSAR反転", description: "パラボリックSARが下から上に転換したら買い", category: "テクニカル分析"),
        PolicyData(title: "200日移動平均線サポート", description: "200日移動平均線でサポートされたら買い", category: "テクニカル分析"),
        PolicyData(title: "三角持ち合い上放れ", description: "三角持ち合いを上に抜けたら買い", category: "テクニカル分析"),

        // テクニカル分析系（売りシグナル）
        PolicyData(title: "デッドクロス", description: "短期移動平均線が長期移動平均線を上から下に突き抜けたら売る", category: "テクニカル分析"),
        PolicyData(title: "RSI70以上で売り", description: "RSIが70以上の買われすぎ水準に達したら利確を検討", category: "テクニカル分析"),
        PolicyData(title: "MACDシグナル売り", description: "MACDラインがシグナルラインを上から下に抜けたら売り", category: "テクニカル分析"),
        PolicyData(title: "ボリンジャーバンド上限タッチ", description: "価格がボリンジャーバンドの+2σに達したら利確検討", category: "テクニカル分析"),
        PolicyData(title: "ダブルトップ形成", description: "ダブルトップのパターンが完成したら売り", category: "テクニカル分析"),
        PolicyData(title: "ヘッドアンドショルダーズ", description: "三尊天井が形成されたら売り", category: "テクニカル分析"),
        PolicyData(title: "上昇ウェッジ下抜け", description: "上昇ウェッジを下に抜けたら売り", category: "テクニカル分析"),
        PolicyData(title: "窓埋め完了で売り", description: "上窓が埋まったら利確を検討", category: "テクニカル分析"),
        PolicyData(title: "ストキャスティクス80以上", description: "ストキャスティクスが80以上で反転したら売り", category: "テクニカル分析"),
        PolicyData(title: "50日移動平均線割れ", description: "50日移動平均線を明確に下抜けたら売り", category: "テクニカル分析"),

        // ファンダメンタルズ分析
        PolicyData(title: "PER15倍以下", description: "PERが15倍以下の割安株を探して買う", category: "ファンダメンタルズ"),
        PolicyData(title: "PBR1倍割れ", description: "PBRが1倍を下回る資産割安株を買う", category: "ファンダメンタルズ"),
        PolicyData(title: "配当利回り4%以上", description: "配当利回りが4%以上の高配当株に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "ROE15%以上", description: "ROEが15%以上の効率的な企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "自己資本比率50%以上", description: "財務の安定した自己資本比率50%以上の企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "営業利益率10%以上", description: "営業利益率が10%以上の収益性の高い企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "増収増益銘柄", description: "3期連続で増収増益の成長企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "フリーキャッシュフロープラス", description: "フリーキャッシュフローが継続的にプラスの企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "時価総額300億円以上", description: "ある程度の規模がある時価総額300億円以上の企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "配当性向30-50%", description: "適正な配当性向30-50%の企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "有利子負債少ない", description: "有利子負債が自己資本の50%以下の企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "EPSが前年比20%以上増加", description: "1株あたり利益が大きく増加している企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "業界シェアトップ3", description: "業界でトップ3に入るシェアを持つ企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "新規事業の成長期待", description: "新規事業が軌道に乗り始めた企業に投資", category: "ファンダメンタルズ"),
        PolicyData(title: "海外売上比率50%以上", description: "グローバル展開している企業に投資", category: "ファンダメンタルズ"),

        // アノマリー・季節性
        PolicyData(title: "1月効果", description: "1月は株価が上昇しやすい傾向を利用", category: "アノマリー"),
        PolicyData(title: "セルインメイ", description: "5月に株を売って、秋まで離れる戦略", category: "アノマリー"),
        PolicyData(title: "干支アノマリー", description: "申酉騒ぐ、戌笑う、亥固まる、子繁栄、丑躓く", category: "アノマリー"),
        PolicyData(title: "クリスマスラリー", description: "12月後半の上昇傾向に乗る", category: "アノマリー"),
        PolicyData(title: "配当権利落ち日の買い", description: "配当権利落ち後の下落を狙って買い", category: "アノマリー"),
        PolicyData(title: "3月決算企業の4月買い", description: "決算通過後の4月に買いを入れる", category: "アノマリー"),
        PolicyData(title: "夏枯れ相場回避", description: "8月の夏枯れ相場では様子見", category: "アノマリー"),
        PolicyData(title: "月末買い月初売り", description: "月末に買って月初に売る短期戦略", category: "アノマリー"),
        PolicyData(title: "年末年始の優待株買い", description: "12月優待株を11月に仕込む", category: "アノマリー"),
        PolicyData(title: "GW前の利確", description: "ゴールデンウィーク前に一旦利確", category: "アノマリー"),
        PolicyData(title: "オリンピックイヤー", description: "五輪開催年は株価が上昇傾向", category: "アノマリー"),
        PolicyData(title: "米国大統領選挙の年", description: "米大統領選の年は後半に株価上昇傾向", category: "アノマリー"),
        PolicyData(title: "週初め月曜日の買い", description: "月曜日は株価が下がりやすいので買い場", category: "アノマリー"),
        PolicyData(title: "決算発表前の売り", description: "決算発表の不確実性を避けて売り", category: "アノマリー"),
        PolicyData(title: "SQ前後の変動利用", description: "SQ(特別清算指数)前後の値動きを利用", category: "アノマリー"),

        // リスク管理・損切り
        PolicyData(title: "損切りライン-5%", description: "購入価格から5%下落したら損切り", category: "リスク管理"),
        PolicyData(title: "損切りライン-10%", description: "購入価格から10%下落したら損切り", category: "リスク管理"),
        PolicyData(title: "トレーリングストップ", description: "最高値から5%下落したら利確", category: "リスク管理"),
        PolicyData(title: "ポートフォリオ1銘柄10%以内", description: "1銘柄への投資は全体の10%以内に抑える", category: "リスク管理"),
        PolicyData(title: "セクター分散", description: "複数セクターに分散投資してリスク低減", category: "リスク管理"),
        PolicyData(title: "時間分散投資", description: "一度に買わず、時間を分けて分割購入", category: "リスク管理"),
        PolicyData(title: "ナンピン禁止", description: "下がっても追加購入せず、損切りを徹底", category: "リスク管理"),
        PolicyData(title: "利確目標+20%", description: "20%利益が出たら利確を検討", category: "リスク管理"),
        PolicyData(title: "半分利確戦略", description: "目標達成時に半分だけ利確し、残り半分はホールド", category: "リスク管理"),
        PolicyData(title: "現金比率30%維持", description: "常にポートフォリオの30%は現金で保持", category: "リスク管理"),
        PolicyData(title: "信用取引は資産の30%まで", description: "信用取引は総資産の30%を上限とする", category: "リスク管理"),
        PolicyData(title: "連敗3回で休む", description: "3回連続で損失が出たら一旦取引を休む", category: "リスク管理"),
        PolicyData(title: "月間損失上限5%", description: "月間で資産の5%以上の損失が出たら取引停止", category: "リスク管理"),
        PolicyData(title: "1日の取引回数上限3回", description: "過度な取引を避けるため1日3回まで", category: "リスク管理"),
        PolicyData(title: "ボラティリティの高い銘柄は避ける", description: "値動きが激しすぎる銘柄は投資対象外", category: "リスク管理"),

        // 成長株投資
        PolicyData(title: "売上成長率30%以上", description: "年間売上成長率が30%以上の急成長企業に投資", category: "成長株"),
        PolicyData(title: "新興市場の小型株", description: "マザーズやグロース市場の小型成長株に投資", category: "成長株"),
        PolicyData(title: "技術革新企業", description: "AI、IoT、DXなど最新技術を持つ企業に投資", category: "成長株"),
        PolicyData(title: "IPO直後の急成長株", description: "上場後1年以内の成長期待銘柄に投資", category: "成長株"),
        PolicyData(title: "バイオベンチャー", description: "新薬開発中のバイオベンチャーに投資", category: "成長株"),
        PolicyData(title: "SaaS企業", description: "サブスクリプションモデルのSaaS企業に投資", category: "成長株"),
        PolicyData(title: "ユニコーン企業候補", description: "将来的にユニコーン企業になりそうな企業に投資", category: "成長株"),
        PolicyData(title: "市場シェア拡大中", description: "急速にシェアを伸ばしている企業に投資", category: "成長株"),
        PolicyData(title: "プラットフォームビジネス", description: "プラットフォーム型ビジネスモデルの企業に投資", category: "成長株"),
        PolicyData(title: "海外展開加速", description: "海外進出を本格化させている企業に投資", category: "成長株"),

        // バリュー株投資
        PolicyData(title: "ネットネット株", description: "時価総額が純流動資産を下回る超割安株に投資", category: "バリュー株"),
        PolicyData(title: "倒産懸念のない割安株", description: "財務健全だが株価が割安な企業に投資", category: "バリュー株"),
        PolicyData(title: "不人気セクターの優良株", description: "市場で不人気だが業績良好な企業に投資", category: "バリュー株"),
        PolicyData(title: "リストラ進行中企業", description: "構造改革で業績回復が期待できる企業に投資", category: "バリュー株"),
        PolicyData(title: "配当+自社株買い", description: "配当と自社株買いで株主還元が手厚い企業に投資", category: "バリュー株"),
        PolicyData(title: "業績底打ち確認後", description: "業績が底を打ったことを確認してから投資", category: "バリュー株"),
        PolicyData(title: "資産株", description: "含み資産が豊富な企業に投資", category: "バリュー株"),
        PolicyData(title: "事業再編期待", description: "事業の選択と集中で価値向上が期待できる企業に投資", category: "バリュー株"),
        PolicyData(title: "株価純資産倍率0.5倍以下", description: "PBRが0.5倍以下の超割安株に投資", category: "バリュー株"),
        PolicyData(title: "TOB期待銘柄", description: "TOB(株式公開買付)の可能性がある企業に投資", category: "バリュー株"),

        // 株主優待・配当
        PolicyData(title: "優待利回り3%以上", description: "株主優待の価値が3%以上の銘柄に投資", category: "株主優待・配当"),
        PolicyData(title: "優待+配当利回り5%以上", description: "優待と配当の合計利回りが5%以上の銘柄に投資", category: "株主優待・配当"),
        PolicyData(title: "連続増配株", description: "10年以上連続で増配している企業に投資", category: "株主優待・配当"),
        PolicyData(title: "配当貴族銘柄", description: "25年以上連続増配している配当貴族に投資", category: "株主優待・配当"),
        PolicyData(title: "月ごと優待分散", description: "毎月優待が受けられるよう分散投資", category: "株主優待・配当"),
        PolicyData(title: "優待新設・拡充銘柄", description: "優待を新設または拡充した企業に投資", category: "株主優待・配当"),
        PolicyData(title: "クオカード優待", description: "使い勝手の良いクオカード優待銘柄に投資", category: "株主優待・配当"),
        PolicyData(title: "食品・外食優待", description: "食品や外食の優待がある銘柄に投資", category: "株主優待・配当"),
        PolicyData(title: "中間配当あり", description: "年2回配当を実施している企業に投資", category: "株主優待・配当"),
        PolicyData(title: "配当性向上昇トレンド", description: "配当性向を継続的に引き上げている企業に投資", category: "株主優待・配当"),

        // イベントドリブン
        PolicyData(title: "株式分割発表", description: "株式分割を発表した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "自社株買い発表", description: "自社株買いを発表した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "M&A発表", description: "有望なM&Aを発表した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "好決算サプライズ", description: "市場予想を上回る決算を発表した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "新製品発表", description: "画期的な新製品を発表した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "大型受注発表", description: "大型受注を発表した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "業務提携発表", description: "有力企業との業務提携を発表した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "特許取得", description: "重要な特許を取得した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "新規事業参入", description: "成長分野への新規参入を発表した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "経営者交代", description: "有能な経営者への交代が発表された企業に投資", category: "イベントドリブン"),
        PolicyData(title: "東証プライム昇格", description: "東証プライム市場への昇格が決まった企業に投資", category: "イベントドリブン"),
        PolicyData(title: "指数組み入れ", description: "主要指数への組み入れが決まった企業に投資", category: "イベントドリブン"),
        PolicyData(title: "MBO発表", description: "マネジメント・バイアウトが発表された企業に投資", category: "イベントドリブン"),
        PolicyData(title: "上方修正", description: "業績予想の上方修正を発表した企業に投資", category: "イベントドリブン"),
        PolicyData(title: "子会社上場", description: "子会社のIPOを発表した親会社に投資", category: "イベントドリブン"),

        // セクター別戦略
        PolicyData(title: "金融相場で景気敏感株", description: "金利低下局面で景気敏感株に投資", category: "セクター戦略"),
        PolicyData(title: "業績相場で内需株", description: "景気回復局面で内需関連株に投資", category: "セクター戦略"),
        PolicyData(title: "逆金融相場でディフェンシブ", description: "金利上昇局面でディフェンシブ株に投資", category: "セクター戦略"),
        PolicyData(title: "逆業績相場で現金確保", description: "景気後退局面で現金比率を高める", category: "セクター戦略"),
        PolicyData(title: "円安で輸出株", description: "円安局面で輸出関連株に投資", category: "セクター戦略"),
        PolicyData(title: "円高でインバウンド", description: "円高局面で内需・インバウンド関連株に投資", category: "セクター戦略"),
        PolicyData(title: "原油高で商社株", description: "原油価格上昇時に総合商社株に投資", category: "セクター戦略"),
        PolicyData(title: "インフレ時に素材株", description: "インフレ局面で素材・資源株に投資", category: "セクター戦略"),
        PolicyData(title: "デフレ時に小売株", description: "デフレ局面で小売・サービス株に投資", category: "セクター戦略"),
        PolicyData(title: "半導体サイクル", description: "半導体サイクルの上昇局面で関連株に投資", category: "セクター戦略"),
        PolicyData(title: "建設・不動産サイクル", description: "建設サイクルの上昇局面で関連株に投資", category: "セクター戦略"),
        PolicyData(title: "医薬品のディフェンシブ性", description: "不況時でも安定している医薬品株に投資", category: "セクター戦略"),
        PolicyData(title: "通信株の安定配当", description: "安定配当が期待できる通信株に投資", category: "セクター戦略"),
        PolicyData(title: "食品株の安定性", description: "景気に左右されにくい食品株に投資", category: "セクター戦略"),
        PolicyData(title: "電力・ガスの公共株", description: "安定した公共株に投資", category: "セクター戦略"),

        // モメンタム投資
        PolicyData(title: "52週高値更新", description: "52週高値を更新した銘柄に投資", category: "モメンタム"),
        PolicyData(title: "3日連続陽線", description: "3日連続で陽線をつけた銘柄に投資", category: "モメンタム"),
        PolicyData(title: "出来高急増銘柄", description: "平均出来高の3倍以上になった銘柄に投資", category: "モメンタム"),
        PolicyData(title: "ストップ高銘柄の翌日買い", description: "ストップ高をつけた銘柄の翌日に買い", category: "モメンタム"),
        PolicyData(title: "相対力指数上位", description: "市場平均に対する相対力指数が高い銘柄に投資", category: "モメンタム"),
        PolicyData(title: "騰落率ランキング上位", description: "騰落率ランキングの上位銘柄に投資", category: "モメンタム"),
        PolicyData(title: "値上がり率上位常連", description: "頻繁に値上がり率上位に入る銘柄に投資", category: "モメンタム"),
        PolicyData(title: "材料株の順張り", description: "材料が出て上昇している銘柄に順張り", category: "モメンタム"),
        PolicyData(title: "ブレイクアウト", description: "レンジブレイクした銘柄に投資", category: "モメンタム"),
        PolicyData(title: "トレンドフォロー", description: "明確な上昇トレンドに乗る", category: "モメンタム"),

        // 逆張り投資
        PolicyData(title: "急落後のリバウンド", description: "急落後のリバウンドを狙って投資", category: "逆張り"),
        PolicyData(title: "暴落時の買い", description: "市場全体の暴落時に優良株を買い", category: "逆張り"),
        PolicyData(title: "悪材料出尽くし", description: "悪材料が出尽くしたと判断したら買い", category: "逆張り"),
        PolicyData(title: "下方修正後の反発", description: "下方修正後の売られすぎからの反発を狙う", category: "逆張り"),
        PolicyData(title: "セクターローテーション逆張り", description: "不人気セクターが人気化するタイミングで買い", category: "逆張り"),
        PolicyData(title: "信用倍率10倍以上", description: "高い信用倍率からの踏み上げを狙う", category: "逆張り"),
        PolicyData(title: "オーバーシュート", description: "行き過ぎた下落からの反発を狙う", category: "逆張り"),
        PolicyData(title: "ダブルボトム", description: "二番底形成後の反発を狙う", category: "逆張り"),
        PolicyData(title: "VIX高騰時の買い", description: "恐怖指数が高い時に優良株を買い", category: "逆張り"),
        PolicyData(title: "信用残高の整理完了", description: "売り残や買い残が整理された後に投資", category: "逆張り"),

        // スイングトレード
        PolicyData(title: "週足ゴールデンクロス", description: "週足でゴールデンクロスした銘柄に投資", category: "スイングトレード"),
        PolicyData(title: "3-5日保有", description: "3-5日の短期保有で利益を狙う", category: "スイングトレード"),
        PolicyData(title: "窓開け順張り", description: "上窓を開けた銘柄に順張りで投資", category: "スイングトレード"),
        PolicyData(title: "金曜日買い月曜日売り", description: "週末買って週明けに売る短期戦略", category: "スイングトレード"),
        PolicyData(title: "決算前売り決算後買い", description: "決算リスクを避けて決算後に買い戻し", category: "スイングトレード"),
        PolicyData(title: "朝高後押し目買い", description: "寄り付きで高く始まり押し目をつけたら買い", category: "スイングトレード"),
        PolicyData(title: "引け成行買い", description: "引けで成行買いし翌日以降の上昇を狙う", category: "スイングトレード"),
        PolicyData(title: "ギャップアップ", description: "ギャップアップで始まった銘柄の継続上昇を狙う", category: "スイングトレード"),
        PolicyData(title: "5%利確ルール", description: "5%の利益で確実に利確する短期戦略", category: "スイングトレード"),
        PolicyData(title: "板読み順張り", description: "板情報から強い需要を確認して順張り", category: "スイングトレード"),

        // 長期投資
        PolicyData(title: "10年保有前提", description: "10年以上保有する前提で優良株に投資", category: "長期投資"),
        PolicyData(title: "複利効果狙い", description: "配当再投資で複利効果を最大化", category: "長期投資"),
        PolicyData(title: "ブランド力企業", description: "強いブランド力を持つ企業に長期投資", category: "長期投資"),
        PolicyData(title: "参入障壁の高い企業", description: "競合が参入しにくいビジネスモデルの企業に投資", category: "長期投資"),
        PolicyData(title: "人口動態に沿った投資", description: "人口動態の変化を先読みした投資", category: "長期投資"),
        PolicyData(title: "社会インフラ企業", description: "社会に不可欠なインフラを提供する企業に投資", category: "長期投資"),
        PolicyData(title: "グローバルニッチ企業", description: "ニッチ分野で世界シェアトップの企業に投資", category: "長期投資"),
        PolicyData(title: "経営理念共感投資", description: "経営理念に共感できる企業に長期投資", category: "長期投資"),
        PolicyData(title: "ESG優良企業", description: "ESG評価の高い企業に長期投資", category: "長期投資"),
        PolicyData(title: "配当再投資プラン", description: "配当を自動的に再投資するプランを活用", category: "長期投資"),

        // 小型株戦略
        PolicyData(title: "時価総額100億円以下", description: "時価総額100億円以下の小型株に投資", category: "小型株"),
        PolicyData(title: "地方優良企業", description: "地方に本社がある優良中小企業に投資", category: "小型株"),
        PolicyData(title: "オーナー企業", description: "創業者やオーナーが経営する企業に投資", category: "小型株"),
        PolicyData(title: "ニッチトップ企業", description: "特定分野でトップシェアを持つ小型企業に投資", category: "小型株"),
        PolicyData(title: "BtoB優良企業", description: "知名度は低いが技術力の高いBtoB企業に投資", category: "小型株"),
        PolicyData(title: "小型成長株", description: "成長率の高い小型株に投資", category: "小型株"),
        PolicyData(title: "マザーズ優良株", description: "マザーズ市場の優良企業に投資", category: "小型株"),
        PolicyData(title: "上場3年以内", description: "上場して3年以内の成長期待銘柄に投資", category: "小型株"),
        PolicyData(title: "流動性リスク許容", description: "流動性は低いが成長性の高い銘柄に投資", category: "小型株"),
        PolicyData(title: "アナリストカバー少", description: "アナリストのカバーが少ない隠れた優良株に投資", category: "小型株"),

        // 大型株戦略
        PolicyData(title: "日経平均採用銘柄", description: "日経平均225採用銘柄に投資", category: "大型株"),
        PolicyData(title: "TOPIX100", description: "TOPIX100構成銘柄に投資", category: "大型株"),
        PolicyData(title: "時価総額1兆円以上", description: "時価総額1兆円以上の大型安定株に投資", category: "大型株"),
        PolicyData(title: "グローバル企業", description: "世界展開している大型グローバル企業に投資", category: "大型株"),
        PolicyData(title: "インデックス組入れ比率高", description: "主要インデックスでの組入れ比率が高い銘柄に投資", category: "大型株"),
        PolicyData(title: "流動性重視", description: "流動性が非常に高い大型株に投資", category: "大型株"),
        PolicyData(title: "機関投資家保有率高", description: "機関投資家の保有比率が高い安定株に投資", category: "大型株"),
        PolicyData(title: "配当貴族大型株", description: "連続増配している大型株に投資", category: "大型株"),
        PolicyData(title: "業界代表銘柄", description: "各業界を代表する大型株に投資", category: "大型株"),
        PolicyData(title: "ボラティリティ低", description: "値動きが安定している大型株に投資", category: "大型株"),

        // テーマ株投資
        PolicyData(title: "AI関連株", description: "人工知能関連の企業に投資", category: "テーマ株"),
        PolicyData(title: "DX関連株", description: "デジタルトランスフォーメーション関連企業に投資", category: "テーマ株"),
        PolicyData(title: "半導体関連株", description: "半導体製造・設計関連企業に投資", category: "テーマ株"),
        PolicyData(title: "EV関連株", description: "電気自動車関連企業に投資", category: "テーマ株"),
        PolicyData(title: "再生可能エネルギー", description: "太陽光、風力など再生可能エネルギー関連に投資", category: "テーマ株"),
        PolicyData(title: "5G関連株", description: "5G通信インフラ関連企業に投資", category: "テーマ株"),
        PolicyData(title: "メタバース関連株", description: "メタバース関連企業に投資", category: "テーマ株"),
        PolicyData(title: "サイバーセキュリティ", description: "サイバーセキュリティ関連企業に投資", category: "テーマ株"),
        PolicyData(title: "宇宙開発関連株", description: "宇宙ビジネス関連企業に投資", category: "テーマ株"),
        PolicyData(title: "フィンテック株", description: "金融テクノロジー関連企業に投資", category: "テーマ株"),
        PolicyData(title: "ヘルスケアテック", description: "医療技術関連企業に投資", category: "テーマ株"),
        PolicyData(title: "eスポーツ関連", description: "eスポーツ・ゲーミング関連企業に投資", category: "テーマ株"),
        PolicyData(title: "カーボンニュートラル", description: "脱炭素関連企業に投資", category: "テーマ株"),
        PolicyData(title: "ロボティクス", description: "ロボット・自動化関連企業に投資", category: "テーマ株"),
        PolicyData(title: "量子コンピューター", description: "量子コンピューター関連企業に投資", category: "テーマ株"),

        // その他の戦略
        PolicyData(title: "ドルコスト平均法", description: "定期的に一定額を投資し続ける", category: "投資手法"),
        PolicyData(title: "リバランス年1回", description: "年に1回ポートフォリオをリバランス", category: "投資手法"),
        PolicyData(title: "バリュー平均法", description: "目標資産額との差額を投資する手法", category: "投資手法"),
        PolicyData(title: "サテライト戦略", description: "コア資産とサテライト資産に分けて運用", category: "投資手法"),
        PolicyData(title: "インデックス投資", description: "市場平均に連動する投資", category: "投資手法"),
        PolicyData(title: "セクターローテーション", description: "経済サイクルに応じてセクターを入れ替え", category: "投資手法"),
        PolicyData(title: "ペアトレード", description: "相関性の高い2銘柄で売りと買いを同時に行う", category: "投資手法"),
        PolicyData(title: "アービトラージ", description: "価格差を利用した裁定取引", category: "投資手法"),
        PolicyData(title: "グリッド トレード", description: "一定間隔で自動売買を繰り返す", category: "投資手法"),
        PolicyData(title: "ピラミッディング", description: "利益が出たら徐々にポジションを積み増す", category: "投資手法"),
    ]

    static func loadPresetPolicies(using repository: RulePolicyRepository) {
        for policy in policies {
            _ = repository.createRule(
                title: policy.title,
                description: policy.description,
                category: policy.category,
                isPreset: true
            )
        }
    }
}
