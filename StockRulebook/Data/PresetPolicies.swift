//
//  PresetPolicies.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import Foundation

struct PolicyData: Identifiable {
    var id: String { title }
    let title: String
    let titleEnglish: String
    let description: String
    let descriptionEnglish: String
    let category: String
    let categoryEnglish: String
}

class PresetPolicies {
    static let policies: [PolicyData] = [
        // テクニカル分析系（買いシグナル）
        PolicyData(
            title: NSLocalizedString("ゴールデンクロス", comment: ""),
            titleEnglish: "Golden Cross",
            description: NSLocalizedString("短期移動平均線が長期移動平均線を下から上に突き抜けた時に買う。トレンド転換のシグナルとして広く使われ、多くの投資家が注目するため上昇の勢いが強まりやすい。ただし、レンジ相場ではダマシが多いため、出来高増加など他の指標と組み合わせて使用することが重要。", comment: ""),
            descriptionEnglish: "Buy when the short-term moving average crosses above the long-term moving average from below. Widely used as a trend reversal signal, it tends to strengthen upward momentum as many investors pay attention. However, in range-bound markets, false signals are common, so it's important to combine with other indicators like volume increase.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("RSI30以下で買い", comment: ""),
            titleEnglish: "Buy at RSI Below 30",
            description: NSLocalizedString("RSIが30以下の売られすぎ水準に達したら買いを検討する。統計的に売られすぎから反発する可能性が高く、短期的なリバウンドを狙える。ただし、下降トレンドが強い場合はさらに下落する可能性もあるため、トレンドの確認が必要。", comment: ""),
            descriptionEnglish: "Consider buying when RSI reaches the oversold level of 30 or below. Statistically, there's a high probability of rebound from oversold conditions, allowing for short-term bounce opportunities. However, in strong downtrends, further decline is possible, so trend confirmation is necessary.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("MACDシグナル買い", comment: ""),
            titleEnglish: "MACD Signal Buy",
            description: NSLocalizedString("MACDラインがシグナルラインを下から上に抜けたら買い。モメンタムの転換を示し、上昇トレンドの初期段階を捉えやすい。移動平均線よりも早くシグナルが出るため、トレンドの初動を掴みやすいが、ダマシも存在するので注意。", comment: ""),
            descriptionEnglish: "Buy when the MACD line crosses above the signal line from below. Indicates momentum reversal and captures early stages of uptrends. Signals appear earlier than moving averages, making it easier to catch the initial trend movement, but beware of false signals.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("ボリンジャーバンド下限タッチ", comment: ""),
            titleEnglish: "Bollinger Band Lower Limit Touch",
            description: NSLocalizedString("価格がボリンジャーバンドの-2σに達したら買い検討。統計的に価格の95%がバンド内に収まるため、下限タッチは反発の可能性が高い。ただし、強いトレンドでは一時的にバンドを突き抜けることもあるので、他の指標と併用すべき。", comment: ""),
            descriptionEnglish: "Consider buying when price reaches the -2σ Bollinger Band. Statistically, 95% of prices stay within the bands, so lower limit touches have high rebound probability. However, in strong trends, prices can temporarily break through bands, so use with other indicators.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("出来高急増での押し目買い", comment: ""),
            titleEnglish: "Buy Dips on Volume Spike",
            description: NSLocalizedString("出来高が平均の2倍以上で押し目が来たら買い。出来高増加は新たな資金流入を示し、その後の上昇エネルギーが強い傾向がある。押し目で買うことで、リスクリワード比率を改善でき、効率的なエントリーが可能。", comment: ""),
            descriptionEnglish: "Buy when dips occur with volume 2x or more above average. Volume increase indicates new capital inflow and tends to show strong upward energy afterward. Buying on dips improves risk-reward ratio, enabling efficient entry.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("一目均衡表・雲抜け", comment: ""),
            titleEnglish: "Ichimoku Cloud Breakout",
            description: NSLocalizedString("価格が一目均衡表の雲を上抜けたら買いシグナル。雲は強力なサポート・レジスタンスとして機能し、上抜けは強いトレンド転換を示す。先行スパンの厚みや向きも確認し、雲が薄い場合や逆行する場合は慎重に判断すべき。", comment: ""),
            descriptionEnglish: "Buy when price breaks above the Ichimoku cloud. The cloud functions as strong support/resistance, and breaking above indicates a strong trend reversal. Check the thickness and direction of the leading span; be cautious when the cloud is thin or moving against the trend.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("ストキャスティクス20以下", comment: ""),
            titleEnglish: "Stochastics Below 20",
            description: NSLocalizedString("ストキャスティクスが20以下の売られすぎ水準から反転上昇したら買い。短期的な過熱感を測る指標で、反転は買い圧力の増加を示す。ただし、強い下降トレンド中は20以下に張り付くこともあるため、トレンドの確認が必要。", comment: ""),
            descriptionEnglish: "Buy when Stochastics reverses upward from the oversold level of 20 or below. This short-term momentum indicator shows increased buying pressure when reversing. However, in strong downtrends it can remain below 20, so trend confirmation is necessary.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("パラボリックSAR反転", comment: ""),
            titleEnglish: "Parabolic SAR Reversal",
            description: NSLocalizedString("パラボリックSARが価格の下から上に転換したら買いシグナル。トレンドフォロー型の指標で、転換点を明確に示す。ただし、レンジ相場ではダマシが多く、トレンドが明確な相場で最も有効に機能する。", comment: ""),
            descriptionEnglish: "Buy when Parabolic SAR shifts from below to above the price. This trend-following indicator clearly shows reversal points. However, it generates many false signals in range-bound markets and works best in clear trends.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("200日移動平均線サポート", comment: ""),
            titleEnglish: "200-Day Moving Average Support",
            description: NSLocalizedString("株価が200日移動平均線で下げ止まったら買い検討。長期トレンドを示す重要な指標で、多くの投資家が意識するため強力なサポートとなりやすい。ただし、明確に割り込むと大きく下落する可能性があるため、損切りラインの設定が重要。", comment: ""),
            descriptionEnglish: "Consider buying when price finds support at the 200-day moving average. As a key long-term trend indicator watched by many investors, it tends to provide strong support. However, a clear break below can lead to significant decline, making stop-loss placement crucial.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("三角持ち合い上放れ", comment: ""),
            titleEnglish: "Triangle Consolidation Upward Breakout",
            description: NSLocalizedString("三角持ち合いのパターンを上方向にブレイクしたら買い。売買が拮抗している状態からの放れは、エネルギーの解放を意味し、大きな値動きに繋がりやすい。出来高の増加を伴うブレイクがより信頼性が高い。", comment: ""),
            descriptionEnglish: "Buy when price breaks upward from a triangle consolidation pattern. Breaking out from balanced supply and demand indicates energy release and tends to lead to significant price movement. Breakouts accompanied by volume increase are more reliable.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),

        // テクニカル分析系（売りシグナル）
        PolicyData(
            title: NSLocalizedString("デッドクロス", comment: ""),
            titleEnglish: "Death Cross",
            description: NSLocalizedString("短期移動平均線が長期移動平均線を上から下に突き抜けたら売りシグナル。下降トレンドへの転換を示し、多くの投資家が売りを検討するため下落が加速しやすい。ただし、レンジ相場ではダマシが多いため、トレンドの強さを確認することが重要。", comment: ""),
            descriptionEnglish: "Sell when the short-term moving average crosses below the long-term moving average from above. Indicates a shift to downtrend, and decline tends to accelerate as many investors consider selling. However, false signals are common in range-bound markets, so confirming trend strength is important.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("RSI70以上で売り", comment: ""),
            titleEnglish: "Sell at RSI Above 70",
            description: NSLocalizedString("RSIが70以上の買われすぎ水準に達したら利確を検討。統計的に買われすぎから調整が入りやすく、短期的な天井圏を示すことが多い。ただし、強い上昇トレンドでは70以上が続くこともあるため、他の指標と組み合わせて判断すべき。", comment: ""),
            descriptionEnglish: "Consider taking profits when RSI reaches the overbought level of 70 or above. Statistically prone to correction from overbought conditions, often indicating short-term tops. However, in strong uptrends RSI can remain above 70, so combine with other indicators.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("MACDシグナル売り", comment: ""),
            titleEnglish: "MACD Signal Sell",
            description: NSLocalizedString("MACDラインがシグナルラインを上から下に抜けたら売りシグナル。モメンタムの減速を示し、上昇トレンドの終焉や反転を示唆する。ヒストグラムの縮小も併せて確認すると精度が高まる。", comment: ""),
            descriptionEnglish: "Sell when the MACD line crosses below the signal line from above. Indicates momentum deceleration and suggests the end or reversal of an uptrend. Confirming histogram contraction increases accuracy.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("ボリンジャーバンド上限タッチ", comment: ""),
            titleEnglish: "Bollinger Band Upper Limit Touch",
            description: NSLocalizedString("価格がボリンジャーバンドの+2σに達したら利確検討。統計的に買われすぎを示し、平均への回帰が期待できる。ただし、強いトレンドではバンドウォークが発生し上昇が続くこともあるため、トレンドの強さを見極めることが重要。", comment: ""),
            descriptionEnglish: "Consider taking profits when price reaches the +2σ Bollinger Band. Statistically indicates overbought conditions and mean reversion is expected. However, in strong trends band-walking can occur with continued upside, so assessing trend strength is important.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("ダブルトップ形成", comment: ""),
            titleEnglish: "Double Top Formation",
            description: NSLocalizedString("同じ価格帯で2度天井をつけるダブルトップが完成したら売りシグナル。上昇の勢いが衰え、買い圧力が限界に達したことを示す。ネックラインを割り込むまで確定しないため、明確なブレイクを待つべき。", comment: ""),
            descriptionEnglish: "Sell when a double top pattern is completed at the same price level. Indicates weakening upward momentum and buying pressure reaching its limit. Not confirmed until neckline is broken, so wait for clear breakout.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("ヘッドアンドショルダーズ", comment: ""),
            titleEnglish: "Head and Shoulders",
            description: NSLocalizedString("三尊天井のパターンが形成されたら強力な売りシグナル。最も信頼性の高い反転パターンの一つで、上昇トレンドの終焉を示す。ネックライン割れで完成し、その後の下落幅は頭からネックラインまでの距離と同程度になることが多い。", comment: ""),
            descriptionEnglish: "Strong sell signal when head and shoulders pattern forms. One of the most reliable reversal patterns indicating the end of an uptrend. Completed with neckline break, and subsequent decline often matches the distance from head to neckline.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("上昇ウェッジ下抜け", comment: ""),
            titleEnglish: "Rising Wedge Breakdown",
            description: NSLocalizedString("徐々に収束する上昇ウェッジを下方向にブレイクしたら売り。上昇の勢いが弱まっている状態を示し、反転の可能性が高い。出来高の減少を伴う上昇ウェッジは特に信頼性が高く、ブレイク後は急落することが多い。", comment: ""),
            descriptionEnglish: "Sell when price breaks downward from a gradually converging rising wedge. Indicates weakening upward momentum with high reversal probability. Rising wedges with decreasing volume are especially reliable and often lead to sharp declines after breakout.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("窓埋め完了で売り", comment: ""),
            titleEnglish: "Sell on Gap Fill Completion",
            description: NSLocalizedString("上窓(ギャップアップ)が埋まったら利確を検討。窓は埋められる傾向があり、埋めた時点で上昇の勢いが失われたことを示す。ただし、強い材料による窓は簡単に埋まらないため、窓の背景にある理由を確認すべき。", comment: ""),
            descriptionEnglish: "Consider taking profits when an upward gap is filled. Gaps tend to be filled, and filling indicates loss of upward momentum. However, gaps caused by strong catalysts don't fill easily, so verify the reason behind the gap.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("ストキャスティクス80以上", comment: ""),
            titleEnglish: "Stochastics Above 80",
            description: NSLocalizedString("ストキャスティクスが80以上の買われすぎ水準から反転下落したら売り。短期的な過熱を示し、調整が入りやすい水準。ただし、強い上昇トレンドでは80以上に張り付くこともあるため、他の指標との併用が重要。", comment: ""),
            descriptionEnglish: "Sell when Stochastics reverses downward from the overbought level of 80 or above. Indicates short-term overheating and prone to correction. However, in strong uptrends it can remain above 80, so combining with other indicators is important.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("50日移動平均線割れ", comment: ""),
            titleEnglish: "50-Day Moving Average Break",
            description: NSLocalizedString("株価が50日移動平均線を明確に下抜けたら売りシグナル。中期トレンドの転換を示し、多くの投資家が意識する重要なサポートライン。割り込むと下落トレンドに入る可能性が高く、早めの損切りが推奨される。", comment: ""),
            descriptionEnglish: "Sell when price clearly breaks below the 50-day moving average. Indicates mid-term trend reversal and is an important support line watched by many investors. Breaking below likely leads to downtrend, so early stop-loss is recommended.",
            category: NSLocalizedString("テクニカル分析", comment: ""),
            categoryEnglish: "Technical Analysis"
        ),

        // ファンダメンタルズ分析
        PolicyData(
            title: NSLocalizedString("PER15倍以下", comment: ""),
            titleEnglish: "P/E Ratio Below 15",
            description: NSLocalizedString("PERが15倍以下の株価収益率が低い割安株を買う。業界平均や過去平均と比較して割安であれば、将来の株価上昇が期待できる。ただし、業績悪化で低PERになっている場合もあるため、利益の質や成長性も確認する必要がある。", comment: ""),
            descriptionEnglish: "Buy undervalued stocks with P/E ratio below 15. If undervalued compared to industry or historical averages, future stock price appreciation can be expected. However, low P/E may result from deteriorating performance, so verify earnings quality and growth potential.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("PBR1倍割れ", comment: ""),
            titleEnglish: "P/B Ratio Below 1.0",
            description: NSLocalizedString("PBRが1倍を下回る資産価値より安い株を買う。理論上は解散価値以下で取引されており、割安感が強い。ただし、不採算事業や簿価と時価の乖離がある場合もあるため、資産の質を精査することが重要。", comment: ""),
            descriptionEnglish: "Buy stocks trading below book value with P/B ratio under 1.0. Theoretically trading below liquidation value, showing strong undervaluation. However, unprofitable businesses or book-market value gaps may exist, so scrutinizing asset quality is important.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("配当利回り4%以上", comment: ""),
            titleEnglish: "Dividend Yield Above 4%",
            description: NSLocalizedString("配当利回りが4%以上の高配当株に投資し、インカムゲインを狙う。安定したキャッシュフローがあれば、長期保有で複利効果も期待できる。ただし、無理な配当は減配リスクがあるため、配当性向や財務状況の確認が必須。", comment: ""),
            descriptionEnglish: "Invest in high-dividend stocks with yield above 4% to target income gains. With stable cash flow, compound effects can be expected from long-term holding. However, unsustainable dividends risk cuts, so verifying payout ratio and financial health is essential.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("ROE15%以上", comment: ""),
            titleEnglish: "ROE Above 15%",
            description: NSLocalizedString("ROEが15%以上の自己資本利益率が高い効率的な企業に投資。株主資本を効率よく利益に転換できており、経営の質が高い。複利効果で長期的な企業価値向上が期待できるが、過度なレバレッジによる高ROEには注意が必要。", comment: ""),
            descriptionEnglish: "Invest in efficient companies with ROE above 15%. They effectively convert shareholder equity into profits, indicating high management quality. Long-term enterprise value growth through compound effects is expected, but beware of high ROE from excessive leverage.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("自己資本比率50%以上", comment: ""),
            titleEnglish: "Equity Ratio Above 50%",
            description: NSLocalizedString("自己資本比率50%以上の財務が健全な企業に投資。不況や金融環境悪化に対する耐性が強く、倒産リスクが低い。安定した経営基盤があるため、長期投資に適しているが、成長性とのバランスも考慮すべき。", comment: ""),
            descriptionEnglish: "Invest in financially sound companies with equity ratio above 50%. Strong resilience to recession and financial deterioration with low bankruptcy risk. Stable management foundation suits long-term investment, but balance with growth potential should be considered.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("営業利益率10%以上", comment: ""),
            titleEnglish: "Operating Margin Above 10%",
            description: NSLocalizedString("営業利益率が10%以上の本業の収益性が高い企業に投資。高い利益率は競争優位性やブランド力の証であり、景気変動への耐性も強い。ただし、業種によって平均利益率が異なるため、業界内での比較が重要。", comment: ""),
            descriptionEnglish: "Invest in companies with high core business profitability above 10% operating margin. High margins evidence competitive advantage and brand power, with strong resilience to economic cycles. However, average margins vary by industry, so comparison within sector is important.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("増収増益銘柄", comment: ""),
            titleEnglish: "Revenue and Profit Growth Stocks",
            description: NSLocalizedString("3期連続で増収増益を続けている成長企業に投資。持続的な成長トレンドがあり、ビジネスモデルが機能している証拠。市場の成長期待も高まりやすく株価上昇が期待できるが、成長率の鈍化には注意が必要。", comment: ""),
            descriptionEnglish: "Invest in growth companies with 3 consecutive periods of revenue and profit increases. Indicates sustainable growth trend and functioning business model. Market growth expectations rise easily with stock price appreciation expected, but watch for growth deceleration.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("フリーキャッシュフロープラス", comment: ""),
            titleEnglish: "Positive Free Cash Flow",
            description: NSLocalizedString("フリーキャッシュフローが継続的にプラスの企業に投資。会計上の利益だけでなく、実際の現金創出能力がある証拠。配当や投資に回せる余力があり、財務の健全性が高い。マイナスが続く企業は資金繰りリスクがある。", comment: ""),
            descriptionEnglish: "Invest in companies with consistently positive free cash flow. Evidence of actual cash generation ability beyond accounting profits. Has capacity for dividends and investments with high financial soundness. Companies with continuous negative FCF face liquidity risks.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("時価総額300億円以上", comment: ""),
            titleEnglish: "Market Cap Above 30 Billion Yen",
            description: NSLocalizedString("時価総額300億円以上のある程度の規模と流動性がある企業に投資。機関投資家の投資対象にもなりやすく、株価の安定性や情報開示の質が高い傾向がある。小型株特有のリスクを避けたい場合に有効。", comment: ""),
            descriptionEnglish: "Invest in companies with market cap above 30 billion yen offering adequate scale and liquidity. Easily becomes institutional investment target with tendencies toward stock price stability and high-quality disclosure. Effective for avoiding small-cap specific risks.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("配当性向30-50%", comment: ""),
            titleEnglish: "Payout Ratio 30-50%",
            description: NSLocalizedString("配当性向が30-50%の適正な範囲にある企業に投資。株主還元と内部留保のバランスが取れており、持続可能な配当が期待できる。配当性向が高すぎると成長投資が不足し、低すぎると株主軽視の可能性がある。", comment: ""),
            descriptionEnglish: "Invest in companies with appropriate payout ratio between 30-50%. Balanced shareholder returns and retained earnings allow sustainable dividends. Too high ratio lacks growth investment; too low may indicate shareholder neglect.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("有利子負債少ない", comment: ""),
            titleEnglish: "Low Interest-Bearing Debt",
            description: NSLocalizedString("有利子負債が自己資本の50%以下の財務リスクが低い企業に投資。金利上昇局面でも利払い負担が少なく、経営の安定性が高い。過度な借入は景気後退時のリスクとなるため、健全な財務体質の企業を選ぶべき。", comment: ""),
            descriptionEnglish: "Invest in companies with low financial risk where interest-bearing debt is below 50% of equity. Low interest burden even during rate hikes with high management stability. Excessive borrowing becomes risk during recession, so choose financially sound companies.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("EPSが前年比20%以上増加", comment: ""),
            titleEnglish: "EPS Growth Above 20% YoY",
            description: NSLocalizedString("1株あたり利益が前年比20%以上増加している高成長企業に投資。強い収益成長は株価上昇の原動力となり、市場の注目も集まりやすい。ただし、一時的な要因による増益でないか、持続性を確認することが重要。", comment: ""),
            descriptionEnglish: "Invest in high-growth companies with EPS increasing over 20% year-over-year. Strong earnings growth drives stock price appreciation and attracts market attention. However, verify if growth is from temporary factors and confirm sustainability.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("業界シェアトップ3", comment: ""),
            titleEnglish: "Top 3 Industry Market Share",
            description: NSLocalizedString("業界でトップ3に入るシェアを持つ競争力の高い企業に投資。規模の経済やブランド力があり、収益性と安定性が高い傾向がある。市場での価格決定力も強く、長期的な競争優位性が期待できる。", comment: ""),
            descriptionEnglish: "Invest in highly competitive companies with top 3 industry market share. Economies of scale and brand power tend toward high profitability and stability. Strong market pricing power with expected long-term competitive advantage.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("新規事業の成長期待", comment: ""),
            titleEnglish: "New Business Growth Expectations",
            description: NSLocalizedString("新規事業が軌道に乗り始め、新たな収益源が見込める企業に投資。既存事業に加えて成長ドライバーが増えることで、企業価値の向上が期待できる。ただし、新規事業の収益化までの期間や投資負担も考慮すべき。", comment: ""),
            descriptionEnglish: "Invest in companies where new businesses are gaining traction with new revenue streams anticipated. Additional growth drivers beyond existing business can enhance enterprise value. However, consider time to profitability and investment burden for new ventures.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),
        PolicyData(
            title: NSLocalizedString("海外売上比率50%以上", comment: ""),
            titleEnglish: "Overseas Sales Ratio Above 50%",
            description: NSLocalizedString("海外売上比率が50%以上のグローバル展開企業に投資。国内市場の縮小リスクを回避でき、世界経済の成長を取り込める。為替変動の影響も受けるが、分散効果により事業リスクが低減される傾向がある。", comment: ""),
            descriptionEnglish: "Invest in globally expanding companies with overseas sales above 50%. Can avoid domestic market shrinkage risk and capture global economic growth. Though affected by currency fluctuations, diversification effect tends to reduce business risk.",
            category: NSLocalizedString("ファンダメンタルズ", comment: ""),
            categoryEnglish: "Fundamental Analysis"
        ),

        // アノマリー・季節性
        PolicyData(
            title: NSLocalizedString("1月効果", comment: ""),
            titleEnglish: "January Effect",
            description: NSLocalizedString("1月は株価が上昇しやすいという統計的傾向を利用した投資。新年度の資金流入や税制上の売買、機関投資家のリバランスなどが要因とされる。過去のデータでは1月のリターンが高い傾向があるが、必ず上昇するわけではなく、年によってはアノマリーが機能しないこともある。", comment: ""),
            descriptionEnglish: "Investment utilizing the statistical tendency for stock prices to rise in January. Attributed to new year capital inflows, tax-related trading, and institutional rebalancing. Historical data shows tendency for high January returns, but gains aren't guaranteed and anomaly may not function in some years.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("セルインメイ", comment: ""),
            titleEnglish: "Sell in May",
            description: NSLocalizedString("5月に株を売って秋まで離れる「Sell in May and go away」戦略。夏場は取引が閑散化し株価が低迷しやすい傾向がある。歴史的に5月〜10月のパフォーマンスが11月〜4月より低いことが多いが、近年は必ずしも当てはまらないため、相場環境を見極めることが重要。", comment: ""),
            descriptionEnglish: "\"Sell in May and go away\" strategy of selling in May and staying away until autumn. Summer trading tends to be thin with sluggish stock prices. Historically May-October performance is often lower than November-April, but doesn't always hold recently, so assessing market conditions is important.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("干支アノマリー", comment: ""),
            titleEnglish: "Zodiac Anomaly",
            description: NSLocalizedString("「申酉騒ぐ、戌笑う、亥固まる、子繁栄、丑躓く」という干支による相場格言。統計的な裏付けは弱いが、投資家心理として意識されることがある。過度に信頼せず、ファンダメンタルズやテクニカル分析と組み合わせて参考程度に活用すべき。", comment: ""),
            descriptionEnglish: "Market proverb based on Chinese zodiac years. Statistical backing is weak but sometimes acknowledged in investor psychology. Should not be overly trusted, use only as reference combined with fundamental and technical analysis.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("クリスマスラリー", comment: ""),
            titleEnglish: "Christmas Rally",
            description: NSLocalizedString("12月後半から年末にかけて株価が上昇しやすい傾向を利用。年末の資金流入やポートフォリオの調整、楽観的な投資家心理などが要因。ただし、短期的な現象のため、年明け後の利益確定売りには注意が必要。", comment: ""),
            descriptionEnglish: "Utilize tendency for stock prices to rise from late December through year-end. Driven by year-end capital inflows, portfolio adjustments, and optimistic investor sentiment. However, being a short-term phenomenon, watch for profit-taking after New Year.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("配当権利落ち日の買い", comment: ""),
            titleEnglish: "Buy on Ex-Dividend Date",
            description: NSLocalizedString("配当権利落ち後の理論的な株価下落を狙って買い。権利落ち日は配当相当分だけ株価が下がる傾向があり、割安になったタイミングで買える。ただし、必ずしも理論値通りに下がるわけではなく、市場環境も考慮すべき。", comment: ""),
            descriptionEnglish: "Buy targeting theoretical price drop after ex-dividend date. Stock price tends to fall by dividend amount on ex-date, allowing purchase at undervalued timing. However, price doesn't always drop by theoretical value, so consider market conditions.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("3月決算企業の4月買い", comment: ""),
            titleEnglish: "April Buy for March Fiscal Year-End Companies",
            description: NSLocalizedString("3月決算企業が決算発表を終えた4月に買いを入れる戦略。決算リスクが消え、新年度の期待から株価が上昇しやすい。配当権利落ち後の下落も一巡し、割安感が出ることも多いが、決算内容次第で下落リスクもある。", comment: ""),
            descriptionEnglish: "Strategy of buying in April after March fiscal year-end companies complete earnings announcements. Earnings risk disappears and stock prices tend to rise on new fiscal year expectations. Post-dividend decline also passes with valuation appeal often emerging, but downside risk exists depending on earnings quality.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("夏枯れ相場回避", comment: ""),
            titleEnglish: "Avoid Summer Doldrums",
            description: NSLocalizedString("8月の夏枯れ相場では取引を控える戦略。夏休みで参加者が減り、流動性が低下して値動きが鈍くなりやすい。大きな材料がない限り方向感が出にくいため、無理にポジションを取らず様子見が賢明。", comment: ""),
            descriptionEnglish: "Strategy of refraining from trading during August summer doldrums. Participants decrease during vacation with declining liquidity and sluggish price movement. Direction is unclear without major catalysts, so avoiding forced positions and staying on sidelines is wise.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("月末買い月初売り", comment: ""),
            titleEnglish: "Buy End-of-Month, Sell Early Month",
            description: NSLocalizedString("月末に買って月初に売る短期戦略。機関投資家の月末リバランスや資金流入により、月末から月初にかけて株価が上昇する傾向がある。統計的に一定の優位性があるが、取引コストも考慮し、市場環境次第では機能しないこともある。", comment: ""),
            descriptionEnglish: "Short-term strategy of buying month-end and selling early month. Stock prices tend to rise from month-end to early month due to institutional rebalancing and capital inflows. Has statistical edge but consider transaction costs, and may not function depending on market conditions.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("年末年始の優待株買い", comment: ""),
            titleEnglish: "Year-End Shareholder Benefit Stocks",
            description: NSLocalizedString("12月権利確定の優待株を11月に先回りして仕込む戦略。優待目当ての買いが12月に集中するため、事前に買うことで株価上昇の恩恵を受けられる。ただし、権利落ち後は大きく下落するリスクがあるため、出口戦略が重要。", comment: ""),
            descriptionEnglish: "Strategy of accumulating December benefit stocks ahead in November. Benefit-seeking buying concentrates in December, so buying early captures price appreciation benefits. However, significant decline risk exists post-ex-date, making exit strategy important.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("GW前の利確", comment: ""),
            titleEnglish: "Profit-Taking Before Golden Week",
            description: NSLocalizedString("ゴールデンウィーク前に一旦利益を確定する戦略。長期休暇中の海外市場の変動リスクを避けるため。休暇中にポジションを持ちたくない投資家が多く、利益確定売りが出やすい。ただし、必ず下落するわけではなく、その年の相場環境次第。", comment: ""),
            descriptionEnglish: "Strategy of temporarily taking profits before Golden Week. Avoids overseas market volatility risk during extended holiday. Many investors don't want positions during vacation, so profit-taking emerges easily. However, decline isn't guaranteed and depends on that year's market environment.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("オリンピックイヤー", comment: ""),
            titleEnglish: "Olympic Year",
            description: NSLocalizedString("オリンピック開催年は株価が上昇しやすいというアノマリー。インフラ投資や消費拡大への期待が背景。過去のデータでは一定の傾向があるが、開催国や経済状況により異なり、必ず上昇するわけではない。", comment: ""),
            descriptionEnglish: "Anomaly that stock prices tend to rise in Olympic hosting years. Backed by expectations for infrastructure investment and consumption expansion. Historical data shows certain tendencies, but varies by host country and economic conditions with no guaranteed gains.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("米国大統領選挙の年", comment: ""),
            titleEnglish: "US Presidential Election Year",
            description: NSLocalizedString("米大統領選の年は後半に株価が上昇しやすい傾向を利用。政権が景気対策を打ち出すことが多く、不確実性解消後に上昇することが多い。ただし、選挙結果や政策内容次第で大きく変動するリスクもある。", comment: ""),
            descriptionEnglish: "Utilize tendency for stock prices to rise in latter half of US presidential election years. Administrations often implement stimulus measures, with gains following uncertainty resolution. However, significant volatility risk exists depending on election results and policy content.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("週初め月曜日の買い", comment: ""),
            titleEnglish: "Monday Morning Buy",
            description: NSLocalizedString("月曜日は週末のネガティブニュースを織り込んで株価が下がりやすいため買い場とする戦略。統計的に月曜日のリターンが低い傾向がある。ただし、好材料がある場合は逆に上昇することもあり、市場環境の確認が必要。", comment: ""),
            descriptionEnglish: "Strategy treating Monday as buying opportunity as stock prices tend to fall incorporating weekend negative news. Statistically Monday returns tend to be low. However, can rise conversely with positive catalysts, so market environment confirmation is necessary.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("決算発表前の売り", comment: ""),
            titleEnglish: "Sell Before Earnings",
            description: NSLocalizedString("決算発表前の不確実性を避けて一旦ポジションを解消する戦略。予想外の悪決算によるギャップダウンリスクを回避できる。特に決算前のボラティリティが高い銘柄では有効だが、好決算の機会損失リスクもある。", comment: ""),
            descriptionEnglish: "Strategy of temporarily closing positions to avoid pre-earnings uncertainty. Can avoid gap-down risk from unexpected poor earnings. Especially effective for stocks with high pre-earnings volatility, but carries opportunity loss risk from positive earnings.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),
        PolicyData(
            title: NSLocalizedString("SQ前後の変動利用", comment: ""),
            titleEnglish: "Utilize SQ Volatility",
            description: NSLocalizedString("SQ(特別清算指数)算出日前後の値動きの荒さを利用した戦略。先物やオプションの決済に伴う需給の偏りが発生し、価格が大きく動くことがある。ただし、方向性の予測は難しく、短期売買のスキルが必要。", comment: ""),
            descriptionEnglish: "Strategy utilizing volatile price movements around SQ (Special Quotation) calculation day. Supply-demand imbalances from futures and options settlement can cause significant price swings. However, direction is difficult to predict and requires short-term trading skills.",
            category: NSLocalizedString("アノマリー", comment: ""),
            categoryEnglish: "Anomaly/Seasonality"
        ),

        // リスク管理・損切り
        PolicyData(
            title: NSLocalizedString("損切りライン-5%", comment: ""),
            titleEnglish: "Stop-Loss at -5%",
            description: NSLocalizedString("購入価格から5%下落したら機械的に損切りする。小さな損失で抑えることで、大きな損失を防ぎ資金を守れる。感情的な判断を排除でき、次の投資機会に資金を回せる。ただし、短期的な変動で頻繁に損切りになる可能性もあるため、ボラティリティも考慮すべき。", comment: ""),
            descriptionEnglish: "Mechanically cut losses at 5% decline from purchase price. Keeps losses small to prevent large losses and protect capital. Eliminates emotional judgment and frees capital for next opportunity. However, frequent stops from short-term volatility are possible, so consider volatility levels.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("損切りライン-10%", comment: ""),
            titleEnglish: "Stop-Loss at -10%",
            description: NSLocalizedString("購入価格から10%下落したら損切りする。ある程度の値動きは許容しつつ、大きな損失は防ぐバランス型。統計的に10%を超えて下落した銘柄はさらに下がる傾向があり、早めの損切りが資産保全に繋がる。", comment: ""),
            descriptionEnglish: "Cut losses at 10% decline from purchase price. Balanced approach allowing some price movement while preventing large losses. Statistically, stocks declining over 10% tend to fall further, so early stop-loss preserves capital.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("トレーリングストップ", comment: ""),
            titleEnglish: "Trailing Stop",
            description: NSLocalizedString("購入後の最高値から5%下落したら利確する戦略。上昇トレンドに乗りつつ、反転時の利益を確保できる。大きな利益を逃さず、かつ利益を守れるが、一時的な調整で利確してしまうこともある。", comment: ""),
            descriptionEnglish: "Strategy of taking profits at 5% decline from post-purchase peak. Rides uptrends while securing profits on reversals. Captures large gains while protecting profits, though may exit on temporary pullbacks.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("ポートフォリオ1銘柄10%以内", comment: ""),
            titleEnglish: "Single Stock Under 10% of Portfolio",
            description: NSLocalizedString("1銘柄への投資を全体の10%以内に抑える分散投資ルール。特定銘柄の暴落リスクを抑え、ポートフォリオ全体の安定性を高められる。ただし、分散しすぎると大きなリターンも得にくくなるため、バランスが重要。", comment: ""),
            descriptionEnglish: "Diversification rule limiting single stock investment to within 10% of total. Reduces crash risk from specific stocks and enhances overall portfolio stability. However, over-diversification makes large returns difficult, so balance is important.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("セクター分散", comment: ""),
            titleEnglish: "Sector Diversification",
            description: NSLocalizedString("複数セクターに分散投資してリスクを低減する。特定セクターの不振による大きな損失を防げる。景気サイクルやセクターローテーションを意識した分散が効果的だが、相関が高いセクターへの分散は意味が薄い。", comment: ""),
            descriptionEnglish: "Diversify across multiple sectors to reduce risk. Prevents large losses from specific sector weakness. Diversification aware of business cycles and sector rotation is effective, but diversifying into highly correlated sectors is less meaningful.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("時間分散投資", comment: ""),
            titleEnglish: "Time Diversification",
            description: NSLocalizedString("一度に買わず、時間を分けて分割購入する戦略。高値掴みのリスクを減らし、平均取得単価を平準化できる。市場のタイミングを計る必要がなく、心理的な負担も軽減される。ただし、上昇相場では機会損失になることもある。", comment: ""),
            descriptionEnglish: "Strategy of split purchasing over time instead of lump sum. Reduces risk of buying at peaks and averages acquisition cost. No need to time the market with reduced psychological burden. However, can result in opportunity loss during uptrends.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("ナンピン禁止", comment: ""),
            titleEnglish: "No Averaging Down",
            description: NSLocalizedString("下落時に追加購入せず、損切りを徹底する。下落が続く銘柄にさらに資金を投じるリスクを避け、損失の拡大を防ぐ。ナンピンは平均取得単価を下げられるが、下落トレンドでは傷を深める可能性が高い。", comment: ""),
            descriptionEnglish: "Don't add to positions on declines; enforce stop-losses. Avoids risk of throwing more money at falling stocks and prevents loss expansion. Averaging down reduces average cost but likely deepens wounds in downtrends.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("利確目標+20%", comment: ""),
            titleEnglish: "Profit Target at +20%",
            description: NSLocalizedString("20%の利益が出たら利確を検討する。適度な利益で確実に確定することで、勝率を高められる。欲張りすぎず堅実に利益を積み重ねる戦略だが、大化け株の利益を逃す可能性もある。", comment: ""),
            descriptionEnglish: "Consider taking profits at 20% gain. Securing moderate profits reliably improves win rate. Strategy of steadily accumulating profits without greed, though may miss gains from multi-baggers.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("半分利確戦略", comment: ""),
            titleEnglish: "Half Position Profit-Taking",
            description: NSLocalizedString("目標達成時に保有株の半分だけ利確し、残り半分は継続保有する。利益を確定しつつ、さらなる上昇の恩恵も受けられる。心理的にも安心でき、リスクとリターンのバランスが取れた戦略。", comment: ""),
            descriptionEnglish: "Take profits on half of holdings at target, continuing to hold remaining half. Locks in profits while still benefiting from further gains. Psychologically comfortable with balanced risk-return strategy.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("現金比率30%維持", comment: ""),
            titleEnglish: "Maintain 30% Cash Position",
            description: NSLocalizedString("常にポートフォリオの30%は現金で保持する。暴落時の買い増し資金を確保でき、リスク耐性が高まる。完全に投資してしまうと、チャンス到来時に動けないため、常に一定の現金を持つことが重要。", comment: ""),
            descriptionEnglish: "Always hold 30% of portfolio in cash. Secures capital for adding during crashes and enhances risk tolerance. Being fully invested prevents action when opportunities arise, so maintaining constant cash position is important.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("信用取引は資産の30%まで", comment: ""),
            titleEnglish: "Margin Trading Up to 30% of Assets",
            description: NSLocalizedString("信用取引(レバレッジ)は総資産の30%を上限とする。過度なレバレッジは追証リスクや強制決済のリスクが高まる。適度なレバレッジでリターンを高めつつ、破滅的な損失を避けることが重要。", comment: ""),
            descriptionEnglish: "Limit margin trading (leverage) to 30% of total assets. Excessive leverage increases margin call and forced liquidation risks. Important to enhance returns with moderate leverage while avoiding catastrophic losses.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("連敗3回で休む", comment: ""),
            titleEnglish: "Rest After 3 Consecutive Losses",
            description: NSLocalizedString("3回連続で損失が出たら一旦取引を休む。連敗時は判断が鈍っていたり、相場環境が悪い可能性がある。冷静さを取り戻し、戦略を見直す時間を取ることで、損失の連鎖を断ち切れる。", comment: ""),
            descriptionEnglish: "Take trading break after 3 consecutive losses. Losing streaks may indicate dulled judgment or poor market conditions. Taking time to regain composure and review strategy breaks the loss chain.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("月間損失上限5%", comment: ""),
            titleEnglish: "Monthly Loss Limit 5%",
            description: NSLocalizedString("月間で資産の5%以上の損失が出たら取引を停止する。大きな損失を防ぎ、資産を守るサーキットブレーカー。感情的な取り返しトレードを防止でき、冷静に相場を見直す機会を作れる。", comment: ""),
            descriptionEnglish: "Stop trading if monthly losses exceed 5% of capital. Circuit breaker to prevent large losses and protect assets. Prevents emotional revenge trading and creates opportunity to calmly reassess markets.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("1日の取引回数上限3回", comment: ""),
            titleEnglish: "Maximum 3 Trades Per Day",
            description: NSLocalizedString("過度な取引を避けるため1日の取引を3回までに制限。オーバートレードは手数料負担が増え、感情的な判断を招きやすい。取引回数を制限することで、質の高いトレードに集中できる。", comment: ""),
            descriptionEnglish: "Limit daily trading to 3 times to avoid overtrading. Overtrading increases commission burden and invites emotional judgment. Limiting trade count enables focus on high-quality trades.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),
        PolicyData(
            title: NSLocalizedString("ボラティリティの高い銘柄は避ける", comment: ""),
            titleEnglish: "Avoid High Volatility Stocks",
            description: NSLocalizedString("値動きが激しすぎる銘柄は投資対象外とする。大きな利益の可能性がある一方、大きな損失リスクも高い。安定した値動きの銘柄を選ぶことで、精神的な負担を減らし、計画的な投資が可能になる。", comment: ""),
            descriptionEnglish: "Exclude excessively volatile stocks from investment targets. While offering large profit potential, large loss risk is also high. Selecting stocks with stable price movement reduces psychological burden and enables planned investing.",
            category: NSLocalizedString("リスク管理", comment: ""),
            categoryEnglish: "Risk Management"
        ),

        // 成長株投資
        PolicyData(
            title: NSLocalizedString("売上成長率30%以上", comment: ""),
            titleEnglish: "Revenue Growth Above 30%",
            description: NSLocalizedString("年間売上成長率が30%以上の急成長企業に投資。高い成長率は市場拡大や競争優位性を示し、将来の大幅な株価上昇が期待できる。ただし、高成長を維持できるかは不透明で、成長鈍化時の株価下落リスクも大きいため、バリュエーションの確認が重要。", comment: ""),
            descriptionEnglish: "Invest in hypergrowth companies with annual revenue growth above 30%. High growth rates indicate market expansion or competitive advantage with potential for significant stock appreciation. However, sustainability is uncertain with large downside risk when growth slows, so valuation verification is important.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("新興市場の小型株", comment: ""),
            titleEnglish: "Emerging Market Small-Caps",
            description: NSLocalizedString("マザーズやグロース市場の小型成長株に投資。成長初期段階で投資することで、大きな値上がり益を狙える。市場の注目度が低いため割安に買えることもあるが、流動性リスクや業績の不安定性には注意が必要。", comment: ""),
            descriptionEnglish: "Invest in small-cap growth stocks on Mothers or Growth markets. Investing in early growth stages can target large capital gains. Low market attention may offer value opportunities, but watch for liquidity risk and earnings volatility.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("技術革新企業", comment: ""),
            titleEnglish: "Technology Innovation Companies",
            description: NSLocalizedString("AI、IoT、DXなど最新技術を持つ企業に投資。技術革新は新たな市場を創出し、先行者利益を享受できる可能性が高い。ただし、技術の陳腐化リスクや競合の出現、実用化までの時間も考慮すべき。", comment: ""),
            descriptionEnglish: "Invest in companies with cutting-edge technology like AI, IoT, and DX. Technology innovation creates new markets with high potential for first-mover advantage. However, consider technology obsolescence risk, competitive emergence, and time to commercialization.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("IPO直後の急成長株", comment: ""),
            titleEnglish: "Post-IPO High-Growth Stocks",
            description: NSLocalizedString("上場後1年以内の成長期待銘柄に投資。IPO直後は知名度向上や資金調達による事業拡大が期待できる。公募価格より高く評価される可能性がある一方、ロックアップ解除後の売り圧力や過度な期待によるバリュエーションリスクもある。", comment: ""),
            descriptionEnglish: "Invest in growth-expected stocks within 1 year post-IPO. Post-IPO period brings brand recognition and business expansion through capital raising. May be valued above offering price, but faces selling pressure after lockup expiration and valuation risk from excessive expectations.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("バイオベンチャー", comment: ""),
            titleEnglish: "Biotech Ventures",
            description: NSLocalizedString("新薬開発中のバイオベンチャーに投資。新薬の承認や開発成功で株価が数倍になる可能性がある。ただし、開発失敗リスクが非常に高く、専門知識がないと判断が難しい。ハイリスク・ハイリターンの典型的な投資対象。", comment: ""),
            descriptionEnglish: "Invest in biotech ventures developing new drugs. Drug approval or development success can multiply stock price. However, development failure risk is very high and judgment is difficult without expertise. Quintessential high-risk, high-reward investment.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("SaaS企業", comment: ""),
            titleEnglish: "SaaS Companies",
            description: NSLocalizedString("サブスクリプションモデルのSaaS企業に投資。安定した定期収益があり、収益予測がしやすく、解約率が低ければ長期的な成長が期待できる。ただし、競合が増えやすく、顧客獲得コストの上昇や成長鈍化には注意が必要。", comment: ""),
            descriptionEnglish: "Invest in subscription-model SaaS companies. Stable recurring revenue enables easy forecasting, and low churn rates promise long-term growth. However, competition intensifies easily, so watch for rising customer acquisition costs and growth deceleration.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("ユニコーン企業候補", comment: ""),
            titleEnglish: "Unicorn Candidates",
            description: NSLocalizedString("将来的に企業価値10億ドル超のユニコーン企業になりそうな企業に投資。上場前から注目される企業は、上場後も高い成長が期待できる。ただし、バリュエーションが既に高い場合が多く、期待外れのリスクもある。", comment: ""),
            descriptionEnglish: "Invest in companies likely to become unicorns (valued over $1B). Pre-IPO attention suggests high post-IPO growth potential. However, valuations are often already elevated with disappointment risk.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("市場シェア拡大中", comment: ""),
            titleEnglish: "Expanding Market Share",
            description: NSLocalizedString("急速にシェアを伸ばしている企業に投資。市場シェアの拡大は競争力の証であり、規模の経済による収益性向上が期待できる。ただし、シェア獲得のための過度な値引きや広告費により、短期的に利益が圧迫される可能性もある。", comment: ""),
            descriptionEnglish: "Invest in companies rapidly gaining market share. Share expansion evidences competitiveness with expected profitability improvement through economies of scale. However, excessive discounting and advertising for share gains may pressure short-term profits.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("プラットフォームビジネス", comment: ""),
            titleEnglish: "Platform Businesses",
            description: NSLocalizedString("プラットフォーム型ビジネスモデルの企業に投資。ネットワーク効果により、利用者が増えるほど価値が高まる。規模が大きくなれば競合参入が難しく、高い利益率を実現できるが、初期投資が大きく黒字化まで時間がかかることもある。", comment: ""),
            descriptionEnglish: "Invest in platform business model companies. Network effects increase value as users grow. Scale makes competitive entry difficult enabling high margins, but large initial investment may delay profitability.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("海外展開加速", comment: ""),
            titleEnglish: "Accelerating Overseas Expansion",
            description: NSLocalizedString("海外進出を本格化させている企業に投資。国内市場の限界を超え、グローバル市場で成長できる。海外売上比率の向上は成長ストーリーとして評価されやすいが、為替リスクや現地での競争、規制対応などのリスクもある。", comment: ""),
            descriptionEnglish: "Invest in companies accelerating overseas entry. Transcends domestic market limits for global growth. Rising overseas sales ratio is easily appreciated as growth story, but faces currency risk, local competition, and regulatory compliance risks.",
            category: NSLocalizedString("成長株", comment: ""),
            categoryEnglish: "Growth Stocks"
        ),

        // バリュー株投資
        PolicyData(
            title: NSLocalizedString("ネットネット株", comment: ""),
            titleEnglish: "Net-Net Stocks",
            description: NSLocalizedString("時価総額が純流動資産(流動資産-総負債)を下回る超割安株に投資。ベンジャミン・グレアムが提唱した手法で、清算価値以下で買える。理論上は安全域が高いが、不採算事業や業績悪化が理由の場合もあるため、財務内容の精査が必須。", comment: ""),
            descriptionEnglish: "Invest in deeply undervalued stocks where market cap falls below net current assets (current assets minus total liabilities). Benjamin Graham's method of buying below liquidation value. Theoretically high margin of safety, but unprofitable business or deteriorating performance may be reason, so financial scrutiny is essential.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("倒産懸念のない割安株", comment: ""),
            titleEnglish: "Undervalued Stocks Without Bankruptcy Risk",
            description: NSLocalizedString("財務が健全だが市場で過小評価されている割安株に投資。一時的な不人気や市場の見落としにより割安になっており、本来の価値への回帰が期待できる。ただし、割安には理由があることも多く、なぜ割安なのかの分析が重要。", comment: ""),
            descriptionEnglish: "Invest in undervalued stocks with sound finances but market underappreciation. Temporary unpopularity or market oversight creates undervaluation, with expected reversion to intrinsic value. However, undervaluation often has reasons, so analyzing why is important.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("不人気セクターの優良株", comment: ""),
            titleEnglish: "Quality Stocks in Unpopular Sectors",
            description: NSLocalizedString("市場で不人気だが業績良好な企業に投資。セクターローテーションで人気が戻れば大きく上昇する可能性がある。他の投資家が見向きもしない時に仕込むことで、割安に買える。ただし、不人気が長期化するリスクもある。", comment: ""),
            descriptionEnglish: "Invest in companies with good performance but market unpopularity. Sector rotation returning favor can drive significant appreciation. Accumulating when other investors ignore enables value entry. However, unpopularity may persist long-term.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("リストラ進行中企業", comment: ""),
            titleEnglish: "Companies Undergoing Restructuring",
            description: NSLocalizedString("構造改革や事業再編により業績回復が期待できる企業に投資。不採算事業の整理やコスト削減で収益性が改善する可能性が高い。リストラ完了後の業績改善を先読みできれば、大きなリターンが期待できるが、改革が失敗するリスクもある。", comment: ""),
            descriptionEnglish: "Invest in companies where structural reform or business reorganization promises performance recovery. Unprofitable business elimination and cost reduction likely improve profitability. Anticipating post-restructuring improvement can yield large returns, but reform may fail.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("配当+自社株買い", comment: ""),
            titleEnglish: "Dividends Plus Share Buybacks",
            description: NSLocalizedString("配当と自社株買いで株主還元が手厚い企業に投資。豊富なキャッシュフローと株主重視の経営姿勢を示し、株価の下支え効果も期待できる。ただし、過度な還元は成長投資を犠牲にしている可能性もあるため、バランスを確認すべき。", comment: ""),
            descriptionEnglish: "Invest in companies with generous shareholder returns through dividends and buybacks. Demonstrates abundant cash flow and shareholder-focused management with stock price support effect. However, excessive returns may sacrifice growth investment, so verify balance.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("業績底打ち確認後", comment: ""),
            titleEnglish: "After Confirmed Performance Bottom",
            description: NSLocalizedString("業績が底を打ったことを確認してから投資する。下降トレンドが終わり、上昇に転じる初期段階で投資できる。早すぎるエントリーによる損失を避けられるが、確認を待つことで最安値を逃すこともある。", comment: ""),
            descriptionEnglish: "Invest after confirming performance has bottomed. Can invest in early stage of downtrend ending and turning upward. Avoids losses from premature entry, but waiting for confirmation may miss absolute bottom.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("資産株", comment: ""),
            titleEnglish: "Asset-Rich Stocks",
            description: NSLocalizedString("不動産や有価証券などの含み資産が豊富な企業に投資。簿価と時価に大きな差があり、資産価値を考慮すると割安。資産売却や有効活用で株主価値が向上する可能性があるが、資産が活用されないまま放置されるリスクもある。", comment: ""),
            descriptionEnglish: "Invest in companies with abundant hidden assets like real estate and securities. Large gap between book and market value creates undervaluation considering asset value. Asset sale or effective utilization can enhance shareholder value, but assets may remain unutilized.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("事業再編期待", comment: ""),
            titleEnglish: "Business Reorganization Expectations",
            description: NSLocalizedString("事業の選択と集中により企業価値向上が期待できる企業に投資。不採算事業の売却や分社化で、コア事業に経営資源を集中できる。事業再編により隠れた価値が顕在化することが多いが、再編が失敗に終わるリスクもある。", comment: ""),
            descriptionEnglish: "Invest in companies where business selection and focus can enhance enterprise value. Selling unprofitable businesses or spinning off divisions concentrates management resources on core business. Reorganization often reveals hidden value, but may end in failure.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("株価純資産倍率0.5倍以下", comment: ""),
            titleEnglish: "P/B Ratio Below 0.5",
            description: NSLocalizedString("PBRが0.5倍以下の極端な割安株に投資。資産価値の半分以下で取引されており、理論上は大きな割安感がある。ただし、資産の質や収益性に問題がある場合が多く、なぜそこまで割安なのかの分析が不可欠。", comment: ""),
            descriptionEnglish: "Invest in extremely undervalued stocks with P/B below 0.5. Trading below half of asset value creates theoretically large undervaluation. However, asset quality or profitability problems are often present, so analyzing why it's so undervalued is essential.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("TOB期待銘柄", comment: ""),
            titleEnglish: "Takeover Bid Candidates",
            description: NSLocalizedString("TOB(株式公開買付)の可能性がある企業に投資。買収プレミアムにより、大幅な株価上昇が期待できる。割安で事業価値が高い企業はTOB対象になりやすいが、TOBが実施されない場合は期待外れに終わるリスクがある。", comment: ""),
            descriptionEnglish: "Invest in companies with potential for TOB (tender offer bid). Acquisition premium can drive significant stock appreciation. Undervalued companies with high business value are likely TOB targets, but risk of disappointment if TOB doesn't materialize.",
            category: NSLocalizedString("バリュー株", comment: ""),
            categoryEnglish: "Value Stocks"
        ),

        // 株主優待・配当
        PolicyData(
            title: NSLocalizedString("優待利回り3%以上", comment: ""),
            titleEnglish: "Shareholder Benefit Yield Above 3%",
            description: NSLocalizedString("株主優待の価値が投資額の3%以上に相当する銘柄に投資。実質的なリターンを高められ、長期保有のモチベーションにもなる。ただし、優待目当ての投資家が多いと権利落ち後に大きく下落するリスクがあり、優待廃止のリスクも考慮すべき。", comment: ""),
            descriptionEnglish: "Invest in stocks where shareholder benefit value equals 3% or more of investment. Enhances actual returns and motivates long-term holding. However, many benefit-seeking investors can drive large post-ex-date declines, and benefit elimination risk should be considered.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),
        PolicyData(
            title: NSLocalizedString("優待+配当利回り5%以上", comment: ""),
            titleEnglish: "Combined Benefit + Dividend Yield Above 5%",
            description: NSLocalizedString("優待と配当の合計利回りが5%以上の銘柄に投資。インカムゲインとしての魅力が高く、長期保有で安定したリターンが期待できる。ただし、高利回りの裏には業績不振や減配・優待廃止のリスクが隠れていることもあるため、財務の確認が必要。", comment: ""),
            descriptionEnglish: "Invest in stocks with combined benefit and dividend yield above 5%. High income gain appeal with stable long-term returns expected. However, high yields may hide poor performance or dividend cut/benefit elimination risks, so financial verification is necessary.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),
        PolicyData(
            title: NSLocalizedString("連続増配株", comment: ""),
            titleEnglish: "Consecutive Dividend Growth Stocks",
            description: NSLocalizedString("10年以上連続で増配している企業に投資。業績が安定しており、株主還元の姿勢が強い証拠。長期的な配当成長が期待でき、株価も安定しやすい。ただし、無理な増配を続けている場合もあるため、配当性向の確認が重要。", comment: ""),
            descriptionEnglish: "Invest in companies with 10+ years of consecutive dividend increases. Evidence of stable performance and strong shareholder return stance. Long-term dividend growth expected with stable stock prices. However, verify payout ratio as unsustainable increases may occur.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),
        PolicyData(
            title: NSLocalizedString("配当貴族銘柄", comment: ""),
            titleEnglish: "Dividend Aristocrats",
            description: NSLocalizedString("25年以上連続増配している配当貴族に投資。超長期の増配実績は、優れたビジネスモデルと財務の健全性を示す。景気変動にも強く、長期投資に最適。ただし、成長性は限定的な場合が多く、株価の大幅上昇は期待しにくい。", comment: ""),
            descriptionEnglish: "Invest in dividend aristocrats with 25+ years consecutive increases. Ultra-long dividend track record demonstrates superior business model and financial health. Strong against economic cycles, ideal for long-term investment. However, growth is often limited with little stock price appreciation expected.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),
        PolicyData(
            title: NSLocalizedString("月ごと優待分散", comment: ""),
            titleEnglish: "Monthly Benefit Diversification",
            description: NSLocalizedString("毎月優待が受けられるよう権利確定月を分散して投資。年間を通じて優待を楽しめ、投資のモチベーションを維持できる。権利落ち後の下落リスクも分散できるが、優待重視で投資判断が歪む可能性もあるため注意が必要。", comment: ""),
            descriptionEnglish: "Diversify investments across record date months to receive benefits monthly. Enjoy benefits year-round maintaining investment motivation. Diversifies post-ex-date decline risk, but be cautious as benefit focus may distort investment decisions.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),
        PolicyData(
            title: NSLocalizedString("優待新設・拡充銘柄", comment: ""),
            titleEnglish: "Newly Established or Enhanced Benefits",
            description: NSLocalizedString("優待を新設または拡充した企業に投資。株主還元強化の姿勢を示し、個人投資家の注目を集めやすく株価上昇が期待できる。ただし、優待新設は一時的な株価対策の可能性もあり、本業の業績も確認すべき。", comment: ""),
            descriptionEnglish: "Invest in companies newly establishing or enhancing shareholder benefits. Shows strengthened shareholder return stance, easily attracting retail investor attention with stock price gains expected. However, new benefits may be temporary stock price measures, so verify core business performance.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),
        PolicyData(
            title: NSLocalizedString("クオカード優待", comment: ""),
            titleEnglish: "QUO Card Benefits",
            description: NSLocalizedString("使い勝手の良いクオカード優待銘柄に投資。現金同様に使えるため、優待の実用性が高く人気がある。換金性も高いため、優待利回りの計算がしやすい。ただし、優待人気により権利落ち後の下落が大きくなる傾向がある。", comment: ""),
            descriptionEnglish: "Invest in stocks offering convenient QUO card benefits. High practical value as usable like cash making them popular. High liquidity enables easy benefit yield calculation. However, benefit popularity tends to cause larger post-ex-date declines.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),
        PolicyData(
            title: NSLocalizedString("食品・外食優待", comment: ""),
            titleEnglish: "Food & Restaurant Benefits",
            description: NSLocalizedString("食品や外食の優待がある銘柄に投資。日常生活で使える優待は実用性が高く、長期保有の楽しみになる。生活費の節約にもなり、実質的なリターンを高められる。ただし、優待目当ての投資になりすぎないよう本業の評価も重要。", comment: ""),
            descriptionEnglish: "Invest in stocks with food or restaurant benefits. Benefits usable in daily life have high practical value, making long-term holding enjoyable. Saves living expenses enhancing actual returns. However, don't let benefit focus dominate; core business evaluation is important.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),
        PolicyData(
            title: NSLocalizedString("中間配当あり", comment: ""),
            titleEnglish: "Interim Dividends",
            description: NSLocalizedString("年2回配当を実施している企業に投資。年1回配当より資金効率が良く、再投資のタイミングも増える。株主還元に積極的な企業が多く、安定した配当が期待できる。ただし、配当回数よりも配当総額や継続性が重要。", comment: ""),
            descriptionEnglish: "Invest in companies paying dividends twice annually. Better capital efficiency than annual dividends with more reinvestment opportunities. Many companies are proactive on shareholder returns with stable dividends expected. However, total dividend amount and sustainability matter more than frequency.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),
        PolicyData(
            title: NSLocalizedString("配当性向上昇トレンド", comment: ""),
            titleEnglish: "Rising Payout Ratio Trend",
            description: NSLocalizedString("配当性向を継続的に引き上げている企業に投資。株主還元を強化する姿勢があり、今後も増配が期待できる。成熟企業が成長鈍化を受けて株主還元にシフトするケースが多い。ただし、配当性向が高すぎると成長投資が不足するリスクがある。", comment: ""),
            descriptionEnglish: "Invest in companies continuously raising payout ratio. Shows stance of strengthening shareholder returns with further dividend increases expected. Often mature companies shifting to shareholder returns amid growth deceleration. However, excessively high payout ratios risk insufficient growth investment.",
            category: NSLocalizedString("株主優待・配当", comment: ""),
            categoryEnglish: "Shareholder Benefits & Dividends"
        ),

        // イベントドリブン
        PolicyData(
            title: NSLocalizedString("株式分割発表", comment: ""),
            titleEnglish: "Stock Split Announcement",
            description: NSLocalizedString("株式分割を発表した企業に投資。投資単位が下がり個人投資家が買いやすくなるため、需要増加で株価上昇が期待できる。流動性向上も評価されやすい。ただし、分割後は株価が下がるため、権利落ち後の動きには注意が必要。", comment: ""),
            descriptionEnglish: "Invest in companies announcing stock splits. Lower investment units make shares more accessible to retail investors, potentially driving demand and price increases. Improved liquidity is also favorably viewed. However, be cautious of post-split price movements after ex-rights.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("自社株買い発表", comment: ""),
            titleEnglish: "Share Buyback Announcement",
            description: NSLocalizedString("自社株買いを発表した企業に投資。株式数の減少によりEPSが向上し、株主還元の姿勢を示す。株価の下支え効果もあり、経営陣の自信の表れとも取れる。ただし、成長投資を犠牲にしている場合もあるため、目的の確認が重要。", comment: ""),
            descriptionEnglish: "Invest in companies announcing share buybacks. Reduced share count improves EPS and demonstrates commitment to shareholder returns. Provides price support and signals management confidence. However, verify the purpose as it may sacrifice growth investment.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("M&A発表", comment: ""),
            titleEnglish: "M&A Announcement",
            description: NSLocalizedString("有望なM&Aを発表した企業に投資。事業拡大やシナジー効果により、企業価値向上が期待できる。補完的なM&Aは市場から評価されやすい。ただし、高値掴みや統合失敗のリスクもあり、M&Aの内容と価格の妥当性を見極めることが重要。", comment: ""),
            descriptionEnglish: "Invest in companies announcing promising M&A deals. Business expansion and synergy effects can enhance corporate value. Complementary M&A tends to be well-received by markets. However, assess deal content and price validity as overpaying and integration failure risks exist.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("好決算サプライズ", comment: ""),
            titleEnglish: "Earnings Beat Surprise",
            description: NSLocalizedString("市場予想を大幅に上回る決算を発表した企業に投資。業績の上振れは株価の再評価を招き、アナリストの目標株価引き上げにも繋がる。モメンタムが働き、短期的に大きく上昇することが多いが、材料出尽くしによる反落にも注意が必要。", comment: ""),
            descriptionEnglish: "Invest in companies reporting earnings significantly above market expectations. Upside surprises trigger stock revaluation and analyst target price increases. Momentum often drives sharp short-term gains, but beware of pullbacks after news is fully priced in.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("新製品発表", comment: ""),
            titleEnglish: "New Product Launch",
            description: NSLocalizedString("画期的な新製品を発表した企業に投資。新製品のヒットにより売上・利益の大幅増加が期待できる。市場の期待が高まり株価が上昇しやすい。ただし、実際の販売動向が期待を下回るリスクもあるため、発売後の状況確認が重要。", comment: ""),
            descriptionEnglish: "Invest in companies launching groundbreaking new products. Hit products can drive significant revenue and profit growth. Rising market expectations tend to lift stock prices. However, monitor post-launch sales performance as actual results may fall short of expectations.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("大型受注発表", comment: ""),
            titleEnglish: "Major Order Announcement",
            description: NSLocalizedString("大型受注を発表した企業に投資。将来の売上・利益が確定的になり、業績見通しが改善する。特に受注産業では株価の先行指標となる。ただし、受注から売上計上までのタイムラグや利益率も考慮すべき。", comment: ""),
            descriptionEnglish: "Invest in companies announcing major orders. Future revenue and profit become more certain, improving business outlook. Particularly serves as leading indicator for order-based industries. However, consider time lag until revenue recognition and profit margins.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("業務提携発表", comment: ""),
            titleEnglish: "Business Alliance Announcement",
            description: NSLocalizedString("有力企業との業務提携を発表した企業に投資。大手企業の信用力や販路を活用でき、事業拡大が期待できる。提携相手の評価も高まり、株価にプラス。ただし、提携の具体性や実効性を確認し、発表だけで終わらないか見極めることが重要。", comment: ""),
            descriptionEnglish: "Invest in companies announcing alliances with major firms. Can leverage partner's credibility and distribution channels for business expansion. Partner's reputation boosts stock price. However, verify alliance specifics and effectiveness to ensure it goes beyond mere announcements.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("特許取得", comment: ""),
            titleEnglish: "Patent Acquisition",
            description: NSLocalizedString("重要な特許を取得した企業に投資。技術的な優位性が確保され、独占的な事業展開が可能になる。競合参入を防げるため、高い利益率を維持できる。ただし、特許の商業化までの時間や実用性も評価する必要がある。", comment: ""),
            descriptionEnglish: "Invest in companies acquiring important patents. Secures technological advantage and enables exclusive business operations. Prevents competitor entry, maintaining high profit margins. However, assess time to commercialization and practical applicability of the patent.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("新規事業参入", comment: ""),
            titleEnglish: "New Business Entry",
            description: NSLocalizedString("成長分野への新規参入を発表した企業に投資。新たな成長機会を獲得でき、企業価値の向上が期待できる。成長市場への参入は市場から好感されやすい。ただし、参入障壁や競合状況、収益化までの道筋を確認することが重要。", comment: ""),
            descriptionEnglish: "Invest in companies announcing entry into growth sectors. Captures new growth opportunities and potential corporate value enhancement. Entry into growth markets tends to be well-received. However, verify entry barriers, competitive landscape, and path to profitability.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("経営者交代", comment: ""),
            titleEnglish: "Management Change",
            description: NSLocalizedString("有能な経営者への交代が発表された企業に投資。新経営者による改革や戦略転換で業績改善が期待できる。特に著名経営者の就任は市場から高く評価される。ただし、新経営者の手腕が発揮されるまで時間がかかることもある。", comment: ""),
            descriptionEnglish: "Invest in companies announcing capable new leadership. New management can drive reforms and strategic shifts for performance improvement. Appointment of renowned executives is highly valued by markets. However, it may take time for new leadership's capabilities to materialize.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("東証プライム昇格", comment: ""),
            titleEnglish: "TSE Prime Market Upgrade",
            description: NSLocalizedString("東証プライム市場への昇格が決まった企業に投資。企業の信用力が向上し、機関投資家の投資対象となる。インデックスファンドの買いも期待でき、株価上昇の可能性が高い。ただし、昇格前に織り込まれることも多く、タイミングが重要。", comment: ""),
            descriptionEnglish: "Invest in companies upgrading to TSE Prime Market. Enhanced corporate credibility attracts institutional investors. Index fund buying expected, increasing likelihood of price appreciation. However, often priced in before upgrade, making timing crucial.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("指数組み入れ", comment: ""),
            titleEnglish: "Index Inclusion",
            description: NSLocalizedString("主要指数への組み入れが決まった企業に投資。インデックスファンドの機械的な買いにより、需給が改善し株価が上昇しやすい。流動性も向上し、機関投資家の投資対象となる。ただし、組み入れ後は材料出尽くしとなる可能性もある。", comment: ""),
            descriptionEnglish: "Invest in companies selected for major index inclusion. Mechanical index fund buying improves supply-demand dynamics and lifts prices. Enhanced liquidity attracts institutional investors. However, may become sell-the-news event after inclusion.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("MBO発表", comment: ""),
            titleEnglish: "MBO Announcement",
            description: NSLocalizedString("マネジメント・バイアウトが発表された企業に投資。通常は市場価格にプレミアムが上乗せされた価格でのTOBとなり、短期的な利益が確定する。ただし、TOB価格が既に織り込まれている場合は、それ以上の上昇は期待しにくい。", comment: ""),
            descriptionEnglish: "Invest in companies announcing management buyouts. Typically involves tender offer at premium to market price, locking in short-term profits. However, if TOB price is already reflected, further upside is limited.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("上方修正", comment: ""),
            titleEnglish: "Earnings Revision Upward",
            description: NSLocalizedString("業績予想の上方修正を発表した企業に投資。業績が想定以上に好調であることを示し、株価の再評価が期待できる。連続上方修正の場合は特に強い。ただし、上方修正の理由が一時的要因でないか、持続性を確認することが重要。", comment: ""),
            descriptionEnglish: "Invest in companies announcing upward earnings revisions. Indicates performance exceeding expectations, triggering stock revaluation. Consecutive upward revisions particularly strong signal. However, verify whether revision drivers are temporary or sustainable.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),
        PolicyData(
            title: NSLocalizedString("子会社上場", comment: ""),
            titleEnglish: "Subsidiary IPO",
            description: NSLocalizedString("子会社のIPOを発表した親会社に投資。子会社の企業価値が顕在化し、含み益が明確になる。売却益や配当収入も期待でき、親会社の株価にプラス。ただし、優良子会社の独立は親会社の成長鈍化を示唆する場合もあるため注意が必要。", comment: ""),
            descriptionEnglish: "Invest in parent companies announcing subsidiary IPOs. Subsidiary's corporate value becomes explicit, clarifying unrealized gains. Expected sale proceeds and dividend income boost parent stock. However, spinning off quality subsidiaries may signal parent's growth deceleration.",
            category: NSLocalizedString("イベントドリブン", comment: ""),
            categoryEnglish: "Event-Driven"
        ),

        // セクター別戦略
        PolicyData(
            title: NSLocalizedString("金融相場で景気敏感株", comment: ""),
            titleEnglish: "Cyclicals in Easy Money Phase",
            description: NSLocalizedString("金利低下局面で景気敏感株に投資。金融緩和により景気回復への期待が高まり、景気敏感株が先行して上昇しやすい。金融政策転換の初期段階で大きなリターンが期待できる。ただし、実体経済の回復が伴わない場合は失速するリスクもある。", comment: ""),
            descriptionEnglish: "Invest in cyclical stocks during interest rate decline. Monetary easing raises economic recovery expectations, with cyclicals leading the advance. Early stage of monetary policy shift offers significant return potential. However, risk of stalling if real economy doesn't follow.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("業績相場で内需株", comment: ""),
            titleEnglish: "Domestic Demand in Earnings Phase",
            description: NSLocalizedString("景気回復が本格化した局面で内需関連株に投資。企業業績が実際に改善し、消費が活発化する段階で内需株が強い。実需に裏打ちされた上昇のため持続性が高い。ただし、景気のピークアウトには注意が必要。", comment: ""),
            descriptionEnglish: "Invest in domestic demand stocks during full economic recovery. Corporate earnings actually improve and consumption strengthens, favoring domestic stocks. Backed by real demand, gains are more sustainable. However, watch for economic peak.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("逆金融相場でディフェンシブ", comment: ""),
            titleEnglish: "Defensives in Tightening Phase",
            description: NSLocalizedString("金利上昇局面でディフェンシブ株に投資。金融引き締めにより景気減速懸念が高まる中、景気に左右されにくい医薬品・食品・通信などが選好される。相対的に安定したパフォーマンスが期待できるが、大きなリターンは望みにくい。", comment: ""),
            descriptionEnglish: "Invest in defensive stocks during interest rate rise. As monetary tightening raises slowdown concerns, economic-resistant sectors like pharma, food, and telecom are preferred. Relatively stable performance expected, but large returns unlikely.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("逆業績相場で現金確保", comment: ""),
            titleEnglish: "Cash in Recession Phase",
            description: NSLocalizedString("景気後退局面で現金比率を高める戦略。企業業績の悪化と株価下落が続く局面では、無理に投資せず現金を保持する。次の買い場を待つことで、底値で仕込む機会を逃さない。タイミングの見極めが難しい。", comment: ""),
            descriptionEnglish: "Strategy to increase cash holdings during recession. When corporate earnings deteriorate and prices keep falling, hold cash rather than forcing investments. Waiting for next buying opportunity ensures bottom entry. However, timing is challenging.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("円安で輸出株", comment: ""),
            titleEnglish: "Exporters in Weak Yen",
            description: NSLocalizedString("円安局面で輸出関連株に投資。為替換算益により業績が改善し、国際競争力も高まる。自動車・電機・精密機器などの輸出企業が恩恵を受ける。ただし、円安が進みすぎると原材料コスト上昇のデメリットも出てくる。", comment: ""),
            descriptionEnglish: "Invest in export-related stocks during yen weakness. Currency translation gains improve earnings and boost international competitiveness. Auto, electronics, and precision equipment exporters benefit. However, excessive yen weakness raises raw material costs.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("円高でインバウンド", comment: ""),
            titleEnglish: "Domestic Demand in Strong Yen",
            description: NSLocalizedString("円高局面で内需・インバウンド関連株に投資。円高は輸入コスト低下のメリットがあり、国内消費関連や小売が有利。ただし、インバウンド需要は円高時に減少するため、純粋な内需株を選ぶべき。", comment: ""),
            descriptionEnglish: "Invest in domestic demand stocks during yen strength. Strong yen reduces import costs, favoring domestic consumption and retail. However, inbound demand declines during yen strength, so focus on pure domestic stocks.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("原油高で商社株", comment: ""),
            titleEnglish: "Trading Houses in High Oil Prices",
            description: NSLocalizedString("原油価格上昇時に資源権益を持つ総合商社株に投資。資源価格上昇により資源部門の利益が大幅に増加する。配当増額も期待でき、株価上昇と配当の両方が狙える。ただし、資源価格の変動リスクは高い。", comment: ""),
            descriptionEnglish: "Invest in trading houses with resource interests during oil price rises. Rising resource prices significantly boost resource division profits. Dividend increases expected, targeting both price appreciation and dividends. However, commodity price volatility risk is high.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("インフレ時に素材株", comment: ""),
            titleEnglish: "Materials in Inflation",
            description: NSLocalizedString("インフレ局面で素材・資源株に投資。商品価格の上昇により素材メーカーの収益性が向上する。価格転嫁がしやすく、インフレヘッジとしても機能する。ただし、需要減による商品価格下落リスクもある。", comment: ""),
            descriptionEnglish: "Invest in materials and resource stocks during inflation. Rising commodity prices improve materials manufacturers' profitability. Easy price pass-through and functions as inflation hedge. However, demand decline may drive commodity prices down.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("デフレ時に小売株", comment: ""),
            titleEnglish: "Retail in Deflation",
            description: NSLocalizedString("デフレ局面で小売・サービス株に投資。仕入れコストが下がり、利益率が改善する。消費者の購買力が相対的に高まり、低価格志向の小売が強い。ただし、デフレ長期化は消費全体を冷やすリスクもある。", comment: ""),
            descriptionEnglish: "Invest in retail and service stocks during deflation. Procurement costs fall, improving profit margins. Consumer purchasing power relatively rises, strengthening low-price retailers. However, prolonged deflation risks cooling overall consumption.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("半導体サイクル", comment: ""),
            titleEnglish: "Semiconductor Cycle",
            description: NSLocalizedString("半導体サイクルの上昇局面で関連株に投資。シリコンサイクルは3-4年周期で上昇・下降を繰り返す。在庫調整が終わり需要が回復する初期段階で投資すると大きなリターンが期待できる。ただし、サイクルの読み違えリスクは高い。", comment: ""),
            descriptionEnglish: "Invest in semiconductor stocks during cycle upswing. Silicon cycle repeats 3-4 year up-down patterns. Investing in early recovery stage after inventory adjustment offers significant returns. However, cycle misjudgment risk is high.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("建設・不動産サイクル", comment: ""),
            titleEnglish: "Construction & Real Estate Cycle",
            description: NSLocalizedString("建設サイクルの上昇局面で関連株に投資。大型開発プロジェクトやインフラ投資により、建設・不動産セクターが活況となる。受注残の積み上がりが将来の業績を保証する。ただし、サイクルのピークを見極めることが難しい。", comment: ""),
            descriptionEnglish: "Invest in construction stocks during cycle upswing. Large development projects and infrastructure investment energize construction and real estate sectors. Order backlog buildup guarantees future earnings. However, identifying cycle peak is difficult.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("医薬品のディフェンシブ性", comment: ""),
            titleEnglish: "Pharma Defensive Quality",
            description: NSLocalizedString("不況時でも需要が安定している医薬品株に投資。医療需要は景気に左右されず、安定した業績が期待できる。配当も安定しており、ポートフォリオの守りとして機能する。ただし、成長性は限定的で株価の大幅上昇は期待しにくい。", comment: ""),
            descriptionEnglish: "Invest in pharmaceutical stocks with stable demand even during recessions. Medical demand is economic-resistant with stable earnings expected. Dividends also stable, functioning as portfolio defense. However, growth limited and significant price appreciation unlikely.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("通信株の安定配当", comment: ""),
            titleEnglish: "Telecom Stable Dividends",
            description: NSLocalizedString("安定した高配当が期待できる通信株に投資。通信インフラは景気に関係なく需要があり、安定したキャッシュフローを生む。配当利回りが高く、長期保有に適している。ただし、設備投資負担や競争激化のリスクもある。", comment: ""),
            descriptionEnglish: "Invest in telecom stocks offering stable high dividends. Telecom infrastructure has economic-independent demand, generating stable cash flow. High dividend yield suitable for long-term holding. However, capex burden and intensifying competition risks exist.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("食品株の安定性", comment: ""),
            titleEnglish: "Food Stock Stability",
            description: NSLocalizedString("景気に左右されにくい食品株に投資。生活必需品のため需要が安定しており、不況時でも業績が崩れにくい。ディフェンシブ銘柄として市場変動時の逃避先となる。ただし、成長性は低く、株価の大幅上昇は期待しにくい。", comment: ""),
            descriptionEnglish: "Invest in food stocks resistant to economic cycles. As daily necessities, demand is stable and earnings resilient even during recessions. Serves as safe haven during market volatility as defensive stocks. However, growth limited and significant price appreciation unlikely.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),
        PolicyData(
            title: NSLocalizedString("電力・ガスの公共株", comment: ""),
            titleEnglish: "Utility Stocks (Power & Gas)",
            description: NSLocalizedString("安定した公共株(電力・ガス)に投資。独占的な事業モデルで安定した収益があり、高配当が期待できる。リスク許容度が低い投資家に適している。ただし、規制や政策変更のリスクがあり、成長性は限定的。", comment: ""),
            descriptionEnglish: "Invest in stable utility stocks (power and gas). Monopolistic business model provides stable earnings with high dividends expected. Suitable for low-risk-tolerance investors. However, regulatory and policy change risks exist with limited growth potential.",
            category: NSLocalizedString("セクター戦略", comment: ""),
            categoryEnglish: "Sector Strategy"
        ),

        // モメンタム投資
        PolicyData(
            title: NSLocalizedString("52週高値更新", comment: ""),
            titleEnglish: "52-Week High Breakout",
            description: NSLocalizedString("52週高値を更新した銘柄に投資。高値更新は強いモメンタムを示し、さらなる上昇が期待できる。抵抗線を突破したことで上値が軽くなる。ただし、高値圏での買いとなるため、反落リスクも高く、損切りラインの設定が重要。", comment: ""),
            descriptionEnglish: "Invest in stocks making new 52-week highs. High breakouts signal strong momentum with further gains expected. Breaking resistance levels lightens overhead supply. However, buying at highs carries pullback risk, making stop-loss placement critical.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),
        PolicyData(
            title: NSLocalizedString("3日連続陽線", comment: ""),
            titleEnglish: "Three Consecutive Up Days",
            description: NSLocalizedString("3日連続で陽線をつけた銘柄に投資。連続陽線は買い圧力の強さを示し、短期的なモメンタムがある。トレンド初期段階で買えれば大きな利益が期待できる。ただし、上昇が過熱している可能性もあり、調整入りに注意が必要。", comment: ""),
            descriptionEnglish: "Invest in stocks with three consecutive up days. Consecutive gains indicate strong buying pressure and short-term momentum. Catching early trend stage offers significant profit potential. However, watch for overheating and potential correction.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),
        PolicyData(
            title: NSLocalizedString("出来高急増銘柄", comment: ""),
            titleEnglish: "Volume Surge Stocks",
            description: NSLocalizedString("平均出来高の3倍以上になった銘柄に投資。出来高急増は新たな材料や注目の高まりを示し、大きな値動きの前兆となる。資金流入が続けば大幅上昇が期待できる。ただし、悪材料での出来高増加もあるため、材料の確認が必須。", comment: ""),
            descriptionEnglish: "Invest in stocks with volume 3x+ above average. Volume surges indicate new catalysts or rising interest, signaling major price moves ahead. Continued capital inflow can drive significant appreciation. However, verify catalyst as volume may spike on bad news.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),
        PolicyData(
            title: NSLocalizedString("ストップ高銘柄の翌日買い", comment: ""),
            titleEnglish: "Next-Day Buy After Limit Up",
            description: NSLocalizedString("ストップ高をつけた銘柄の翌日に買い。強い買い圧力が続けば連続ストップ高となる可能性がある。モメンタムが継続すれば短期間で大きな利益が狙える。ただし、材料出尽くしで急落するリスクも高く、ハイリスク・ハイリターン。", comment: ""),
            descriptionEnglish: "Buy stocks the day after hitting limit up. Persistent buying pressure may trigger consecutive limit ups. Sustained momentum can yield large short-term profits. However, high risk of sharp decline after news exhaustion, making this high-risk high-reward.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),
        PolicyData(
            title: NSLocalizedString("相対力指数上位", comment: ""),
            titleEnglish: "High Relative Strength",
            description: NSLocalizedString("市場平均に対する相対力指数が高い銘柄に投資。市場全体より強いパフォーマンスを示しており、資金が集中している。相対的な強さが続けば、さらなるアウトパフォームが期待できる。ただし、過熱感がある場合は調整リスクに注意。", comment: ""),
            descriptionEnglish: "Invest in stocks with high relative strength versus market. Outperforming overall market indicates concentrated capital flow. Continued relative strength suggests further outperformance ahead. However, watch correction risk if overheated.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),
        PolicyData(
            title: NSLocalizedString("騰落率ランキング上位", comment: ""),
            titleEnglish: "Top Gainers Ranking",
            description: NSLocalizedString("騰落率ランキングの上位銘柄に投資。市場で最も注目され、資金が集まっている銘柄。モメンタムが継続すれば短期的に大きなリターンが期待できる。ただし、既に上昇しきっている可能性もあり、高値掴みのリスクが高い。", comment: ""),
            descriptionEnglish: "Invest in top-ranked gainers. Most watched stocks attracting capital concentration. Continued momentum can deliver significant short-term returns. However, may already be fully extended, creating high risk of buying tops.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),
        PolicyData(
            title: NSLocalizedString("値上がり率上位常連", comment: ""),
            titleEnglish: "Frequent Top Gainer",
            description: NSLocalizedString("頻繁に値上がり率上位に入る銘柄に投資。継続的に市場の注目を集めており、強い上昇トレンドにある。材料が豊富で投資家の関心が高い証拠。ただし、過度な期待で割高になっている可能性もあるため、バリュエーションの確認が必要。", comment: ""),
            descriptionEnglish: "Invest in stocks frequently appearing in top gainers. Consistently attracting market attention with strong uptrend. Abundant catalysts and high investor interest evident. However, verify valuation as excessive expectations may cause overvaluation.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),
        PolicyData(
            title: NSLocalizedString("材料株の順張り", comment: ""),
            titleEnglish: "Catalyst Momentum Play",
            description: NSLocalizedString("好材料が出て上昇している銘柄に順張りで投資。材料の評価が市場で進むにつれ、さらに上昇する可能性がある。モメンタムに乗ることで短期的な利益を狙える。ただし、材料織り込み後は反落しやすく、出口戦略が重要。", comment: ""),
            descriptionEnglish: "Chase stocks rising on positive catalysts. As market digests news, further gains possible. Riding momentum targets short-term profits. However, pullbacks likely after news fully priced in, making exit strategy crucial.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),
        PolicyData(
            title: NSLocalizedString("ブレイクアウト", comment: ""),
            titleEnglish: "Breakout Trading",
            description: NSLocalizedString("レンジ相場を上方向にブレイクした銘柄に投資。保ち合い放れは大きなトレンド発生の合図となる。溜まっていたエネルギーが解放され、大幅上昇が期待できる。ただし、ダマシのブレイクもあるため、出来高の確認が重要。", comment: ""),
            descriptionEnglish: "Invest in stocks breaking out above trading ranges. Range breakouts signal major trend initiation. Pent-up energy release can drive significant appreciation. However, false breakouts occur, making volume confirmation essential.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),
        PolicyData(
            title: NSLocalizedString("トレンドフォロー", comment: ""),
            titleEnglish: "Trend Following",
            description: NSLocalizedString("明確な上昇トレンドに乗る戦略。トレンドは継続する傾向があり、押し目で買い増すことで利益を伸ばせる。順張りの基本戦略で、モメンタム投資の王道。ただし、トレンド転換の見極めが難しく、反転時の損失リスクがある。", comment: ""),
            descriptionEnglish: "Strategy to ride clear uptrends. Trends tend to persist, with pullback buying maximizing gains. Core momentum strategy and fundamental trend approach. However, identifying trend reversals is difficult with loss risk at turning points.",
            category: NSLocalizedString("モメンタム", comment: ""),
            categoryEnglish: "Momentum"
        ),

        // 逆張り投資
        PolicyData(
            title: NSLocalizedString("急落後のリバウンド", comment: ""),
            titleEnglish: "Rebound After Sharp Decline",
            description: NSLocalizedString("急落後のリバウンドを狙って投資。過度な売り込みからの反発は大きくなりやすく、短期的な利益を狙える。売られすぎの状態は統計的に反発しやすい。ただし、下落トレンドの途中で買ってしまうリスクもあり、ナンピンにならないよう注意が必要。", comment: ""),
            descriptionEnglish: "Invest targeting rebounds after sharp declines. Bounces from excessive selling tend to be strong, offering short-term profit potential. Oversold conditions statistically favor rebounds. However, risk of buying mid-downtrend exists, so avoid averaging down.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),
        PolicyData(
            title: NSLocalizedString("暴落時の買い", comment: ""),
            titleEnglish: "Buying During Market Crash",
            description: NSLocalizedString("市場全体の暴落時に優良株を割安に買う戦略。パニック売りにより優良株も巻き込まれて下落するため、長期的には絶好の買い場となる。「他人が恐怖の時に貪欲に」の格言通り。ただし、底を見極めることは非常に難しく、さらなる下落リスクもある。", comment: ""),
            descriptionEnglish: "Strategy to buy quality stocks cheaply during market crashes. Panic selling drags down quality stocks, creating excellent long-term entry points. 'Be greedy when others are fearful' as the saying goes. However, identifying bottoms is extremely difficult with further decline risk.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),
        PolicyData(
            title: NSLocalizedString("悪材料出尽くし", comment: ""),
            titleEnglish: "Bad News Exhaustion",
            description: NSLocalizedString("悪材料が出尽くしたと判断したら買い。最後の悪材料が出た後は、悪いニュースがなくなり反発しやすい。市場心理の転換点を捉えられれば大きなリターンが期待できる。ただし、出尽くしの判断は主観的で、さらなる悪材料が出るリスクもある。", comment: ""),
            descriptionEnglish: "Buy when judging bad news exhausted. After final negative catalyst, absence of bad news facilitates rebounds. Capturing sentiment inflection point can yield significant returns. However, exhaustion assessment is subjective with risk of additional bad news.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),
        PolicyData(
            title: NSLocalizedString("下方修正後の反発", comment: ""),
            titleEnglish: "Bounce After Downward Revision",
            description: NSLocalizedString("下方修正後の売られすぎからの反発を狙う。業績下方修正で大きく売られた後は、悲観が行き過ぎて割安になることがある。市場の過剰反応を利用できれば、リバウンドで利益を得られる。ただし、業績悪化が続く場合はさらに下落するリスクがある。", comment: ""),
            descriptionEnglish: "Target bounce from overselling after downward revisions. Heavy selling following earnings cuts can create excessive pessimism and undervaluation. Exploiting market overreaction can generate rebound profits. However, continued deterioration risks further declines.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),
        PolicyData(
            title: NSLocalizedString("セクターローテーション逆張り", comment: ""),
            titleEnglish: "Contrarian Sector Rotation",
            description: NSLocalizedString("不人気セクターが人気化するタイミングで買い。景気サイクルに応じてセクターの人気は移り変わる。不人気な時に仕込み、人気化した時に売ることで大きなリターンが狙える。ただし、セクターローテーションのタイミングを読むことは難しい。", comment: ""),
            descriptionEnglish: "Buy unpopular sectors before they gain favor. Sector popularity shifts with economic cycles. Accumulating during unpopularity and selling during popularity targets large returns. However, timing sector rotation is challenging.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),
        PolicyData(
            title: NSLocalizedString("信用倍率10倍以上", comment: ""),
            titleEnglish: "Margin Ratio Above 10x",
            description: NSLocalizedString("高い信用倍率(買い残÷売り残)からの踏み上げを狙う。信用買いが積み上がった状態で上昇すると、損切りの買い戻しが連鎖して急騰する。ショートスクイーズにより短期間で大きく上昇する可能性がある。ただし、買い残が多いほど将来の売り圧力も大きい。", comment: ""),
            descriptionEnglish: "Target short squeeze from high margin ratio (long/short interest). Rising prices with heavy margin buying triggers cascading stop-loss covering and surges. Short squeeze can drive rapid significant gains. However, high long interest means future selling pressure.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),
        PolicyData(
            title: NSLocalizedString("オーバーシュート", comment: ""),
            titleEnglish: "Overshooting Reversal",
            description: NSLocalizedString("行き過ぎた下落からの反発を狙う。市場の過剰反応により、本来の価値以上に下落した銘柄を買う。平均回帰の原理により、いずれ適正水準に戻ることが期待できる。ただし、下落に正当な理由がある場合は反発しないこともある。", comment: ""),
            descriptionEnglish: "Target rebounds from excessive declines. Buy stocks oversold beyond intrinsic value due to market overreaction. Mean reversion principle suggests eventual return to fair levels. However, justified declines may not rebound.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),
        PolicyData(
            title: NSLocalizedString("ダブルボトム", comment: ""),
            titleEnglish: "Double Bottom Pattern",
            description: NSLocalizedString("二番底を形成した後の反発を狙う。同じ価格帯で2度底をつけることで、強力なサポートラインが確認できる。底打ちのパターンとして信頼性が高く、反転上昇が期待できる。ただし、パターン完成前に買うと、さらなる下落に巻き込まれるリスクがある。", comment: ""),
            descriptionEnglish: "Target bounce after double bottom formation. Testing same price level twice confirms strong support. Highly reliable bottoming pattern with reversal upside expected. However, buying before pattern completion risks further decline.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),
        PolicyData(
            title: NSLocalizedString("VIX高騰時の買い", comment: ""),
            titleEnglish: "Buying on VIX Spike",
            description: NSLocalizedString("恐怖指数(VIX)が高騰した時に優良株を買う。VIX高騰は市場の極度な不安を示し、歴史的に見て絶好の買い場となることが多い。パニック時の逆張りで大きなリターンが期待できる。ただし、恐怖が継続する場合はさらに下落するリスクもある。", comment: ""),
            descriptionEnglish: "Buy quality stocks when VIX (fear index) spikes. VIX surges indicate extreme market anxiety, historically marking excellent buying opportunities. Contrarian panic buying can yield substantial returns. However, sustained fear may drive further declines.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),
        PolicyData(
            title: NSLocalizedString("信用残高の整理完了", comment: ""),
            titleEnglish: "Margin Balance Cleanup",
            description: NSLocalizedString("売り残や買い残が整理された後に投資。過剰な信用残が解消されると、需給が改善し株価が動きやすくなる。将来的な売り圧力や買い圧力が減るため、トレンド転換のきっかけとなりやすい。ただし、整理完了のタイミングを見極めることは難しい。", comment: ""),
            descriptionEnglish: "Invest after margin balances (short/long interest) are cleared. Resolving excessive margin positions improves supply-demand and price mobility. Reduced future selling/buying pressure often triggers trend reversals. However, identifying cleanup completion timing is difficult.",
            category: NSLocalizedString("逆張り", comment: ""),
            categoryEnglish: "Contrarian"
        ),

        // スイングトレード
        PolicyData(
            title: NSLocalizedString("週足ゴールデンクロス", comment: ""),
            titleEnglish: "Weekly Golden Cross",
            description: NSLocalizedString("週足でゴールデンクロスした銘柄に投資。日足より長い時間軸でのシグナルのため、トレンドが持続しやすい。数週間から数ヶ月の中期トレンドに乗れる可能性が高い。ただし、シグナル発生が遅れるため、既に上昇している場合が多い。", comment: ""),
            descriptionEnglish: "Invest in stocks with weekly golden cross. Longer timeframe signals suggest more sustainable trends. High probability of catching multi-week to multi-month intermediate trends. However, signal lag means stocks often already advanced.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),
        PolicyData(
            title: NSLocalizedString("3-5日保有", comment: ""),
            titleEnglish: "3-5 Day Holding",
            description: NSLocalizedString("3-5日の短期保有で小さな利益を積み重ねる戦略。短期的なトレンドや材料に乗って利益を確定する。回転を速めることで資金効率を高められる。ただし、取引回数が増えるため、手数料負担や判断ミスのリスクも高まる。", comment: ""),
            descriptionEnglish: "Strategy to accumulate small profits via 3-5 day holding. Ride short-term trends and catalysts to lock in gains. Faster turnover improves capital efficiency. However, increased trades raise commission costs and decision error risks.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),
        PolicyData(
            title: NSLocalizedString("窓開け順張り", comment: ""),
            titleEnglish: "Gap-Up Momentum",
            description: NSLocalizedString("上窓(ギャップアップ)を開けた銘柄に順張りで投資。強い買い材料により窓を開けて始まり、モメンタムが継続すればさらに上昇する。窓開けは市場の強い関心を示す。ただし、窓埋めに向かうリスクもあるため、材料の強さを確認すべき。", comment: ""),
            descriptionEnglish: "Chase stocks gapping up on momentum. Strong catalysts create gaps with continued momentum driving further gains. Gaps signal intense market interest. However, gap-fill risk exists, so verify catalyst strength.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),
        PolicyData(
            title: NSLocalizedString("金曜日買い月曜日売り", comment: ""),
            titleEnglish: "Friday Buy Monday Sell",
            description: NSLocalizedString("週末に買って週明けに売る短期戦略。週末の海外市場の好材料を織り込んで月曜日に上昇することがある。統計的に一定の優位性があるとされる。ただし、週末の悪材料リスクもあり、必ず機能するわけではない。", comment: ""),
            descriptionEnglish: "Short-term strategy buying Friday and selling Monday. Monday gains may reflect weekend overseas market positives. Statistical edge reportedly exists. However, weekend bad news risk means not always effective.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),
        PolicyData(
            title: NSLocalizedString("決算前売り決算後買い", comment: ""),
            titleEnglish: "Sell Before Earnings Buy After",
            description: NSLocalizedString("決算発表前にポジションを解消し、発表後に買い戻す戦略。決算ギャンブルを避けることで、予想外の悪決算による損失を防げる。決算通過後に安心して再エントリーできる。ただし、好決算の機会を逃すリスクもある。", comment: ""),
            descriptionEnglish: "Strategy to close positions before earnings and rebuy after. Avoiding earnings gamble prevents unexpected negative surprise losses. Safe re-entry after results clear. However, misses positive earnings opportunities.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),
        PolicyData(
            title: NSLocalizedString("朝高後押し目買い", comment: ""),
            titleEnglish: "Buy Dip After Morning High",
            description: NSLocalizedString("寄り付きで高く始まり、その後押し目をつけたら買う戦略。朝の買いエネルギーを確認した後、押し目で有利な価格で買える。その後の再上昇で利益を狙う。ただし、押し目が深くなりすぎてトレンドが崩れるリスクもある。", comment: ""),
            descriptionEnglish: "Strategy to buy pullbacks after strong opening. After confirming morning buying energy, pullbacks offer better entry prices. Target profits from subsequent bounce. However, excessive pullback depth risks trend breakdown.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),
        PolicyData(
            title: NSLocalizedString("引け成行買い", comment: ""),
            titleEnglish: "Market Buy at Close",
            description: NSLocalizedString("引けで成行買いし、翌日以降の上昇を狙う戦略。引け間際の動きで翌日の方向性を予測できることがある。夜間のニュースや海外市場の好材料を先取りできる可能性がある。ただし、翌日ギャップダウンするリスクもある。", comment: ""),
            descriptionEnglish: "Strategy to market buy at close targeting next-day gains. Closing price action may predict next-day direction. Can potentially front-run overnight news or overseas market positives. However, next-day gap-down risk exists.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),
        PolicyData(
            title: NSLocalizedString("ギャップアップ", comment: ""),
            titleEnglish: "Gap-Up Follow",
            description: NSLocalizedString("ギャップアップで始まった銘柄の継続上昇を狙う。強い材料により窓を開けて始まり、買いモメンタムが続けばさらに上昇する。初動で乗ることで大きな利益が期待できる。ただし、窓埋めや材料出尽くしのリスクもある。", comment: ""),
            descriptionEnglish: "Target continuation after gap-up opening. Strong catalysts create gaps with sustained buying momentum driving further gains. Catching initial move offers significant profit potential. However, gap-fill and news exhaustion risks exist.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),
        PolicyData(
            title: NSLocalizedString("5%利確ルール", comment: ""),
            titleEnglish: "5% Profit-Taking Rule",
            description: NSLocalizedString("5%の利益で確実に利確する短期戦略。小さな利益を積み重ねることで勝率を高められる。欲張らず堅実に利益を確定していく手法。ただし、大きなトレンドに乗り損ねることもあり、利益の伸ばしどころを逃す可能性がある。", comment: ""),
            descriptionEnglish: "Short-term strategy to reliably take profits at 5%. Accumulating small wins improves win rate. Disciplined profit-taking without greed. However, may miss major trends and profit extension opportunities.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),
        PolicyData(
            title: NSLocalizedString("板読み順張り", comment: ""),
            titleEnglish: "Order Book Momentum",
            description: NSLocalizedString("板情報から強い買い需要を確認して順張りする。大口の買い注文や厚い買い板から、上昇の可能性を予測できる。需給の強さを直接確認できるため、精度が高い。ただし、見せ板などのダマシもあるため、経験とスキルが必要。", comment: ""),
            descriptionEnglish: "Chase momentum after confirming strong demand from order book. Large buy orders and thick bid stacks predict upside potential. Direct supply-demand confirmation offers high accuracy. However, spoofing and fake orders exist, requiring experience and skill.",
            category: NSLocalizedString("スイングトレード", comment: ""),
            categoryEnglish: "Swing Trading"
        ),

        // 長期投資
        PolicyData(
            title: NSLocalizedString("10年保有前提", comment: ""),
            titleEnglish: "10-Year Hold Assumption",
            description: NSLocalizedString("10年以上保有する前提で優良株に投資。短期的な変動を気にせず、企業の本質的価値の成長に投資できる。複利効果も最大化され、税制面でも有利。ただし、事業環境の変化に対応できず、時代遅れの企業を持ち続けるリスクもある。", comment: ""),
            descriptionEnglish: "Invest in quality stocks assuming 10+ year holding. Ignore short-term volatility to invest in intrinsic value growth. Maximizes compounding and tax advantages. However, risk of holding outdated companies unable to adapt to business environment changes.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),
        PolicyData(
            title: NSLocalizedString("複利効果狙い", comment: ""),
            titleEnglish: "Compounding Effect Target",
            description: NSLocalizedString("配当を再投資することで複利効果を最大化する戦略。時間の経過とともに雪だるま式に資産が増える。長期的には単利と複利で大きな差が生まれる。ただし、株価下落局面では配当再投資により損失が拡大するリスクもある。", comment: ""),
            descriptionEnglish: "Strategy to maximize compounding by reinvesting dividends. Assets snowball over time. Long-term difference between simple and compound interest is substantial. However, dividend reinvestment during price declines risks magnifying losses.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),
        PolicyData(
            title: NSLocalizedString("ブランド力企業", comment: ""),
            titleEnglish: "Strong Brand Companies",
            description: NSLocalizedString("強いブランド力を持つ企業に長期投資。ブランドは簡単に真似できない競争優位性であり、高い利益率を維持できる。消費者の信頼があり、長期的な成長が期待できる。ただし、ブランド毀損リスクには注意が必要。", comment: ""),
            descriptionEnglish: "Long-term invest in companies with strong brands. Brands are difficult-to-replicate competitive advantages maintaining high margins. Consumer trust enables long-term growth expectations. However, beware brand damage risks.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),
        PolicyData(
            title: NSLocalizedString("参入障壁の高い企業", comment: ""),
            titleEnglish: "High Barrier to Entry Companies",
            description: NSLocalizedString("競合が参入しにくい高い参入障壁を持つ企業に投資。規制、特許、ネットワーク効果などにより、競争優位性が持続する。長期的に安定した収益が期待できる。ただし、技術革新により参入障壁が崩れるリスクもある。", comment: ""),
            descriptionEnglish: "Invest in companies with high entry barriers preventing competitor entry. Regulations, patents, and network effects sustain competitive advantages. Long-term stable earnings expected. However, technological innovation may erode barriers.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),
        PolicyData(
            title: NSLocalizedString("人口動態に沿った投資", comment: ""),
            titleEnglish: "Demographic Trend Investment",
            description: NSLocalizedString("人口動態の変化を先読みした投資。高齢化、少子化、都市化などの長期トレンドに乗ることで、確実な需要増加が見込める。人口動態は予測しやすく、確度の高い投資ができる。ただし、トレンドの変化は緩やかで、短期的なリターンは期待しにくい。", comment: ""),
            descriptionEnglish: "Investment anticipating demographic changes. Riding long-term trends like aging, declining birthrates, and urbanization offers reliable demand growth. Demographics are predictable, enabling high-confidence investments. However, gradual trend changes limit short-term returns.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),
        PolicyData(
            title: NSLocalizedString("社会インフラ企業", comment: ""),
            titleEnglish: "Social Infrastructure Companies",
            description: NSLocalizedString("電力、ガス、水道など社会に不可欠なインフラを提供する企業に投資。需要が安定しており、景気に左右されにくい。長期的な収益の安定性が高い。ただし、規制産業のため、成長性は限定的で政策リスクもある。", comment: ""),
            descriptionEnglish: "Invest in companies providing essential infrastructure like power, gas, and water. Stable demand resistant to economic cycles. High long-term earnings stability. However, as regulated industries, growth limited and policy risks exist.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),
        PolicyData(
            title: NSLocalizedString("グローバルニッチ企業", comment: ""),
            titleEnglish: "Global Niche Leaders",
            description: NSLocalizedString("ニッチ分野で世界トップシェアを持つ企業に投資。特定分野での圧倒的な技術力や市場支配力があり、高い利益率を実現できる。競合が少なく、安定した成長が期待できる。ただし、市場規模が小さいため、大きな成長は望みにくい。", comment: ""),
            descriptionEnglish: "Invest in companies holding global top share in niche fields. Overwhelming technical prowess and market dominance in specific areas achieve high margins. Limited competition enables stable growth. However, small market size constrains major growth potential.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),
        PolicyData(
            title: NSLocalizedString("経営理念共感投資", comment: ""),
            titleEnglish: "Mission-Aligned Investment",
            description: NSLocalizedString("経営理念やビジョンに共感できる企業に長期投資。理念に共感することで、株価変動に動じず長期保有できる。ESGや社会貢献を重視する投資家に向いている。ただし、理念だけでは業績は保証されないため、財務分析も必要。", comment: ""),
            descriptionEnglish: "Long-term invest in companies whose mission and vision resonate personally. Mission alignment enables holding through price volatility. Suits investors prioritizing ESG and social contribution. However, mission alone doesn't guarantee performance, requiring financial analysis too.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),
        PolicyData(
            title: NSLocalizedString("ESG優良企業", comment: ""),
            titleEnglish: "ESG Excellence Companies",
            description: NSLocalizedString("環境・社会・ガバナンスの評価が高い企業に長期投資。ESG重視の経営は長期的な企業価値向上に繋がる。機関投資家の資金流入も期待でき、株価の安定性が高い。ただし、短期的にはESGコストが利益を圧迫することもある。", comment: ""),
            descriptionEnglish: "Long-term invest in companies with high environmental, social, and governance ratings. ESG-focused management enhances long-term corporate value. Institutional capital inflows expected with high price stability. However, ESG costs may short-term pressure profits.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),
        PolicyData(
            title: NSLocalizedString("配当再投資プラン", comment: ""),
            titleEnglish: "Dividend Reinvestment Plan",
            description: NSLocalizedString("配当を自動的に再投資するプランを活用する。手間なく複利効果を享受でき、ドルコスト平均法の効果も得られる。長期的な資産形成に最適。ただし、株価下落局面では再投資により損失が拡大するリスクもある。", comment: ""),
            descriptionEnglish: "Utilize plans automatically reinvesting dividends. Effortlessly enjoy compounding and dollar-cost averaging benefits. Optimal for long-term wealth building. However, reinvestment during price declines risks magnifying losses.",
            category: NSLocalizedString("長期投資", comment: ""),
            categoryEnglish: "Long-Term Investment"
        ),

        // 小型株戦略
        PolicyData(
            title: NSLocalizedString("時価総額100億円以下", comment: ""),
            titleEnglish: "Market Cap Under 10B Yen",
            description: NSLocalizedString("時価総額100億円以下の小型株に投資。市場の注目が低く割安に放置されていることが多い。成長すれば数倍になる可能性があり、大きなリターンが期待できる。ただし、流動性が低く売買が難しい場合があり、業績の不安定性も高い。", comment: ""),
            descriptionEnglish: "Invest in small-cap stocks under 10 billion yen market cap. Often overlooked and undervalued by markets. Growth potential offers multi-bagger returns. However, low liquidity complicates trading and earnings volatility is high.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("地方優良企業", comment: ""),
            titleEnglish: "Regional Quality Companies",
            description: NSLocalizedString("地方に本社がある優良中小企業に投資。都市部の企業より注目度が低く、割安に放置されやすい。地域に根ざした堅実な経営をしている企業が多い。ただし、情報収集が難しく、成長性は限定的な場合もある。", comment: ""),
            descriptionEnglish: "Invest in quality small-to-mid companies headquartered regionally. Less attention than urban companies creates undervaluation. Many demonstrate prudent, community-rooted management. However, information gathering is challenging and growth may be limited.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("オーナー企業", comment: ""),
            titleEnglish: "Owner-Operated Companies",
            description: NSLocalizedString("創業者やオーナーが経営する企業に投資。経営者の強いコミットメントがあり、株主利益を重視する傾向がある。機動的な意思決定ができ、成長スピードが速い。ただし、ワンマン経営のリスクや後継者問題もある。", comment: ""),
            descriptionEnglish: "Invest in founder or owner-managed companies. Strong management commitment typically prioritizes shareholder interests. Agile decision-making enables rapid growth. However, autocratic leadership risks and succession issues exist.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("ニッチトップ企業", comment: ""),
            titleEnglish: "Niche Market Leaders",
            description: NSLocalizedString("特定のニッチ分野でトップシェアを持つ小型企業に投資。競争が少なく高い利益率を維持できる。専門性が高く、簡単に真似されない。ただし、市場規模が小さいため、大きな成長は期待しにくい。", comment: ""),
            descriptionEnglish: "Invest in small companies holding top share in specific niches. Limited competition maintains high margins. High specialization prevents easy replication. However, small market size constrains major growth expectations.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("BtoB優良企業", comment: ""),
            titleEnglish: "B2B Quality Companies",
            description: NSLocalizedString("知名度は低いが高い技術力を持つBtoB企業に投資。一般消費者には知られていないが、業界内では高い評価を受けている。安定した取引先があり、業績が堅実。ただし、市場の注目が集まりにくく、株価が上昇しにくい面もある。", comment: ""),
            descriptionEnglish: "Invest in B2B companies with low name recognition but high technical capabilities. Unknown to consumers but highly regarded within industries. Stable client base supports solid earnings. However, limited market attention may constrain price appreciation.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("小型成長株", comment: ""),
            titleEnglish: "Small-Cap Growth Stocks",
            description: NSLocalizedString("高い成長率を持つ小型株に投資。成長初期段階で投資することで、大きな値上がり益を狙える。成功すれば数倍から数十倍になる可能性がある。ただし、成長が続かないリスクや業績の不安定性が高い。", comment: ""),
            descriptionEnglish: "Invest in high-growth small-cap stocks. Early-stage investment targets significant capital gains. Success can yield multi-bagger to 10x+ returns. However, growth sustainability risks and earnings instability are high.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("マザーズ優良株", comment: ""),
            titleEnglish: "Mothers Market Quality Stocks",
            description: NSLocalizedString("マザーズ(グロース)市場の優良企業に投資。成長性の高い企業が多く、大化けする可能性がある。新興市場特有の高いボラティリティを利用できる。ただし、業績が不安定で、大きく下落するリスクも高い。", comment: ""),
            descriptionEnglish: "Invest in quality companies on Mothers (Growth) Market. Many high-growth companies with multi-bagger potential. Can exploit emerging market's characteristic high volatility. However, earnings instability creates significant downside risk.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("上場3年以内", comment: ""),
            titleEnglish: "Listed Within 3 Years",
            description: NSLocalizedString("上場して3年以内の成長期待銘柄に投資。IPO後の成長ストーリーが評価され、株価が大きく上昇する可能性がある。知名度向上や事業拡大が期待できる。ただし、ロックアップ解除後の売り圧力や期待外れのリスクもある。", comment: ""),
            descriptionEnglish: "Invest in growth-expected stocks listed within 3 years. Post-IPO growth stories can drive significant price appreciation. Rising awareness and business expansion expected. However, lock-up expiry selling pressure and disappointment risks exist.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("流動性リスク許容", comment: ""),
            titleEnglish: "Liquidity Risk Tolerance",
            description: NSLocalizedString("流動性は低いが成長性の高い銘柄に投資。流動性の低さから割安に放置されており、注目されれば大きく上昇する。他の投資家が買えない銘柄に投資できる。ただし、売りたい時に売れないリスクや、大口の売買で株価が大きく動くリスクがある。", comment: ""),
            descriptionEnglish: "Invest in illiquid but high-growth stocks. Illiquidity creates undervaluation, with attention driving significant gains. Access stocks unavailable to other investors. However, inability to sell when desired and large order price impact risks exist.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("アナリストカバー少", comment: ""),
            titleEnglish: "Limited Analyst Coverage",
            description: NSLocalizedString("アナリストのカバーが少ない隠れた優良株に投資。市場の注目度が低く、割安に放置されている可能性がある。アナリストが発見すれば、急速に評価が高まる。ただし、情報が少なく自分で調査する必要があり、リスク判断が難しい。", comment: ""),
            descriptionEnglish: "Invest in hidden gems with limited analyst coverage. Low market attention may leave stocks undervalued. Analyst discovery can rapidly boost valuations. However, scarce information requires self-research and complicates risk assessment.",
            category: NSLocalizedString("小型株", comment: ""),
            categoryEnglish: "Small-Cap Stocks"
        ),

        // 大型株戦略
        PolicyData(
            title: NSLocalizedString("日経平均採用銘柄", comment: ""),
            titleEnglish: "Nikkei 225 Components",
            description: NSLocalizedString("日経平均225採用銘柄に投資。日本を代表する優良企業であり、安定性と流動性が高い。インデックスファンドの買いにより需給が安定する。情報も豊富で分析しやすい。ただし、成長性は限定的で、大きな値上がりは期待しにくい。", comment: ""),
            descriptionEnglish: "Invest in Nikkei 225 index components. Japan's premier blue-chip companies offering high stability and liquidity. Index fund buying stabilizes supply-demand. Abundant information facilitates analysis. However, growth limited and significant appreciation unlikely.",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("TOPIX100", comment: ""),
            titleEnglish: "TOPIX 100 Components",
            description: NSLocalizedString("TOPIX100構成銘柄に投資。時価総額上位100社で、日本経済の中核を成す企業群。流動性が非常に高く、機関投資家の投資対象となりやすい。安定したパフォーマンスが期待できるが、爆発的な成長は望みにくい。", comment: ""),
            descriptionEnglish: "Invest in TOPIX 100 constituents. Top 100 companies by market cap forming Japan's economic core. Very high liquidity attracts institutional investors. Stable performance expected but explosive growth unlikely.",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("時価総額1兆円以上", comment: ""),
            titleEnglish: "Market Cap Over 1T Yen",
            description: NSLocalizedString("時価総額1兆円以上の超大型安定株に投資。事業基盤が強固で倒産リスクが極めて低い。市場の変動にも耐性があり、長期保有に適している。ただし、企業規模が大きすぎて成長率は低く、株価の大幅上昇は期待しにくい。", comment: ""),
            descriptionEnglish: "Invest in mega-cap stable stocks over 1 trillion yen market cap. Solid business foundation with extremely low bankruptcy risk. Resistant to market volatility, suitable for long-term holding. However, excessive size limits growth rate and significant price appreciation.",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("グローバル企業", comment: ""),
            titleEnglish: "Global Enterprises",
            description: NSLocalizedString("世界展開している大型グローバル企業に投資。世界経済の成長を取り込め、為替分散効果もある。ブランド力と競争力が高く、長期的な成長が期待できる。ただし、グローバルリスク(地政学、為替、規制)の影響も受けやすい。", comment: ""),
            descriptionEnglish: "Invest in large global enterprises with worldwide operations. Capture global economic growth with currency diversification benefits. Strong brand power and competitiveness enable long-term growth. However, exposure to global risks (geopolitical, currency, regulatory).",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("インデックス組入れ比率高", comment: ""),
            titleEnglish: "High Index Weight",
            description: NSLocalizedString("主要インデックスでの組入れ比率が高い銘柄に投資。インデックスファンドの買いが継続的に入り、需給が安定する。市場平均に連動しやすく、安定したパフォーマンスが期待できる。ただし、アウトパフォームは難しい。", comment: ""),
            descriptionEnglish: "Invest in stocks with high weighting in major indices. Continuous index fund buying stabilizes supply-demand. Tends to track market average with stable performance expected. However, outperformance is difficult.",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("流動性重視", comment: ""),
            titleEnglish: "Liquidity Focus",
            description: NSLocalizedString("出来高が非常に多く流動性が高い大型株に投資。いつでも売買できるため、急な資金需要にも対応できる。スプレッドが狭く、取引コストが低い。ただし、流動性が高い銘柄は市場の注目が集まっており、割安感は少ない。", comment: ""),
            descriptionEnglish: "Invest in highly liquid large-caps with very high volume. Enables trading anytime, meeting sudden cash needs. Tight spreads reduce transaction costs. However, high liquidity stocks attract market attention, offering limited value opportunities.",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("機関投資家保有率高", comment: ""),
            titleEnglish: "High Institutional Ownership",
            description: NSLocalizedString("機関投資家の保有比率が高い安定株に投資。プロの投資家が評価している証であり、ガバナンスや業績の質が高い傾向がある。株価の安定性も高い。ただし、機関投資家の売りが出ると大きく下落するリスクもある。", comment: ""),
            descriptionEnglish: "Invest in stable stocks with high institutional ownership. Professional investor endorsement suggests high governance and earnings quality. High price stability. However, institutional selling can trigger significant declines.",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("配当貴族大型株", comment: ""),
            titleEnglish: "Dividend Aristocrat Large-Caps",
            description: NSLocalizedString("長期連続増配している大型株に投資。安定した配当成長が期待でき、インカムゲインを重視する投資家に最適。業績の安定性が高く、景気変動にも強い。ただし、成長性は限定的で、株価の大幅上昇は期待しにくい。", comment: ""),
            descriptionEnglish: "Invest in large-caps with long consecutive dividend increases. Stable dividend growth expected, ideal for income-focused investors. High earnings stability and economic cycle resilience. However, growth limited and significant price appreciation unlikely.",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("業界代表銘柄", comment: ""),
            titleEnglish: "Industry Leaders",
            description: NSLocalizedString("各業界を代表する大型株に投資。業界のリーディングカンパニーとして、規模の経済やブランド力がある。業界全体の成長を取り込める。ただし、業界の成熟化により成長鈍化のリスクもある。", comment: ""),
            descriptionEnglish: "Invest in large-caps representing their industries. Industry leaders enjoy economies of scale and brand power. Capture entire industry growth. However, industry maturation risks slowing growth.",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("ボラティリティ低", comment: ""),
            titleEnglish: "Low Volatility",
            description: NSLocalizedString("値動きが安定している低ボラティリティの大型株に投資。精神的な負担が少なく、計画的な投資がしやすい。暴落時の下落幅も小さい傾向がある。ただし、上昇相場での値上がり幅も小さく、大きなリターンは期待しにくい。", comment: ""),
            descriptionEnglish: "Invest in low-volatility large-caps with stable price movements. Less psychological burden enables planned investing. Tends to show smaller declines during crashes. However, upside during rallies also limited and significant returns unlikely.",
            category: NSLocalizedString("大型株", comment: ""),
            categoryEnglish: "Large-Cap Stocks"
        ),

        // テーマ株投資
        PolicyData(
            title: NSLocalizedString("AI関連株", comment: ""),
            titleEnglish: "AI-Related Stocks",
            description: NSLocalizedString("人工知能関連の企業に投資。AIは今後あらゆる産業で活用が広がる成長分野で、長期的な市場拡大が見込める。先行企業に投資することで大きなリターンが期待できる。ただし、競争が激しく、技術的なブレークスルーが必要で、実用化までの時間もかかる。", comment: ""),
            descriptionEnglish: "Invest in artificial intelligence companies. AI is growth sector expanding across all industries with long-term market expansion expected. Investing in pioneers offers significant return potential. However, intense competition, required technological breakthroughs, and time to commercialization present challenges.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("DX関連株", comment: ""),
            titleEnglish: "Digital Transformation Stocks",
            description: NSLocalizedString("デジタルトランスフォーメーション関連企業に投資。企業のデジタル化需要は継続的に増加しており、中長期的な成長が期待できる。コロナ禍で加速したDXトレンドは不可逆的。ただし、競合が多く差別化が難しい面もある。", comment: ""),
            descriptionEnglish: "Invest in digital transformation companies. Corporate digitalization demand continues growing with mid-to-long term growth expected. COVID-accelerated DX trend is irreversible. However, numerous competitors make differentiation challenging.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("半導体関連株", comment: ""),
            titleEnglish: "Semiconductor Stocks",
            description: NSLocalizedString("半導体製造・設計関連企業に投資。IoT、AI、5G、自動運転などあらゆる分野で半導体需要が拡大している。技術的な参入障壁が高く、優位性を持つ企業は高い利益率を維持できる。ただし、設備投資負担が大きく、シリコンサイクルの影響を受けやすい。", comment: ""),
            descriptionEnglish: "Invest in semiconductor manufacturing and design companies. Chip demand expanding across IoT, AI, 5G, autonomous driving and more. High technical barriers enable advantaged companies to maintain high margins. However, heavy capex burden and silicon cycle exposure exist.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("EV関連株", comment: ""),
            titleEnglish: "EV-Related Stocks",
            description: NSLocalizedString("電気自動車関連企業に投資。環境規制の強化により、EVシフトは不可逆的なトレンド。バッテリー、モーター、充電インフラなど幅広い関連産業がある。ただし、技術革新のスピードが速く、競争も激化している。", comment: ""),
            descriptionEnglish: "Invest in electric vehicle companies. Environmental regulation strengthening makes EV shift irreversible trend. Broad related industries including batteries, motors, and charging infrastructure. However, rapid technological innovation and intensifying competition.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("再生可能エネルギー", comment: ""),
            titleEnglish: "Renewable Energy",
            description: NSLocalizedString("太陽光、風力など再生可能エネルギー関連に投資。脱炭素の流れで政策支援も手厚く、長期的な成長が見込める。ESG投資の資金も流入しやすい。ただし、補助金依存の面もあり、政策変更リスクがある。", comment: ""),
            descriptionEnglish: "Invest in renewable energy like solar and wind. Decarbonization trend brings strong policy support with long-term growth prospects. ESG investment capital flows readily. However, subsidy dependence creates policy change risk.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("5G関連株", comment: ""),
            titleEnglish: "5G-Related Stocks",
            description: NSLocalizedString("5G通信インフラ関連企業に投資。5Gの普及により通信速度が飛躍的に向上し、新たなサービスが生まれる。IoT、自動運転などの基盤技術として重要。ただし、インフラ投資には時間がかかり、収益化までの道のりは長い。", comment: ""),
            descriptionEnglish: "Invest in 5G telecom infrastructure companies. 5G rollout dramatically improves communication speeds, enabling new services. Critical foundation for IoT and autonomous driving. However, infrastructure investment takes time with long path to profitability.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("メタバース関連株", comment: ""),
            titleEnglish: "Metaverse Stocks",
            description: NSLocalizedString("メタバース関連企業に投資。仮想空間での経済活動が拡大する可能性があり、新たな市場が創出される。若年層を中心に需要が拡大している。ただし、まだ黎明期で実用化や収益化までの不確実性が高い。", comment: ""),
            descriptionEnglish: "Invest in metaverse companies. Virtual space economic activity may expand, creating new markets. Demand growing especially among younger demographics. However, still nascent with high uncertainty until practical use and monetization.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("サイバーセキュリティ", comment: ""),
            titleEnglish: "Cybersecurity Stocks",
            description: NSLocalizedString("サイバーセキュリティ関連企業に投資。デジタル化の進展に伴いセキュリティ需要は継続的に増加する。サイバー攻撃の高度化により、セキュリティ投資は不可欠。安定した需要が見込める。ただし、技術革新が速く、常に新しい脅威への対応が必要。", comment: ""),
            descriptionEnglish: "Invest in cybersecurity companies. Digitalization progress drives continuous security demand growth. Sophisticated cyber attacks make security investment essential. Stable demand expected. However, rapid technological evolution requires constant new threat response.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("宇宙開発関連株", comment: ""),
            titleEnglish: "Space Development Stocks",
            description: NSLocalizedString("宇宙ビジネス関連企業に投資。宇宙開発の民間参入が進み、新たな市場が生まれている。衛星通信、宇宙旅行、資源探査など将来性がある。ただし、技術的ハードルが高く、投資回収までの期間が非常に長い。", comment: ""),
            descriptionEnglish: "Invest in space business companies. Commercial space development advancing creates new markets. Promising areas include satellite communications, space tourism, and resource exploration. However, high technical hurdles and very long investment payback periods.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("フィンテック株", comment: ""),
            titleEnglish: "Fintech Stocks",
            description: NSLocalizedString("金融テクノロジー関連企業に投資。決済、送金、融資などの金融サービスがデジタル化により効率化される。参入障壁が低くなり、新興企業にもチャンスがある。ただし、規制の影響を受けやすく、競争も激しい。", comment: ""),
            descriptionEnglish: "Invest in financial technology companies. Digitalization streamlines financial services like payments, remittances, and lending. Lowered barriers create opportunities for startups. However, regulatory sensitivity and intense competition exist.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("ヘルスケアテック", comment: ""),
            titleEnglish: "Healthcare Tech Stocks",
            description: NSLocalizedString("医療技術関連企業に投資。高齢化により医療需要は拡大し、AIやIoTを活用した医療サービスが成長している。遠隔医療や予防医療など新たな市場が生まれている。ただし、医療規制のハードルが高く、実用化までの時間がかかる。", comment: ""),
            descriptionEnglish: "Invest in healthcare technology companies. Aging drives medical demand growth while AI and IoT-enabled services expand. New markets emerging in telemedicine and preventive care. However, high medical regulatory hurdles extend time to practical use.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("eスポーツ関連", comment: ""),
            titleEnglish: "Esports Stocks",
            description: NSLocalizedString("eスポーツ・ゲーミング関連企業に投資。若年層を中心にeスポーツ市場が急拡大している。ゲーム、配信、イベント、スポンサーなど幅広い産業が関連する。ただし、トレンドの変化が速く、人気ゲームの移り変わりが激しい。", comment: ""),
            descriptionEnglish: "Invest in esports and gaming companies. Esports market rapidly expanding especially among youth. Broad related industries including games, streaming, events, and sponsors. However, fast-changing trends and volatile game popularity.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("カーボンニュートラル", comment: ""),
            titleEnglish: "Carbon Neutral Stocks",
            description: NSLocalizedString("脱炭素関連企業に投資。世界的な環境規制強化により、脱炭素技術への投資が拡大している。政策支援も手厚く、長期的な成長が見込める。ただし、技術的な課題も多く、コスト競争力の確保が課題。", comment: ""),
            descriptionEnglish: "Invest in decarbonization companies. Global environmental regulation strengthening expands decarbonization technology investment. Strong policy support with long-term growth prospects. However, many technical challenges and cost competitiveness issues remain.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("ロボティクス", comment: ""),
            titleEnglish: "Robotics Stocks",
            description: NSLocalizedString("ロボット・自動化関連企業に投資。人手不足により自動化需要が高まっており、産業用ロボットやサービスロボットの市場が拡大している。生産性向上に不可欠な技術。ただし、導入コストが高く、普及には時間がかかる。", comment: ""),
            descriptionEnglish: "Invest in robotics and automation companies. Labor shortages drive automation demand with industrial and service robot markets expanding. Essential technology for productivity improvement. However, high implementation costs slow adoption.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),
        PolicyData(
            title: NSLocalizedString("量子コンピューター", comment: ""),
            titleEnglish: "Quantum Computing Stocks",
            description: NSLocalizedString("量子コンピューター関連企業に投資。従来のコンピューターでは不可能だった計算が可能になり、創薬、暗号、最適化など幅広い応用が期待される。ただし、まだ研究開発段階で、実用化・商用化までには長い時間がかかる。", comment: ""),
            descriptionEnglish: "Invest in quantum computing companies. Enables calculations impossible with conventional computers, with broad applications expected in drug discovery, encryption, and optimization. However, still in R&D stage with long timeline to practical and commercial use.",
            category: NSLocalizedString("テーマ株", comment: ""),
            categoryEnglish: "Theme Stocks"
        ),

        // その他の戦略
        PolicyData(
            title: NSLocalizedString("ドルコスト平均法", comment: ""),
            titleEnglish: "Dollar-Cost Averaging",
            description: NSLocalizedString("定期的に一定額を投資し続ける手法。市場のタイミングを計る必要がなく、高値掴みのリスクを分散できる。平均取得単価を平準化でき、長期的には安定したリターンが期待できる。ただし、上昇相場では一括投資より不利になり、機会損失が生じることもある。", comment: ""),
            descriptionEnglish: "Method of regularly investing fixed amounts. Eliminates need for market timing and diversifies buying-high risk. Smooths average acquisition cost with stable long-term returns expected. However, underperforms lump-sum in rising markets, creating opportunity cost.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
        PolicyData(
            title: NSLocalizedString("リバランス年1回", comment: ""),
            titleEnglish: "Annual Rebalancing",
            description: NSLocalizedString("年に1回ポートフォリオの配分を見直す戦略。値上がりした資産を売り、値下がりした資産を買うことで、リスクを一定に保てる。高値で売り、安値で買う規律ある投資ができる。ただし、リバランスのタイミングによっては税金や手数料の負担が増える。", comment: ""),
            descriptionEnglish: "Strategy reviewing portfolio allocation annually. Selling appreciated assets and buying depreciated ones maintains constant risk. Enables disciplined sell-high buy-low investing. However, rebalancing timing may increase tax and commission burdens.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
        PolicyData(
            title: NSLocalizedString("バリュー平均法", comment: ""),
            titleEnglish: "Value Averaging",
            description: NSLocalizedString("目標資産額との差額分を投資する手法。ドルコスト平均法より効率的に資産を積み上げられる。下落時に多く買い、上昇時に少なく買う自動調整機能がある。ただし、下落相場では投資額が増え続けるため、資金が続かないリスクがある。", comment: ""),
            descriptionEnglish: "Method investing difference from target asset amount. More efficient wealth accumulation than dollar-cost averaging. Automatic adjustment buys more when down, less when up. However, declining markets continuously increase investment amounts, risking capital exhaustion.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
        PolicyData(
            title: NSLocalizedString("サテライト戦略", comment: ""),
            titleEnglish: "Core-Satellite Strategy",
            description: NSLocalizedString("ポートフォリオをコア(安定資産)とサテライト(積極資産)に分けて運用。コアで安定性を確保しつつ、サテライトで高リターンを狙える。リスクとリターンのバランスを取りやすい。ただし、サテライト部分の管理に時間と知識が必要。", comment: ""),
            descriptionEnglish: "Manage portfolio split between core (stable assets) and satellite (aggressive assets). Core provides stability while satellite targets high returns. Facilitates risk-return balance. However, satellite management requires time and knowledge.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
        PolicyData(
            title: NSLocalizedString("インデックス投資", comment: ""),
            titleEnglish: "Index Investing",
            description: NSLocalizedString("市場平均に連動するインデックスファンドに投資。低コストで分散投資ができ、長期的には市場平均のリターンが得られる。個別株選択の手間がなく、時間も節約できる。ただし、市場平均を上回るリターンは期待できず、下落相場では損失を被る。", comment: ""),
            descriptionEnglish: "Invest in index funds tracking market averages. Low-cost diversification delivers long-term market average returns. No individual stock selection effort saves time. However, cannot exceed market average and suffers losses in declining markets.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
        PolicyData(
            title: NSLocalizedString("セクターローテーション", comment: ""),
            titleEnglish: "Sector Rotation",
            description: NSLocalizedString("経済サイクルに応じてセクターを入れ替える戦略。景気の段階ごとに有望なセクターが変わるため、タイミングよく移行できれば高いリターンが得られる。市場平均を上回るパフォーマンスが期待できる。ただし、サイクルの見極めが難しく、タイミングを外すと損失が大きい。", comment: ""),
            descriptionEnglish: "Strategy rotating sectors according to economic cycles. Promising sectors shift with economic stages, with well-timed transitions yielding high returns. Can exceed market average performance. However, cycle identification is difficult and mistiming creates large losses.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
        PolicyData(
            title: NSLocalizedString("ペアトレード", comment: ""),
            titleEnglish: "Pairs Trading",
            description: NSLocalizedString("相関性の高い2銘柄で片方を買い、片方を売る戦略。市場全体の変動リスクを排除し、2銘柄間の相対的な値動きで利益を狙う。市場中立的な戦略でリスクが低い。ただし、相関関係が崩れるリスクがあり、専門的な知識とスキルが必要。", comment: ""),
            descriptionEnglish: "Strategy buying one and selling another in correlated pair. Eliminates overall market volatility risk, profiting from relative pair movements. Market-neutral strategy with lower risk. However, correlation breakdown risk exists, requiring specialized knowledge and skills.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
        PolicyData(
            title: NSLocalizedString("アービトラージ", comment: ""),
            titleEnglish: "Arbitrage",
            description: NSLocalizedString("同じ資産の価格差を利用した裁定取引。理論上はリスクフリーで利益を得られる。市場の非効率性を利用できる。ただし、機会は限定的で、高速取引システムが必要な場合が多く、個人投資家には難しい。", comment: ""),
            descriptionEnglish: "Arbitrage exploiting price differences in same asset. Theoretically risk-free profit. Exploits market inefficiencies. However, limited opportunities often require high-speed trading systems, making it difficult for retail investors.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
        PolicyData(
            title: NSLocalizedString("グリッド トレード", comment: ""),
            titleEnglish: "Grid Trading",
            description: NSLocalizedString("一定の価格間隔で自動的に売買を繰り返す戦略。レンジ相場で細かく利益を積み重ねられる。感情に左右されず機械的に取引できる。ただし、トレンド相場では一方向に損失が積み上がるリスクがあり、設定が難しい。", comment: ""),
            descriptionEnglish: "Strategy automatically trading at fixed price intervals. Accumulates small profits in range-bound markets. Emotionless mechanical trading. However, trending markets risk accumulating directional losses and setup is challenging.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
        PolicyData(
            title: NSLocalizedString("ピラミッディング", comment: ""),
            titleEnglish: "Pyramiding",
            description: NSLocalizedString("利益が出たら徐々にポジションを積み増す戦略。勝っているトレンドに乗ることで、利益を最大化できる。損失を限定しながらリターンを伸ばせる。ただし、トレンド転換時に大きなポジションを抱えるリスクがあり、タイミングの見極めが重要。", comment: ""),
            descriptionEnglish: "Strategy gradually adding positions as profits accumulate. Riding winning trends maximizes gains. Limits losses while extending returns. However, trend reversals risk large position exposure, making timing identification critical.",
            category: NSLocalizedString("投資手法", comment: ""),
            categoryEnglish: "Investment Methods"
        ),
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
