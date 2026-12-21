BattleText:: ; used only for BANK(BattleText)

BattleText_PlayerPickedUpPayDayMoney:
	text "<PLAYER>は"
	line "@"
	text_decimal wPayDayMoney, 3, 6
	text "えん てにいれた！"
	prompt

WildPokemonAppearedText:
	text "やせいの @"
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
	line "きから おちた！"
	prompt

WildCelebiAppearedText:
	text "やせいの @"
	text_ram wEnemyMonNickname
	text_start
	line "あらわれた！"
	prompt

WantsToBattleText::
	text "<ENEMY>"
	line "しょうぶを いどむ！"
	prompt

BattleText_WildFled:
	text "やせいの @"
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
	line "どくの ダメージ！"
	prompt

HurtByBurnText:
	text "<USER>"
	line "やけどの ダメージ！"
	prompt

LeechSeedSapsText:
	text "やどりぎが"
	line "<USER>の"
	cont "からだちからを すう！"
	prompt

HasANightmareText:
	text "<USER>"
	line "あくむを みている！"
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
	cont "で かいふくした！"
	prompt

BattleText_UserRecoveredPPUsing:
	text "<USER>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "で ピーピーかいふく！"
	prompt

BattleText_TargetWasHitByFutureSight:
	text "<TARGET>"
	line "みらいよちの"
	cont "こうげきを うけた！"
	prompt

BattleText_SafeguardFaded:
	text "<USER>の"
	line "しんぴが きえた！"
	prompt

BattleText_MonsLightScreenFell:
	text_ram wStringBuffer1
	text "ポケモンの"
	line "ひかりのかべが きえた"
	prompt

BattleText_MonsReflectFaded:
	text_ram wStringBuffer1
	text "ポケモンの"
	line "リフレクターが きえた"
	prompt

BattleText_RainContinuesToFall:
	text "あめは ふりつづく"
	prompt

BattleText_TheSunlightIsStrong:
	text "ひざしが つよい"
	prompt

BattleText_TheSandstormRages:
	text "すなあらしが ふく"
	prompt

BattleText_TheRainStopped:
	text "あめは やんだ"
	prompt

BattleText_TheSunlightFaded:
	text "ひざしが よわまった"
	prompt

BattleText_TheSandstormSubsided:
	text "すなあらしは やんだ"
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
	text "えん てにいれた！"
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
	text "えん てにいれた！"
	cont "すこし ははにおくった！"
	prompt

SentHalfToMomText:
	text "はんぶん ははにおくった！"
	prompt

SentAllToMomText:
	text "ぜんぶ ははにおくった！"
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
	line "だしますか？"
	done

UnusedRivalWinText: ; unreferenced
	text "<RIVAL>「よし！"
	line "やっぱり おれの"
	cont "えらんだほうだぜ！"
	prompt

LostAgainstText:
	text "に まけた！"
	line "<ENEMY>！"
	prompt

BattleText_EnemyIsAboutToUseWillPlayerChangeMon:
	text "<ENEMY>"
	line "つぎに だすのは"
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
	text "を くりだした！"
	done

BattleText_TheresNoWillToBattle:
	text "たたかう げんきが"
	line "のこっていない！"
	prompt

BattleText_AnEGGCantBattle:
	text "タマゴは たたかえない！"
	prompt

BattleText_CantEscape2:
	text "にげられない！"
	prompt

BattleText_TheresNoEscapeFromTrainerBattle:
	text "だめだ！ しょうぶちゅうに"
	line "せなかは みせられない"
	cont "ぞ！"
	prompt

BattleText_GotAwaySafely:
	text "うまく にげきれた！"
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
	line "まきびしの ダメージ"
	prompt

RecoveredUsingText:
	text "<TARGET>"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "で かいふくした！"
	prompt

BattleText_UsersStringBuffer1Activated:
	text "<USER>の"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "が きいた！"
	prompt

BattleText_ItemsCantBeUsedHere:
	text "ここでは"
	line "つかえないよ"
	prompt

BattleText_MonIsAlreadyOut:
	text_ram wBattleMonNickname
	text_start
	line "すでに でているよ"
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
	line "だせない！"
	prompt

BattleText_MonHasNoMovesLeft:
	text_ram wBattleMonNickname
	text_start
	line "だす わざが ない！"
	done

BattleText_TargetsEncoreEnded:
	text "<TARGET>の"
	line "アンコールが とけた"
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
	text "やせいの @"
	text_ram wEnemyMonNickname
	text_start
	line "エサを たべている！"
	prompt

BattleText_WildMonIsAngry:
	text "やせいの @"
	text_ram wEnemyMonNickname
	text_start
	line "おこっている！"
	prompt

FastAsleepText:
	text "<USER>"
	line "ぐうぐう ねむっている"
	prompt

WokeUpText:
	text "<USER>"
	line "めを さました！"
	prompt

FrozenSolidText:
	text "<USER>"
	line "こおって うごけない！"
	prompt

FlinchedText:
	text "<USER>"
	line "ひるんだ！"
	prompt

MustRechargeText:
	text "<USER>"
	line "やすまないと だめだ！"
	prompt

DisabledNoMoreText:
	text "<USER>の"
	line "かなしばりが とけた"
	prompt

IsConfusedText:
	text "<USER>"
	line "こんらん している！"
	prompt

HurtItselfText:
	text "わけも わからず"
	line "じぶんを こうげきした！"
	prompt

ConfusedNoMoreText:
	text "<USER>"
	line "こんらんが とけた！"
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
	cont "で こんらんかいふく！"
	prompt

AlreadyConfusedText:
	text "<TARGET>"
	line "すでに こんらんちゅう！"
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
	line "メロメロに なった！"
	cont "<TARGET>！"
	prompt

InfatuationText:
	text "<USER>"
	line "メロメロで"
	cont "わざが だせない！"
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
	line "ひるねを はじめた！"
	prompt

WontObeyText:
	text_ram wBattleMonNickname
	text_start
	line "いうことを きかない"
	prompt

TurnedAwayText:
	text_ram wBattleMonNickname
	text_start
	line "そっぽを むいた！"
	prompt

IgnoredOrdersText:
	text_ram wBattleMonNickname
	text_start
	line "むししている！"
	prompt

IgnoredSleepingText:
	text_ram wBattleMonNickname
	text_start
	line "ねむって むしした！"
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
	cont "の ピーピーが ない！"
	prompt

WentToSleepText:
	text "<USER>"
	line "ねむって しまった！"
	done

RestedText:
	text "<USER>"
	line "ねむって げんきに"
	cont "なった！"
	done

RegainedHealthText:
	text "<USER>"
	line "からだちからが かいふくした！"
	prompt

AttackMissedText:
	text "<USER>の"
	line "こうげきは はずれた！"
	prompt

AttackMissed2Text:
	text "<USER>の"
	line "こうげきは はずれた！"
	prompt

CrashedText:
	text "<USER>"
	line "いきおい あまって"
	cont "ぶつかった！"
	prompt

UnaffectedText:
	text "<TARGET>"
	line "きいていない！"
	prompt

DoesntAffectText:
	text "<TARGET>には"
	line "こうかが ないようだ…"
	prompt

CriticalHitText:
	text "きゅうしょに あたった"
	prompt

OneHitKOText:
	text "いちげき ひっさつ！"
	prompt

SuperEffectiveText:
	text "こうかは ばつぐんだ！"
	prompt

NotVeryEffectiveText:
	text "こうかは いまひとつだ"
	prompt

TookDownWithItText:
	text "<TARGET>"
	line "<USER>も"
	cont "みちづれに した！"
	prompt

RageBuildingText:
	text "<USER>の"
	line "いかりが あがった！"
	prompt

GotAnEncoreText:
	text "<TARGET>"
	line "アンコールを うけた！"
	prompt

SharedPainText:
	text "おたがいの たいりょくを"
	line "わけあった！"
	prompt

TookAimText:
	text "<USER>"
	line "ねらいを さだめた！"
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
	line "あいてを みちづれに"
	cont "しようと している！"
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
	text "すずのねが ひびいた！"
	line ""
	prompt

FellAsleepText:
	text "<TARGET>"
	line "ねむって しまった！"
	prompt

AlreadyAsleepText:
	text "<TARGET>"
	line "もう ねむっている！"
	prompt

WasPoisonedText:
	text "<TARGET>"
	line "どくを あびた！"
	prompt

BadlyPoisonedText:
	text "<TARGET>"
	line "もうどくを あびた！"
	prompt

AlreadyPoisonedText:
	text "<TARGET>"
	line "もう どくだ！"
	prompt

SuckedHealthText:
	text "からだちからを"
	line "<TARGET>から"
	cont "すいとった！"
	prompt

DreamEatenText:
	text "<TARGET>の"
	line "ゆめを たべた！"
	prompt

WasBurnedText:
	text "<TARGET>"
	line "やけどを おった！"
	prompt

DefrostedOpponentText:
	text "<TARGET>"
	line "こおりが とけた！"
	prompt

WasFrozenText:
	text "<TARGET>"
	line "こおりついた！"
	prompt

WontRiseAnymoreText:
	text "<USER>の"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "もう あがらない！"
	prompt

WontDropAnymoreText:
	text "<TARGET>の"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "もう さがらない！"
	prompt

FledFromBattleText::
	text "<USER>"
	line "たたかいを やめた！"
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
	text "かい あたった！"
	prompt

EnemyHitTimesText:
	text "@"
	text_decimal wEnemyDamageTaken, 1, 1
	text "かい あたった！"
	prompt

MistText:
	text "<USER>"
	line "しろいきりに つつまれた！"
	prompt

ProtectedByMistText:
	text "<TARGET>"
	line "しろいきりで まもられる"
	prompt

GettingPumpedText:
	text_pause
	text "<USER>"
	line "はりきっている！"
	prompt

RecoilText:
	text "<USER>"
	line "はねかえりを うけた！"
	prompt

MadeSubstituteText:
	text "<USER>"
	line "みがわりが でた！"
	prompt

HasSubstituteText:
	text "<USER>"
	line "もう みがわりがいる"
	prompt

TooWeakSubText:
	text "からだちからが あしりず"
	line "みがわりが だせない！"
	prompt

SubTookDamageText:
	text "みがわりが"
	line "<TARGET>"
	cont "こうげきを うけた！"
	prompt

SubFadedText:
	text "<TARGET>の"
	line "みがわりが きえた！"
	prompt

MimicLearnedMoveText:
	text "<USER>"
	line "を おぼえた！"
	cont "@"
	text_ram wStringBuffer1
	text "！"
	prompt

WasSeededText:
	text "<TARGET>"
	line "タネを うえつけた！"
	prompt

EvadedText:
	text "<TARGET>"
	line "こうげきを かわした！"
	prompt

WasDisabledText:
	text "<TARGET>の"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "が ふうじられた！"
	prompt

CoinsScatteredText:
	text "あたりに こばんが"
	line "ちらばった！"
	prompt

TransformedTypeText:
	text "<USER>"
	line "に"
	cont "@"
	text_ram wStringBuffer1
	text "タイプに なった！"
	prompt

EliminatedStatsText:
	text "すべての のうちからへんかが"
	line "もとにもどった！"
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
	line "とくぼうが あがった！"
	prompt

ReflectEffectText:
	text "<USER>の"
	line "ぼうぎょが あがった！"
	prompt

NothingHappenedText:
	text "しかし なんも"
	line "おこらなかった"
	prompt

ButItFailedText:
	text "しかし うまくきまらぬ"
	prompt

ItFailedText:
	text "うまく きまらなかった"
	prompt

DidntAffect1Text:
	text "<TARGET>には"
	line "こうかが ないようだ…"
	prompt

DidntAffect2Text:
	text "<TARGET>には"
	line "こうかが ないようだ…"
	prompt

HPIsFullText:
	text "<USER>の"
	line "たいりょくは まんたんだ！"
	prompt

DraggedOutText:
	text "<USER>"
	line "ひきずり だされた！"
	prompt

ParalyzedText:
	text "<TARGET>"
	line "まひ して"
	cont "でにくい ようだ！"
	prompt

FullyParalyzedText:
	text "<USER>"
	line "からだが しびれてうごけない"
	prompt

AlreadyParalyzedText:
	text "<TARGET>"
	line "もう まひしている！"
	prompt

ProtectedByText:
	text "<TARGET>は"
	line "@"
	text_ram wStringBuffer1
	text "で まもられた！"
	prompt

MirrorMoveFailedText:
	text "オウムがえし"
	next "しっぱいした！"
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
	line "あくむを みはじめた！"
	prompt

WasDefrostedText:
	text "<USER>"
	line "こおりが とけた！"
	prompt

PutACurseText:
	text "<USER>"
	line "じぶんの たいりょくを けずり"
	para "のろった"
	line "<TARGET>！"
	prompt

ProtectedItselfText:
	text "<USER>"
	line "みをまもった！"
	prompt

ProtectingItselfText:
	text "<TARGET>"
	line "みをまもっている！"
	done

SpikesText:
	text "<TARGET>"
	line "の あしもとに"
	cont "まきびしが ちらばる"
	prompt

IdentifiedText:
	text "<USER>"
	line "をみぬいた！"
	cont "<TARGET>！"
	prompt

StartPerishText:
	text "おたがいの ポケモンは"
	line "3ターンごに"
	cont "たおれて しまう！"
	prompt

SandstormBrewedText:
	text "すなあらしが おきた！"
	prompt

BracedItselfText:
	text "<USER>"
	line "みを かまえた！"
	prompt

FellInLoveText:
	text "<TARGET>"
	line "こいに おちた！"
	prompt

CoveredByVeilText:
	text "<USER>"
	line "しんぴの ベールに"
	cont "つつまれた！"
	prompt

SafeguardProtectText:
	text "<TARGET>"
	line "しんぴのまもりに"
	cont "まもられた！"
	prompt

MagnitudeText:
	text "マグニチュード@"
	text_decimal wTextDecimalByte, 1, 1
	text "！"
	prompt

ReleasedByText:
	text "<USER>"
	line "<TARGET>は"
	cont "かいほうされた！"
	prompt

ShedLeechSeedText:
	text "<USER>"
	line "やどりぎが きえた！"
	prompt

BlewSpikesText:
	text "<USER>"
	line "まきびしを ふきとばす"
	prompt

DownpourText:
	text "あめが ふりはじめた！"
	prompt

SunGotBrightText:
	text "ひざしが つよくなった！"
	prompt

BellyDrumText:
	text "<USER>"
	line "たいりょくを けずって"
	cont "こうげきが さいだいに！"
	prompt

CopiedStatsText:
	text "<USER>"
	line "の"
	para "<TARGET>の"
	line "へんかを コピー！"
	prompt

ForesawAttackText:
	text "<USER>"
	line "こうげきを よちした！"
	prompt

BeatUpAttackText:
	text_ram wStringBuffer1
	text "の"
	line "こうげき！"
	done

PresentFailedText:
	text "<TARGET>"
	line "うけとらなかった！"
	prompt

IgnoredOrders2Text:
	text "<USER>"
	line "むししている！"
	prompt

BattleText_LinkErrorBattleCanceled:
	text "つうしん エラー…"
	para "しょうぶは"
	line "キャンセル されました"
	prompt

BattleText_NoTimeLeftToday: ; unreferenced
	text "きょうの じかんは"
	line "もう ありません！"
	done

