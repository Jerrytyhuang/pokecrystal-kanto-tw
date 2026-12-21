BattleText:: ; used only for BANK(BattleText)

BattleText_PlayerPickedUpPayDayMoney:
	text "<PLAYER>は"
	line "@"
	text_decimal wPayDayMoney, 3, 6
	text "えん を"
	cont "手に入れた！"
	prompt

WildPokemonAppearedText:
	text "野生の @"
	text_ram wEnemyMonNickname
	text_start
	line "あらわれた！"
	prompt

HookedPokemonAttackedText:
	text "つれた @"
	text_ram wEnemyMonNickname
	text_start
	line "おそいかかった！"
	prompt

PokemonFellFromTreeText:
	text_ram wEnemyMonNickname
	text_start
	line "木から おちた！"
	prompt

WildCelebiAppearedText:
	text "野生の @"
	text_ram wEnemyMonNickname
	text_start
	line "あらわれた！"
	prompt

WantsToBattleText::
	text "<ENEMY>"
	line "勝負を いどむ！"
	prompt

BattleText_WildFled:
	text "野生の @"
	text_ram wEnemyMonNickname
	text_start
	line "にげだした！"
	prompt

BattleText_EnemyFled:
	text "てきの @"
	text_ram wEnemyMonNickname
	text_start
	line "にげだした！"
	prompt

HurtByPoisonText:
	text "<USER>"
	line "毒の ダメージ！"
	prompt

HurtByBurnText:
	text "<USER>"
	line "やけどの"
	cont "ダメージ！"
	prompt

LeechSeedSapsText:
	text "やどりぎが"
	line "<USER>の"
	cont "体力を 吸う！"
	prompt

HasANightmareText:
	text "<USER>"
	line "あくむを"
	cont "見ている！"
	prompt

HurtByCurseText:
	text "<USER>"
	line "のろわれている！"
	prompt

SandstormHitsText:
	text "すなあらしが"
	line "<USER>！"
	prompt

PerishCountText:
	text "<USER>の"
	line "ほろびの カウント@"
	text_decimal wTextDecimalByte, 1, 1
	text "！"
	prompt

BattleText_TargetRecoveredWithItem:
	text "<TARGET>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "で 回復した！"
	prompt

BattleText_UserRecoveredPPUsing:
	text "<USER>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "で ピーピー回復！"
	prompt

BattleText_TargetWasHitByFutureSight:
	text "<TARGET>"
	line "みらいよちの"
	cont "こうげきを"
	cont "受けた！"
	prompt

BattleText_SafeguardFaded:
	text "<USER>の"
	line "神秘が 消えた！"
	prompt

BattleText_MonsLightScreenFell:
	text_ram wStringBuffer1
	text "ポケモン"
	line "の光のかべが"
	cont "消えた"
	prompt

BattleText_MonsReflectFaded:
	text_ram wStringBuffer1
	text "ポケモン"
	line "のリフレクターが消"
	cont "えた"
	prompt

BattleText_RainContinuesToFall:
	text "雨は 降りつづく"
	prompt

BattleText_TheSunlightIsStrong:
	text "日ざしが 強い"
	prompt

BattleText_TheSandstormRages:
	text "すなあらしが ふく"
	prompt

BattleText_TheRainStopped:
	text "雨は やんだ"
	prompt

BattleText_TheSunlightFaded:
	text "日ざしが 弱まった"
	prompt

BattleText_TheSandstormSubsided:
	text "すなあらしは"
	line "やんだ"
	prompt

BattleText_EnemyMonFainted:
	text "てきの @"
	text_ram wEnemyMonNickname
	text_start
	line "たおれた！"
	prompt

GotMoneyForWinningText:
	text "<PLAYER>は"
	line "@"
	text_decimal wBattleReward, 3, 6
	text "えん を"
	cont "手に入れた！"
	prompt

BattleText_EnemyWasDefeated:
	text "を たおした！"
	line "<ENEMY>！"
	prompt

TiedAgainstText:
	text "<ENEMY>"
	line "ひきわけた！"
	prompt

SentSomeToMomText:
	text "<PLAYER>は"
	line "@"
	text_decimal wBattleReward, 3, 6
	text "えん を"
	cont "手に入れた！少し"
	cont "母に送った！"
	prompt

SentHalfToMomText:
	text "半分 母に送った！"
	prompt

SentAllToMomText:
	text "全部 母に送った！"
	prompt

UnusedRivalLossText: ; unreferenced
	text "<RIVAL>「えっ？"
	line "そっちに すれば"
	cont "よかったな！"
	prompt

BattleText_MonFainted:
	text_ram wBattleMonNickname
	text_start
	line "たおれた！"
	prompt

BattleText_UseNextMon:
	text "つぎの ポケモンを"
	line "出しますか？"
	done

UnusedRivalWinText: ; unreferenced
	text "<RIVAL>「よし！"
	line "やっぱり おれの"
	cont "選んだ方だぜ！"
	prompt

LostAgainstText:
	text "に まけた！"
	line "<ENEMY>！"
	prompt

BattleText_EnemyIsAboutToUseWillPlayerChangeMon:
	text "<ENEMY>"
	line "次に 出すのは"
	cont "@"
	text_ram wEnemyMonNickname
	text "。"
	para "<PLAYER>も"
	line "かえますか？"
	done

BattleText_EnemySentOut:
	text "<ENEMY>は"
	line "@"
	text_ram wEnemyMonNickname
	text "を くり"
	cont "だした！"
	done

BattleText_TheresNoWillToBattle:
	text "戦う 元気が"
	line "のこっていない！"
	prompt

BattleText_AnEGGCantBattle:
	text "タマゴは"
	line "戦えない！"
	prompt

BattleText_CantEscape2:
	text "にげられない！"
	prompt

BattleText_TheresNoEscapeFromTrainerBattle:
	text "だめだ！ 勝負中に"
	line "背中は 見せられな"
	cont "い"
	cont "ぞ！"
	prompt

BattleText_GotAwaySafely:
	text "うまく"
	line "にげきれた！"
	prompt

BattleText_UserFledUsingAStringBuffer1:
	text "<USER>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "で にげだした！"
	prompt

BattleText_CantEscape:
	text "にげられない！"
	prompt

BattleText_UserHurtBySpikes:
	text "<USER>"
	line "まきびしの"
	cont "ダメージ"
	prompt

RecoveredUsingText:
	text "<TARGET>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "で 回復した！"
	prompt

BattleText_UsersStringBuffer1Activated:
	text "<USER>の"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "が 効いた！"
	prompt

BattleText_ItemsCantBeUsedHere:
	text "ここでは"
	line "使えないよ"
	prompt

BattleText_MonIsAlreadyOut:
	text_ram wBattleMonNickname
	text_start
	line "すでに 出ているよ"
	prompt

BattleText_MonCantBeRecalled:
	text_ram wBattleMonNickname
	text_start
	line "もどせない！"
	prompt

BattleText_TheresNoPPLeftForThisMove:
	text "その わざの"
	line "ピーピーが ない！"
	prompt

BattleText_TheMoveIsDisabled:
	text "その わざは"
	line "出せない！"
	prompt

BattleText_MonHasNoMovesLeft:
	text_ram wBattleMonNickname
	text_start
	line "出す わざが ない！"
	done

BattleText_TargetsEncoreEnded:
	text "<TARGET>の"
	line "アンコールが"
	cont "とけた"
	prompt

BattleText_StringBuffer1GrewToLevel:
	text_ram wStringBuffer1
	text_start
	line "レベルが @"
	text_decimal wCurPartyLevel, 1, 3
	text "！@"
	sound_dex_fanfare_50_79
	text_end

	text_end ; unreferenced

BattleText_WildMonIsEating:
	text "野生の @"
	text_ram wEnemyMonNickname
	text_start
	line "エサを"
	cont "食べている！"
	prompt

BattleText_WildMonIsAngry:
	text "野生の @"
	text_ram wEnemyMonNickname
	text_start
	line "おこっている！"
	prompt

FastAsleepText:
	text "<USER>"
	line "ぐうぐう"
	cont "ねむっている"
	prompt

WokeUpText:
	text "<USER>"
	line "目を さました！"
	prompt

FrozenSolidText:
	text "<USER>"
	line "こおって"
	cont "動けない！"
	prompt

FlinchedText:
	text "<USER>"
	line "ひるんだ！"
	prompt

MustRechargeText:
	text "<USER>"
	line "休まないと"
	cont "だめだ！"
	prompt

DisabledNoMoreText:
	text "<USER>の"
	line "かなしばりが"
	cont "とけた"
	prompt

IsConfusedText:
	text "<USER>"
	line "こんらん"
	cont "している！"
	prompt

HurtItselfText:
	text "わけも わからず"
	line "自分を こうげきし"
	cont "た！"
	prompt

ConfusedNoMoreText:
	text "<USER>"
	line "こんらんが"
	cont "とけた！"
	prompt

BecameConfusedText:
	text "<TARGET>"
	line "こんらん した！"
	prompt

BattleText_ItemHealedConfusion:
	text "<TARGET>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "で こんらん回復！"
	prompt

AlreadyConfusedText:
	text "<TARGET>"
	line "すでに"
	cont "こんらん中！"
	prompt

BattleText_UsersHurtByStringBuffer1:
	text "<USER>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "の ダメージ！"
	prompt

BattleText_UserWasReleasedFromStringBuffer1:
	text "<USER>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "から ぬけだした！"
	prompt

UsedBindText:
	text "<USER>"
	line "しめつけた！"
	cont "<TARGET>！"
	prompt

WhirlpoolTrapText:
	text "<TARGET>"
	line "とらわれた！"
	prompt

FireSpinTrapText:
	text "<TARGET>"
	line "とらわれた！"
	prompt

WrappedByText:
	text "<TARGET>"
	line "<USER>に"
	cont "まきつかれた！"
	prompt

ClampedByText:
	text "<TARGET>"
	line "<USER>に"
	cont "はさまれた！"
	prompt

StoringEnergyText:
	text "<USER>"
	line "がまん している！"
	prompt

UnleashedEnergyText:
	text "<USER>"
	line "がまんを といた！"
	prompt

HungOnText:
	text "<TARGET>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "で こらえた！"
	prompt

EnduredText:
	text "<TARGET>"
	line "こらえた！"
	prompt

InLoveWithText:
	text "<USER>"
	line "メロメロに"
	cont "なった！"
	cont "<TARGET>！"
	prompt

InfatuationText:
	text "<USER>"
	line "メロメロで"
	cont "わざが 出せない！"
	prompt

DisabledMoveText:
	text "<USER>の"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "が ふうじられた！"
	prompt

LoafingAroundText:
	text_ram wBattleMonNickname
	text_start
	line "なまけている"
	prompt

BeganToNapText:
	text_ram wBattleMonNickname
	text_start
	line "ひるねを 始めた！"
	prompt

WontObeyText:
	text_ram wBattleMonNickname
	text_start
	line "言うことを"
	cont "聞かない"
	prompt

TurnedAwayText:
	text_ram wBattleMonNickname
	text_start
	line "そっぽを 向いた！"
	prompt

IgnoredOrdersText:
	text_ram wBattleMonNickname
	text_start
	line "無視している！"
	prompt

IgnoredSleepingText:
	text_ram wBattleMonNickname
	text_start
	line "ねむって"
	cont "無視した！"
	prompt

NoPPLeftText:
	text "しかし そのわざは"
	line "ピーピーが ない！"
	prompt

HasNoPPLeftText:
	text "<USER>の"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "の ピーピーが"
	cont "ない！"
	prompt

WentToSleepText:
	text "<USER>"
	line "ねむって"
	cont "しまった！"
	done

RestedText:
	text "<USER>"
	line "ねむって 元気に"
	cont "なった！"
	done

RegainedHealthText:
	text "<USER>"
	line "体力が 回復した！"
	prompt

AttackMissedText:
	text "<USER>の"
	line "こうげきは"
	cont "外れた！"
	prompt

AttackMissed2Text:
	text "<USER>の"
	line "こうげきは"
	cont "外れた！"
	prompt

CrashedText:
	text "<USER>"
	line "いきおい 余って"
	cont "ぶつかった！"
	prompt

UnaffectedText:
	text "<TARGET>"
	line "きいていない！"
	prompt

DoesntAffectText:
	text "<TARGET>"
	line "には 効果が"
	cont "ないようだ…"
	prompt

CriticalHitText:
	text "急所に 当たった"
	prompt

OneHitKOText:
	text "いちげき 必殺！"
	prompt

SuperEffectiveText:
	text "効果は"
	line "ばつぐんだ！"
	prompt

NotVeryEffectiveText:
	text "効果は いまひとつ"
	line "だ"
	prompt

TookDownWithItText:
	text "<TARGET>"
	line "<USER>も"
	cont "みちづれに した！"
	prompt

RageBuildingText:
	text "<USER>の"
	line "いかりが"
	cont "上がった！"
	prompt

GotAnEncoreText:
	text "<TARGET>"
	line "アンコールを"
	cont "受けた！"
	prompt

SharedPainText:
	text "おたがいの 体力を"
	line "分け合った！"
	prompt

TookAimText:
	text "<USER>"
	line "ねらいを 定めた！"
	prompt

SketchedText:
	text "<USER>"
	line "を スケッチした！"
	cont "@"
	text_ram wStringBuffer1
	text "！"
	prompt

DestinyBondEffectText:
	text "<USER>"
	line "相手を みちづれに"
	cont "しようと"
	cont "している！"
	prompt

SpiteEffectText:
	text "<TARGET>の"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "が @"
	text_decimal wTextDecimalByte, 1, 1
	text "へった！"
	prompt

BellChimedText:
	text "すずのねが"
	line "ひびいた！"
	cont ""
	prompt

FellAsleepText:
	text "<TARGET>"
	line "ねむって"
	cont "しまった！"
	prompt

AlreadyAsleepText:
	text "<TARGET>"
	line "もう"
	cont "ねむっている！"
	prompt

WasPoisonedText:
	text "<TARGET>"
	line "毒を あびた！"
	prompt

BadlyPoisonedText:
	text "<TARGET>"
	line "もうどくを"
	cont "あびた！"
	prompt

AlreadyPoisonedText:
	text "<TARGET>"
	line "もう 毒だ！"
	prompt

SuckedHealthText:
	text "<TARGET>"
	line "から 体力を"
	cont "吸い取った！"
	prompt

DreamEatenText:
	text "<TARGET>の"
	line "夢を 食べた！"
	prompt

WasBurnedText:
	text "<TARGET>"
	line "やけどを おった！"
	prompt

DefrostedOpponentText:
	text "<TARGET>"
	line "氷が とけた！"
	prompt

WasFrozenText:
	text "<TARGET>"
	line "氷ついた！"
	prompt

WontRiseAnymoreText:
	text "<USER>の"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "もう 上がらない！"
	prompt

WontDropAnymoreText:
	text "<TARGET>の"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "もう 下がらない！"
	prompt

FledFromBattleText::
	text "<USER>"
	line "戦いを やめた！"
	prompt

FledInFearText:
	text "<TARGET>"
	line "おびえて にげた！"
	prompt

BlownAwayText:
	text "<TARGET>"
	line "ふきとばされた！"
	prompt

PlayerHitTimesText:
	text "@"
	text_decimal wPlayerDamageTaken, 1, 1
	text "回 当たっ"
	line "た！"
	prompt

EnemyHitTimesText:
	text "@"
	text_decimal wEnemyDamageTaken, 1, 1
	text "回 当たっ"
	line "た！"
	prompt

MistText:
	text "<USER>"
	line "白いきりに"
	cont "包まれた！"
	prompt

ProtectedByMistText:
	text "<TARGET>"
	line "白いきりで"
	cont "守られる"
	prompt

GettingPumpedText:
	text_pause
	text "<USER>"
	line "はりきっている！"
	prompt

RecoilText:
	text "<USER>"
	line "はねかえりを"
	cont "受けた！"
	prompt

MadeSubstituteText:
	text "<USER>"
	line "みがわりが 出た！"
	prompt

HasSubstituteText:
	text "<USER>"
	line "もう みがわりがい"
	cont "る"
	prompt

TooWeakSubText:
	text "体力が 足りず"
	line "みがわりが"
	cont "出せない！"
	prompt

SubTookDamageText:
	text "みがわりが"
	line "<TARGET>"
	cont "こうげきを"
	cont "受けた！"
	prompt

SubFadedText:
	text "<TARGET>の"
	line "みがわりが"
	cont "消えた！"
	prompt

MimicLearnedMoveText:
	text "<USER>"
	line "を 覚えた！"
	cont "@"
	text_ram wStringBuffer1
	text "！"
	prompt

WasSeededText:
	text "<TARGET>"
	line "タネを"
	cont "うえつけた！"
	prompt

EvadedText:
	text "<TARGET>"
	line "こうげきを"
	cont "かわした！"
	prompt

WasDisabledText:
	text "<TARGET>の"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "が ふうじられた！"
	prompt

CoinsScatteredText:
	text "あたりに 小判が"
	line "散らばった！"
	prompt

TransformedTypeText:
	text "<USER>"
	line "に"
	cont "@"
	text_ram wStringBuffer1
	text "タイプに"
	cont "なった！"
	prompt

EliminatedStatsText:
	text "全ての 能力変化が"
	line "元にもどった！"
	prompt

TransformedText:
	text "<USER>"
	line "に"
	cont "@"
	text_ram wStringBuffer1
	text "！"
	prompt

LightScreenEffectText:
	text "<USER>の"
	line "特防が 上がった！"
	prompt

ReflectEffectText:
	text "<USER>の"
	line "ぼうぎょが"
	cont "上がった！"
	prompt

NothingHappenedText:
	text "しかし 何も"
	line "おこらなかった"
	prompt

ButItFailedText:
	text "しかし うまく決ま"
	line "らぬ"
	prompt

ItFailedText:
	text "うまく 決まらなか"
	line "った"
	prompt

DidntAffect1Text:
	text "<TARGET>"
	line "には 効果が"
	cont "ないようだ…"
	prompt

DidntAffect2Text:
	text "<TARGET>"
	line "には 効果が"
	cont "ないようだ…"
	prompt

HPIsFullText:
	text "<USER>の"
	line "体力は 満タンだ！"
	prompt

DraggedOutText:
	text "<USER>"
	line "ひきずり"
	cont "出された！"
	prompt

ParalyzedText:
	text "<TARGET>"
	line "まひ して"
	cont "出にくい ようだ！"
	prompt

FullyParalyzedText:
	text "<USER>"
	line "体が しびれて動け"
	cont "ない"
	prompt

AlreadyParalyzedText:
	text "<TARGET>"
	line "もう"
	cont "まひしている！"
	prompt

ProtectedByText:
	text "<TARGET>は"
	line "@"
	text_ram wStringBuffer1
	cont "で 守られた！"
	prompt

MirrorMoveFailedText:
	text "オウムがえし"
	next "失敗した！"
	prompt

StoleText:
	text "<USER>"
	line "から うばった！"
	cont "@"
	text_ram wStringBuffer1
	text "！"
	prompt

CantEscapeNowText:
	text "<TARGET>"
	line "にげられない！"
	prompt

StartedNightmareText:
	text "<TARGET>"
	line "あくむを"
	cont "見はじめた！"
	prompt

WasDefrostedText:
	text "<USER>"
	line "氷が とけた！"
	prompt

PutACurseText:
	text "<USER>"
	line "自分の 体力を"
	cont "けずり"
	para "のろった"
	line "<TARGET>！"
	prompt

ProtectedItselfText:
	text "<USER>"
	line "身を守った！"
	prompt

ProtectingItselfText:
	text "<TARGET>"
	line "身を守っている！"
	done

SpikesText:
	text "<TARGET>"
	line "の 足元に"
	cont "まきびしが"
	cont "散らばる"
	prompt

IdentifiedText:
	text "<USER>"
	line "をみぬいた！"
	cont "<TARGET>！"
	prompt

StartPerishText:
	text "おたがいの"
	line "ポケモンは"
	cont "3ターン後に"
	cont "たおれて しまう！"
	prompt

SandstormBrewedText:
	text "すなあらしが"
	line "起きた！"
	prompt

BracedItselfText:
	text "<USER>"
	line "身を 構えた！"
	prompt

FellInLoveText:
	text "<TARGET>"
	line "こいに おちた！"
	prompt

CoveredByVeilText:
	text "<USER>"
	line "神秘の ベールに"
	cont "包まれた！"
	prompt

SafeguardProtectText:
	text "<TARGET>"
	line "しんぴのまもりに"
	cont "守られた！"
	prompt

MagnitudeText:
	text "マグニチュード@"
	text_decimal wTextDecimalByte, 1, 1
	text "！"
	prompt

ReleasedByText:
	text "<USER>"
	line "<TARGET>は"
	cont "解放された！"
	prompt

ShedLeechSeedText:
	text "<USER>"
	line "やどりぎが"
	cont "消えた！"
	prompt

BlewSpikesText:
	text "<USER>"
	line "まきびしを"
	cont "ふきとばす"
	prompt

DownpourText:
	text "雨が"
	line "降りはじめた！"
	prompt

SunGotBrightText:
	text "日ざしが"
	line "強くなった！"
	prompt

BellyDrumText:
	text "<USER>"
	line "体力を けずって"
	cont "こうげきが"
	cont "最大に！"
	prompt

CopiedStatsText:
	text "<USER>"
	line "の"
	para "<TARGET>の"
	line "変化を コピー！"
	prompt

ForesawAttackText:
	text "<USER>"
	line "こうげきを"
	cont "予知した！"
	prompt

BeatUpAttackText:
	text_ram wStringBuffer1
	text "の"
	line "こうげき！"
	done

PresentFailedText:
	text "<TARGET>"
	line "受け取らなかった！"
	prompt

IgnoredOrders2Text:
	text "<USER>"
	line "無視している！"
	prompt

BattleText_LinkErrorBattleCanceled:
	text "通信 エラー…"
	para "勝負は"
	line "キャンセル"
	cont "されました"
	prompt

BattleText_NoTimeLeftToday: ; unreferenced
	text "今日の 時間は"
	line "もう ありません！"
	done

