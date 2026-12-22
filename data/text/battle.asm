BattleText:: ; used only for BANK(BattleText)

BattleText_PlayerPickedUpPayDayMoney:
	text "<PLAYER>は@"
	text_decimal wPayDayMoney, 3, 6
	text "えん手に入れた！"
	prompt

WildPokemonAppearedText:
	text "野生の@"
	text_ram wEnemyMonNickname
	text_start
	line "あらわれた！"
	prompt

HookedPokemonAttackedText:
	text "つれた@"
	text_ram wEnemyMonNickname
	text_start
	line "おそいかか<KOUGEKI>！"
	prompt

PokemonFellFromTreeText:
	text_ram wEnemyMonNickname
	text_start
	line "きからおちた！"
	prompt

WildCelebiAppearedText:
	text "野生の@"
	text_ram wEnemyMonNickname
	text_start
	line "あらわれた！"
	prompt

WantsToBattleText::
	text "<ENEMY>勝負を"
	line "いどむ！"
	prompt

BattleText_WildFled:
	text "野生の@"
	text_ram wEnemyMonNickname
	text_start
	line "にげだした！"
	prompt

BattleText_EnemyFled:
	text "てきの@"
	text_ram wEnemyMonNickname
	text_start
	line "にげだした！"
	prompt

HurtByPoisonText:
	text "<USER>どくの"
	line "ダメージ！"
	prompt

HurtByBurnText:
	text "<USER>やけどの"
	line "ダメージ！"
	prompt

LeechSeedSapsText:
	text "やどりぎが"
	line "<USER>の体力を"
	cont "すう！"
	prompt

HasANightmareText:
	text "<USER>あくむを"
	line "見<WATASHI>！"
	prompt

HurtByCurseText:
	text "<USER>のろわれ"
	line "<WATASHI>！"
	prompt

SandstormHitsText:
	text "すなあらしが"
	line "<USER>！"
	prompt

PerishCountText:
	text "<USER>のほろび"
	line "のカウント@"
	text_decimal wTextDecimalByte, 1, 1
	text "！"
	prompt

BattleText_TargetRecoveredWithItem:
	text "<TARGET>@"
	text_ram wStringBuffer1
	text_start
	cont "で回復した！"
	prompt

BattleText_UserRecoveredPPUsing:
	text "<USER>@"
	text_ram wStringBuffer1
	text_start
	cont "でピーピー回復！"
	prompt

BattleText_TargetWasHitByFutureSight:
	text "<TARGET>みらい"
	line "よちのこうげきを"
	cont "うけた！"
	prompt

BattleText_SafeguardFaded:
	text "<USER>のしんぴ"
	line "がきえた！"
	prompt

BattleText_MonsLightScreenFell:
	text_ram wStringBuffer1
	text "<POKEMON>の光のか"
	line "べがきえた"
	prompt

BattleText_MonsReflectFaded:
	text_ram wStringBuffer1
	text "<POKEMON>の"
	line "リフレクターが"
	cont "きえた"
	prompt

BattleText_RainContinuesToFall:
	text "雨はふりつづく"
	prompt

BattleText_TheSunlightIsStrong:
	text "ひざしが強い"
	prompt

BattleText_TheSandstormRages:
	text "すなあらしがふく"
	prompt

BattleText_TheRainStopped:
	text "雨はやんだ"
	prompt

BattleText_TheSunlightFaded:
	text "ひざしがよわま<KOUGEKI>"
	prompt

BattleText_TheSandstormSubsided:
	text "すなあらしはやんだ"
	prompt

BattleText_EnemyMonFainted:
	text "てきの@"
	text_ram wEnemyMonNickname
	text_start
	line "たおれた！"
	prompt

GotMoneyForWinningText:
	text "<PLAYER>は@"
	text_decimal wBattleReward, 3, 6
	text "えん手に入れた！"
	prompt

BattleText_EnemyWasDefeated:
	text "をたおした！"
	line "<ENEMY>！"
	prompt

TiedAgainstText:
	text "<ENEMY>ひきわ"
	line "けた！"
	prompt

SentSomeToMomText:
	text "<PLAYER>は@"
	text_decimal wBattleReward, 3, 6
	text "えん手に入れた！"
	line "すこしははに"
	cont "おく<KOUGEKI>！"
	prompt

SentHalfToMomText:
	text "はんぶんははに"
	line "おく<KOUGEKI>！"
	prompt

SentAllToMomText:
	text "全部ははにお"
	line "く<KOUGEKI>！"
	prompt

UnusedRivalLossText: ; unreferenced
	text "<RIVAL>「えっ？"
	line "そっちにすればよ"
	cont "か<KOUGEKI>な！"
	prompt

BattleText_MonFainted:
	text_ram wBattleMonNickname
	text_start
	line "たおれた！"
	prompt

BattleText_UseNextMon:
	text "次の<POKEMON>を"
	line "だしますか？"
	done

UnusedRivalWinText: ; unreferenced
	text "<RIVAL>「よし！"
	line "やっぱりおれの"
	cont "えらんだほうだぜ！"
	prompt

LostAgainstText:
	text "に負けた！"
	line "<ENEMY>！"
	prompt

BattleText_EnemyIsAboutToUseWillPlayerChangeMon:
	text "<ENEMY>つぎに"
	line "だすのは@"
	text_ram wEnemyMonNickname
	text "。"
	para "<PLAYER>もか"
	line "えますか？"
	done

BattleText_EnemySentOut:
	text "<ENEMY>は@"
	text_ram wEnemyMonNickname
	text "をくりだした！"
	done

BattleText_TheresNoWillToBattle:
	text "戦う元気がのこ<TM>"
	line "いない！"
	prompt

BattleText_AnEGGCantBattle:
	text "タマゴはたたか"
	line "えない！"
	prompt

BattleText_CantEscape2:
	text "にげられない！"
	prompt

BattleText_TheresNoEscapeFromTrainerBattle:
	text "だめだ！勝負ちゅう"
	line "にせなかはみせられ"
	cont "ないぞ！"
	prompt

BattleText_GotAwaySafely:
	text "うまくにげきれた！"
	prompt

BattleText_UserFledUsingAStringBuffer1:
	text "<USER>@"
	text_ram wStringBuffer1
	text_start
	cont "でにげだした！"
	prompt

BattleText_CantEscape:
	text "にげられない！"
	prompt

BattleText_UserHurtBySpikes:
	text "<USER>まきびし"
	line "のダメージ"
	prompt

RecoveredUsingText:
	text "<TARGET>@"
	text_ram wStringBuffer1
	text_start
	cont "で回復した！"
	prompt

BattleText_UsersStringBuffer1Activated:
	text "<USER>の@"
	text_ram wStringBuffer1
	text_start
	cont "がきいた！"
	prompt

BattleText_ItemsCantBeUsedHere:
	text "ここではつか"
	line "えないよ"
	prompt

BattleText_MonIsAlreadyOut:
	text_ram wBattleMonNickname
	text_start
	line "すでにで<WATASHI>よ"
	prompt

BattleText_MonCantBeRecalled:
	text_ram wBattleMonNickname
	text_start
	line "もどせない！"
	prompt

BattleText_TheresNoPPLeftForThisMove:
	text "そのわざのピーピー"
	line "がない！"
	prompt

BattleText_TheMoveIsDisabled:
	text "そのわざはだせ"
	line "ない！"
	prompt

BattleText_MonHasNoMovesLeft:
	text_ram wBattleMonNickname
	text_start
	line "だすわざがない！"
	done

BattleText_TargetsEncoreEnded:
	text "<TARGET>の"
	line "アンコールがとけた"
	prompt

BattleText_StringBuffer1GrewToLevel:
	text_ram wStringBuffer1
	text_start
	line "レベルが@"
	text_decimal wCurPartyLevel, 1, 3
	text "！@"
	sound_dex_fanfare_50_79
	text_end

	text_end ; unreferenced

BattleText_WildMonIsEating:
	text "野生の@"
	text_ram wEnemyMonNickname
	text_start
	line "エサを食べ<WATASHI>！"
	prompt

BattleText_WildMonIsAngry:
	text "野生の@"
	text_ram wEnemyMonNickname
	text_start
	line "おこっ<WATASHI>！"
	prompt

FastAsleepText:
	text "<USER>ぐうぐう"
	line "ねむっ<WATASHI>"
	prompt

WokeUpText:
	text "<USER>めを"
	line "さました！"
	prompt

FrozenSolidText:
	text "<USER>こお<TM>"
	line "うごけない！"
	prompt

FlinchedText:
	text "<USER>ひる"
	line "んだ！"
	prompt

MustRechargeText:
	text "<USER>やすまな"
	line "いとだめだ！"
	prompt

DisabledNoMoreText:
	text "<USER>のか"
	line "なしばりがとけた"
	prompt

IsConfusedText:
	text "<USER>こんらん"
	line "し<WATASHI>！"
	prompt

HurtItselfText:
	text "わけもわからず"
	line "自分をこうげき"
	cont "した！"
	prompt

ConfusedNoMoreText:
	text "<USER>こんらん"
	line "がとけた！"
	prompt

BecameConfusedText:
	text "<TARGET>こんら"
	line "ん下！"
	prompt

BattleText_ItemHealedConfusion:
	text "<TARGET>@"
	text_ram wStringBuffer1
	text_start
	cont "でこんらん回復！"
	prompt

AlreadyConfusedText:
	text "<TARGET>すでに"
	line "こんらんちゅう！"
	prompt

BattleText_UsersHurtByStringBuffer1:
	text "<USER>@"
	text_ram wStringBuffer1
	text_start
	cont "のダメージ！"
	prompt

BattleText_UserWasReleasedFromStringBuffer1:
	text "<USER>@"
	text_ram wStringBuffer1
	text_start
	cont "からぬけだした！"
	prompt

UsedBindText:
	text "<USER>しめつけ"
	line "た！<TARGET>！"
	prompt

WhirlpoolTrapText:
	text "<TARGET>とらわ"
	line "れた！"
	prompt

FireSpinTrapText:
	text "<TARGET>とらわ"
	line "れた！"
	prompt

WrappedByText:
	text "<TARGET>"
	line "<USER>にまきつ"
	cont "かれた！"
	prompt

ClampedByText:
	text "<TARGET>"
	line "<USER>には"
	cont "さまれた！"
	prompt

StoringEnergyText:
	text "<USER>がまん"
	line "し<WATASHI>！"
	prompt

UnleashedEnergyText:
	text "<USER>がまんを"
	line "といた！"
	prompt

HungOnText:
	text "<TARGET>@"
	text_ram wStringBuffer1
	text_start
	cont "でこらえた！"
	prompt

EnduredText:
	text "<TARGET>こら"
	line "えた！"
	prompt

InLoveWithText:
	text "<USER>"
	line "メロメロにな<KOUGEKI>！"
	cont "<TARGET>！"
	prompt

InfatuationText:
	text "<USER>メロメロ"
	line "でわざがだせない！"
	prompt

DisabledMoveText:
	text "<USER>の@"
	text_ram wStringBuffer1
	text_start
	cont "がふうじられた！"
	prompt

LoafingAroundText:
	text_ram wBattleMonNickname
	text_start
	line "な負け<WATASHI>"
	prompt

BeganToNapText:
	text_ram wBattleMonNickname
	text_start
	line "ひるねを始めた！"
	prompt

WontObeyText:
	text_ram wBattleMonNickname
	text_start
	line "いうことをきかない"
	prompt

TurnedAwayText:
	text_ram wBattleMonNickname
	text_start
	line "そっぽをむいた！"
	prompt

IgnoredOrdersText:
	text_ram wBattleMonNickname
	text_start
	line "むしし<WATASHI>！"
	prompt

IgnoredSleepingText:
	text_ram wBattleMonNickname
	text_start
	line "ねむ<TM>むしした！"
	prompt

NoPPLeftText:
	text "しかしそのわざは"
	line "ピーピーがない！"
	prompt

HasNoPPLeftText:
	text "<USER>の@"
	text_ram wStringBuffer2
	text_start
	cont "のピーピーがない！"
	prompt

WentToSleepText:
	text "<USER>ねむ<TM>"
	line "しま<KOUGEKI>！"
	done

RestedText:
	text "<USER>ねむ<TM>"
	line "元気にな<KOUGEKI>！"
	done

RegainedHealthText:
	text "<USER>体力が"
	line "回復した！"
	prompt

AttackMissedText:
	text "<USER>のこうげ"
	line "きははずれた！"
	prompt

AttackMissed2Text:
	text "<USER>のこうげ"
	line "きははずれた！"
	prompt

CrashedText:
	text "<USER>いき"
	line "おいあま<TM>ぶつ"
	cont "か<KOUGEKI>！"
	prompt

UnaffectedText:
	text "<TARGET>きいてい"
	line "ない！"
	prompt

DoesntAffectText:
	text "<TARGET>にはこう"
	line "かがないようだ…"
	prompt

CriticalHitText:
	text "急所にあた<KOUGEKI>"
	prompt

OneHitKOText:
	text "いちげきひっさつ！"
	prompt

SuperEffectiveText:
	text "効果はばつぐんだ！"
	prompt

NotVeryEffectiveText:
	text "効果はいまひとつだ"
	prompt

TookDownWithItText:
	text "<TARGET>"
	line "<USER>もみちづ"
	cont "れに下！"
	prompt

RageBuildingText:
	text "<USER>のいか"
	line "りがあが<KOUGEKI>！"
	prompt

GotAnEncoreText:
	text "<TARGET>"
	line "アンコールを"
	cont "うけた！"
	prompt

SharedPainText:
	text "おたがいの体力を"
	line "わけあ<KOUGEKI>！"
	prompt

TookAimText:
	text "<USER>ねらいを"
	line "さだめた！"
	prompt

SketchedText:
	text "<USER>を"
	line "スケッチした！@"
	text_ram wStringBuffer1
	text "！"
	prompt

DestinyBondEffectText:
	text "<USER>相手を"
	line "みちづれにしようと"
	cont "し<WATASHI>！"
	prompt

SpiteEffectText:
	text "<TARGET>の@"
	text_ram wStringBuffer1
	text_start
	cont "が@"
	text_decimal wTextDecimalByte, 1, 1
	text "へ<KOUGEKI>！"
	prompt

BellChimedText:
	text "すずのねがひび"
	line "いた！"
	prompt

FellAsleepText:
	text "<TARGET>ねむ<TM>"
	line "しま<KOUGEKI>！"
	prompt

AlreadyAsleepText:
	text "<TARGET>もうね"
	line "むっ<WATASHI>！"
	prompt

WasPoisonedText:
	text "<TARGET>どくを"
	line "あびた！"
	prompt

BadlyPoisonedText:
	text "<TARGET>もうどく"
	line "をあびた！"
	prompt

AlreadyPoisonedText:
	text "<TARGET>もうど"
	line "くだ！"
	prompt

SuckedHealthText:
	text "体力を<TARGET>か"
	line "らすいと<KOUGEKI>！"
	prompt

DreamEatenText:
	text "<TARGET>のゆめを"
	line "食べた！"
	prompt

WasBurnedText:
	text "<TARGET>やけどを"
	line "お<KOUGEKI>！"
	prompt

DefrostedOpponentText:
	text "<TARGET>こおりが"
	line "とけた！"
	prompt

WasFrozenText:
	text "<TARGET>こおりつ"
	line "いた！"
	prompt

WontRiseAnymoreText:
	text "<USER>の@"
	text_ram wStringBuffer2
	text_start
	cont "もうあがらない！"
	prompt

WontDropAnymoreText:
	text "<TARGET>の@"
	text_ram wStringBuffer2
	text_start
	cont "もうさがらない！"
	prompt

FledFromBattleText::
	text "<USER>た高いを"
	line "やめた！"
	prompt

FledInFearText:
	text "<TARGET>おびえて"
	line "にげた！"
	prompt

BlownAwayText:
	text "<TARGET>ふきと"
	line "ばされた！"
	prompt

PlayerHitTimesText:
	text "@"
	text_decimal wPlayerDamageTaken, 1, 1
	text "かいあた<KOUGEKI>！"
	prompt

EnemyHitTimesText:
	text "@"
	text_decimal wEnemyDamageTaken, 1, 1
	text "かいあた<KOUGEKI>！"
	prompt

MistText:
	text "<USER>しろいき"
	line "りにつつまれた！"
	prompt

ProtectedByMistText:
	text "<TARGET>しろいき"
	line "りでまもられる"
	prompt

GettingPumpedText:
	text_pause
	text "<USER>は"
	line "りきっ<WATASHI>！"
	prompt

RecoilText:
	text "<USER>はねか"
	line "えりをうけた！"
	prompt

MadeSubstituteText:
	text "<USER>みが"
	line "わりがでた！"
	prompt

HasSubstituteText:
	text "<USER>もうみが"
	line "わりがいる"
	prompt

TooWeakSubText:
	text "体力がたりずみが"
	line "わりがだせない！"
	prompt

SubTookDamageText:
	text "みがわりが"
	line "<TARGET>こうげき"
	cont "をうけた！"
	prompt

SubFadedText:
	text "<TARGET>のみが"
	line "わりがきえた！"
	prompt

MimicLearnedMoveText:
	text "<USER>を"
	line "覚えた！@"
	text_ram wStringBuffer1
	text "！"
	prompt

WasSeededText:
	text "<TARGET>タネを"
	line "うえつけた！"
	prompt

EvadedText:
	text "<TARGET>こうげき"
	line "をかわした！"
	prompt

WasDisabledText:
	text "<TARGET>の@"
	text_ram wStringBuffer1
	text_start
	cont "がふうじられた！"
	prompt

CoinsScatteredText:
	text "あたりにこばんが"
	line "ちらば<KOUGEKI>！"
	prompt

TransformedTypeText:
	text "<USER>に@"
	text_ram wStringBuffer1
	text "タイプにな<KOUGEKI>！"
	prompt

EliminatedStatsText:
	text "すべての能力へんか"
	line "がもとにもど<KOUGEKI>！"
	prompt

TransformedText:
	text "<USER>に@"
	text_ram wStringBuffer1
	text "！"
	prompt

LightScreenEffectText:
	text "<USER>のと"
	line "くぼうがあが<KOUGEKI>！"
	prompt

ReflectEffectText:
	text "<USER>のぼう"
	line "ぎょがあが<KOUGEKI>！"
	prompt

NothingHappenedText:
	text "しかしなんもおこら"
	line "なか<KOUGEKI>"
	prompt

ButItFailedText:
	text "しかしうまくき"
	line "まらぬ"
	prompt

ItFailedText:
	text "うまくきまらな"
	line "か<KOUGEKI>"
	prompt

DidntAffect1Text:
	text "<TARGET>にはこう"
	line "かがないようだ…"
	prompt

DidntAffect2Text:
	text "<TARGET>にはこう"
	line "かがないようだ…"
	prompt

HPIsFullText:
	text "<USER>の体力は"
	line "まんたんだ！"
	prompt

DraggedOutText:
	text "<USER>ひきずり"
	line "だされた！"
	prompt

ParalyzedText:
	text "<TARGET>まひして"
	line "でにくいようだ！"
	prompt

FullyParalyzedText:
	text "<USER>体が"
	line "しびれてうごけない"
	prompt

AlreadyParalyzedText:
	text "<TARGET>もうまひ"
	line "し<WATASHI>！"
	prompt

ProtectedByText:
	text "<TARGET>は@"
	text_ram wStringBuffer1
	text "でまもられた！"
	prompt

MirrorMoveFailedText:
	text "オウムがえし"
	next "失敗した！"
	prompt

StoleText:
	text "<USER>からう"
	line "ば<KOUGEKI>！@"
	text_ram wStringBuffer1
	text "！"
	prompt

CantEscapeNowText:
	text "<TARGET>にげられ"
	line "ない！"
	prompt

StartedNightmareText:
	text "<TARGET>あくむを"
	line "み始めた！"
	prompt

WasDefrostedText:
	text "<USER>こおりが"
	line "とけた！"
	prompt

PutACurseText:
	text "<USER>自分の"
	line "体力をけずり"
	para "のろ<KOUGEKI>"
	line "<TARGET>！"
	prompt

ProtectedItselfText:
	text "<USER>みを"
	line "守<KOUGEKI>！"
	prompt

ProtectingItselfText:
	text "<TARGET>みを"
	line "守っ<WATASHI>！"
	done

SpikesText:
	text "<TARGET>のあしも"
	line "とにまきびしが"
	cont "ちらばる"
	prompt

IdentifiedText:
	text "<USER>をみぬい"
	line "た！<TARGET>！"
	prompt

StartPerishText:
	text "おたがいの<POKEMON>"
	line "は3ターンごに"
	cont "たおれてしまう！"
	prompt

SandstormBrewedText:
	text "すなあらしが"
	line "起きた！"
	prompt

BracedItselfText:
	text "<USER>みをか"
	line "まえた！"
	prompt

FellInLoveText:
	text "<TARGET>こいに"
	line "おちた！"
	prompt

CoveredByVeilText:
	text "<USER>しんぴの"
	line "ベールにつつま"
	cont "れた！"
	prompt

SafeguardProtectText:
	text "<TARGET>しんぴの"
	line "まもりにまも"
	cont "られた！"
	prompt

MagnitudeText:
	text "マグニチュード@"
	text_decimal wTextDecimalByte, 1, 1
	text "！"
	prompt

ReleasedByText:
	text "<USER>"
	line "<TARGET>はか"
	cont "いほうされた！"
	prompt

ShedLeechSeedText:
	text "<USER>やどりぎ"
	line "がきえた！"
	prompt

BlewSpikesText:
	text "<USER>まきびし"
	line "をふきとばす"
	prompt

DownpourText:
	text "雨がふり始めた！"
	prompt

SunGotBrightText:
	text "ひざしが強く"
	line "な<KOUGEKI>！"
	prompt

BellyDrumText:
	text "<USER>体力を"
	line "けず<TM>こうげきが"
	cont "さいだいに！"
	prompt

CopiedStatsText:
	text "<USER>の"
	para "<TARGET>のへんか"
	line "をコピー！"
	prompt

ForesawAttackText:
	text "<USER>こうげき"
	line "をよちした！"
	prompt

BeatUpAttackText:
	text_ram wStringBuffer1
	text "のこうげき！"
	done

PresentFailedText:
	text "<TARGET>うけと"
	line "らなか<KOUGEKI>！"
	prompt

IgnoredOrders2Text:
	text "<USER>むしして"
	line "いる！"
	prompt

BattleText_LinkErrorBattleCanceled:
	text "通信エラー…"
	para "勝負はキャンセル"
	line "されました"
	prompt

BattleText_NoTimeLeftToday: ; unreferenced
	text "今日の時間はも"
	line "うありません！"
	done

