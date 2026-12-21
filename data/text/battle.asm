BattleText:: ; used only for BANK(BattleText)

BattleText_PlayerPickedUpPayDayMoney:
	text "<PLAYER>撿到了"
	line "@"
	text_decimal wPayDayMoney, 3, 6
	text "元！"
	prompt

WildPokemonAppearedText:
	text "野生的@"
	text_ram wEnemyMonNickname
	text_start
	line "出現了！"
	prompt

HookedPokemonAttackedText:
	text "上鉤的@"
	text_ram wEnemyMonNickname
	text_start
	line "發動了攻擊！"
	prompt

PokemonFellFromTreeText:
	text_ram wEnemyMonNickname
	text_start
	line "從樹上掉下來了！"
	prompt

WildCelebiAppearedText:
	text "野生的@"
	text_ram wEnemyMonNickname
	text_start
	line "出現了！"
	prompt

WantsToBattleText::
	text "<ENEMY>"
	line "想要對戰！"
	prompt

BattleText_WildFled:
	text "野生的@"
	text_ram wEnemyMonNickname
	text_start
	line "逃走了！"
	prompt

BattleText_EnemyFled:
	text "對方的@"
	text_ram wEnemyMonNickname
	text_start
	line "逃走了！"
	prompt

HurtByPoisonText:
	text "<USER>"
	line "受到了毒的傷害！"
	prompt

HurtByBurnText:
	text "<USER>"
	line "受到了灼傷的傷害！"
	prompt

LeechSeedSapsText:
	text "寄生種子吸取了"
	line "<USER>的"
	cont "體力！"
	prompt

HasANightmareText:
	text "<USER>"
	line "正在做惡夢！"
	prompt

HurtByCurseText:
	text "<USER>"
	line "受到了詛咒！"
	prompt

SandstormHitsText:
	text "沙暴襲擊了"
	line "<USER>！"
	prompt

PerishCountText:
	text "<USER>的"
	line "滅亡倒數：@"
	text_decimal wTextDecimalByte, 1, 1
	text "！"
	prompt

BattleText_TargetRecoveredWithItem:
	text "<TARGET>"
	line "用@"
	text_ram wStringBuffer1
	text_start
	cont "回復了！"
	prompt

BattleText_UserRecoveredPPUsing:
	text "<USER>"
	line "用@"
	text_ram wStringBuffer1
	text_start
	cont "回復了ＰＰ！"
	prompt

BattleText_TargetWasHitByFutureSight:
	text "<TARGET>"
	line "受到了預知未來的"
	cont "攻擊！"
	prompt

BattleText_SafeguardFaded:
	text "<USER>的"
	line "神秘守護消失了！"
	prompt

BattleText_MonsLightScreenFell:
	text_ram wStringBuffer1
	text "寶可夢的"
	line "光牆消失了！"
	prompt

BattleText_MonsReflectFaded:
	text_ram wStringBuffer1
	text "寶可夢的"
	line "反射壁消失了！"
	prompt

BattleText_RainContinuesToFall:
	text "雨繼續下著。"
	prompt

BattleText_TheSunlightIsStrong:
	text "陽光很強烈。"
	prompt

BattleText_TheSandstormRages:
	text "沙暴正在肆虐。"
	prompt

BattleText_TheRainStopped:
	text "雨停了。"
	prompt

BattleText_TheSunlightFaded:
	text "陽光變弱了。"
	prompt

BattleText_TheSandstormSubsided:
	text "沙暴停止了。"
	prompt

BattleText_EnemyMonFainted:
	text "對方的@"
	text_ram wEnemyMonNickname
	text_start
	line "倒下了！"
	prompt

GotMoneyForWinningText:
	text "<PLAYER>贏得了"
	line "@"
	text_decimal wBattleReward, 3, 6
	text "元！"
	prompt

BattleText_EnemyWasDefeated:
	text "打倒了"
	line "<ENEMY>！"
	prompt

TiedAgainstText:
	text "<ENEMY>"
	line "與你打成平手！"
	prompt

SentSomeToMomText:
	text "<PLAYER>贏得了"
	line "@"
	text_decimal wBattleReward, 3, 6
	text "元！"
	cont "存了一些給媽媽！"
	prompt

SentHalfToMomText:
	text "存了一半給媽媽！"
	prompt

SentAllToMomText:
	text "全部存給媽媽了！"
	prompt

UnusedRivalLossText: ; unreferenced
	text "<RIVAL>：咦？"
	line "早知道就選你的"
	cont "寶可夢！"
	prompt

BattleText_MonFainted:
	text_ram wBattleMonNickname
	text_start
	line "倒下了！"
	prompt

BattleText_UseNextMon:
	text "要派出下一隻"
	line "寶可夢嗎？"
	done

UnusedRivalWinText: ; unreferenced
	text "<RIVAL>：太好了！"
	line "我果然選對了"
	cont "寶可夢！"
	prompt

LostAgainstText:
	text "輸給了"
	line "<ENEMY>！"
	prompt

BattleText_EnemyIsAboutToUseWillPlayerChangeMon:
	text "<ENEMY>"
	line "即將派出"
	cont "@"
	text_ram wEnemyMonNickname
	text "。"
	para "<PLAYER>要換"
	line "寶可夢嗎？"
	done

BattleText_EnemySentOut:
	text "<ENEMY>"
	line "派出了"
	cont "@"
	text_ram wEnemyMonNickname
	text "！"
	done

BattleText_TheresNoWillToBattle:
	text "已經沒有戰鬥的"
	line "意志了！"
	prompt

BattleText_AnEGGCantBattle:
	text "蛋不能戰鬥！"
	prompt

BattleText_CantEscape2:
	text "逃不掉！"
	prompt

BattleText_TheresNoEscapeFromTrainerBattle:
	text "不行！不能從"
	line "訓練家對戰中"
	cont "逃走！"
	prompt

BattleText_GotAwaySafely:
	text "順利逃走了！"
	prompt

BattleText_UserFledUsingAStringBuffer1:
	text "<USER>"
	line "用@"
	text_ram wStringBuffer1
	text_start
	cont "逃走了！"
	prompt

BattleText_CantEscape:
	text "逃不掉！"
	prompt

BattleText_UserHurtBySpikes:
	text "<USER>"
	line "受到了撒菱的傷害！"
	prompt

RecoveredUsingText:
	text "<TARGET>"
	line "用@"
	text_ram wStringBuffer1
	text_start
	cont "回復了！"
	prompt

BattleText_UsersStringBuffer1Activated:
	text "<USER>的"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "發揮了效果！"
	prompt

BattleText_ItemsCantBeUsedHere:
	text "這裡不能"
	line "使用道具。"
	prompt

BattleText_MonIsAlreadyOut:
	text_ram wBattleMonNickname
	text_start
	line "已經在場上了。"
	prompt

BattleText_MonCantBeRecalled:
	text_ram wBattleMonNickname
	text_start
	line "無法收回來！"
	prompt

BattleText_TheresNoPPLeftForThisMove:
	text "這個招式已經"
	line "沒有ＰＰ了！"
	prompt

BattleText_TheMoveIsDisabled:
	text "這個招式"
	line "被封住了！"
	prompt

BattleText_MonHasNoMovesLeft:
	text_ram wBattleMonNickname
	text_start
	line "沒有招式可用了！"
	done

BattleText_TargetsEncoreEnded:
	text "<TARGET>的"
	line "再來一次結束了！"
	prompt

BattleText_StringBuffer1GrewToLevel:
	text_ram wStringBuffer1
	text_start
	line "升到了等級@"
	text_decimal wCurPartyLevel, 1, 3
	text "！@"
	sound_dex_fanfare_50_79
	text_end

	text_end ; unreferenced

BattleText_WildMonIsEating:
	text "野生的@"
	text_ram wEnemyMonNickname
	text_start
	line "正在吃東西！"
	prompt

BattleText_WildMonIsAngry:
	text "野生的@"
	text_ram wEnemyMonNickname
	text_start
	line "生氣了！"
	prompt

FastAsleepText:
	text "<USER>"
	line "正在呼呼大睡！"
	prompt

WokeUpText:
	text "<USER>"
	line "醒過來了！"
	prompt

FrozenSolidText:
	text "<USER>"
	line "被凍住了！"
	prompt

FlinchedText:
	text "<USER>"
	line "畏縮了！"
	prompt

MustRechargeText:
	text "<USER>"
	line "需要休息！"
	prompt

DisabledNoMoreText:
	text "<USER>的"
	line "定身法解除了！"
	prompt

IsConfusedText:
	text "<USER>"
	line "混亂了！"
	prompt

HurtItselfText:
	text "在混亂中"
	line "攻擊了自己！"
	prompt

ConfusedNoMoreText:
	text "<USER>"
	line "不再混亂了！"
	prompt

BecameConfusedText:
	text "<TARGET>"
	line "陷入了混亂！"
	prompt

BattleText_ItemHealedConfusion:
	text "<TARGET>"
	line "用@"
	text_ram wStringBuffer1
	text_start
	cont "治好了混亂。"
	prompt

AlreadyConfusedText:
	text "<TARGET>"
	line "已經混亂了！"
	prompt

BattleText_UsersHurtByStringBuffer1:
	text "<USER>"
	line "受到了@"
	text_ram wStringBuffer1
	text_start
	cont "的傷害！"
	prompt

BattleText_UserWasReleasedFromStringBuffer1:
	text "<USER>"
	line "從@"
	text_ram wStringBuffer1
	text_start
	cont "中掙脫了！"
	prompt

UsedBindText:
	text "<USER>"
	line "綁緊了"
	cont "<TARGET>！"
	prompt

WhirlpoolTrapText:
	text "<TARGET>"
	line "被困住了！"
	prompt

FireSpinTrapText:
	text "<TARGET>"
	line "被困住了！"
	prompt

WrappedByText:
	text "<TARGET>"
	line "被<USER>"
	cont "緊緊纏住了！"
	prompt

ClampedByText:
	text "<TARGET>"
	line "被<USER>"
	cont "夾住了！"
	prompt

StoringEnergyText:
	text "<USER>"
	line "正在積蓄力量！"
	prompt

UnleashedEnergyText:
	text "<USER>"
	line "釋放了力量！"
	prompt

HungOnText:
	text "<TARGET>"
	line "靠@"
	text_ram wStringBuffer1
	text_start
	cont "撐住了！"
	prompt

EnduredText:
	text "<TARGET>"
	line "挺住了攻擊！"
	prompt

InLoveWithText:
	text "<USER>"
	line "愛上了"
	cont "<TARGET>！"
	prompt

InfatuationText:
	text "<USER>"
	line "因為著迷而"
	cont "無法攻擊！"
	prompt

DisabledMoveText:
	text "<USER>的"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "被封住了！"
	prompt

LoafingAroundText:
	text_ram wBattleMonNickname
	text_start
	line "在偷懶。"
	prompt

BeganToNapText:
	text_ram wBattleMonNickname
	text_start
	line "開始打瞌睡！"
	prompt

WontObeyText:
	text_ram wBattleMonNickname
	text_start
	line "不聽指揮！"
	prompt

TurnedAwayText:
	text_ram wBattleMonNickname
	text_start
	line "把頭轉開了！"
	prompt

IgnoredOrdersText:
	text_ram wBattleMonNickname
	text_start
	line "無視了命令！"
	prompt

IgnoredSleepingText:
	text_ram wBattleMonNickname
	text_start
	line "無視命令睡著了！"
	prompt

NoPPLeftText:
	text "但是這個招式"
	line "沒有ＰＰ了！"
	prompt

HasNoPPLeftText:
	text "<USER>的"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "沒有ＰＰ了！"
	prompt

WentToSleepText:
	text "<USER>"
	line "睡著了！"
	done

RestedText:
	text "<USER>"
	line "睡著並恢復了"
	cont "健康！"
	done

RegainedHealthText:
	text "<USER>"
	line "回復了體力！"
	prompt

AttackMissedText:
	text "<USER>的"
	line "攻擊沒有打中！"
	prompt

AttackMissed2Text:
	text "<USER>的"
	line "攻擊沒有打中！"
	prompt

CrashedText:
	text "<USER>"
	line "收不住勢"
	cont "撞了上去！"
	prompt

UnaffectedText:
	text "<TARGET>"
	line "毫無影響！"
	prompt

DoesntAffectText:
	text "對<TARGET>"
	line "沒有效果！"
	prompt

CriticalHitText:
	text "擊中了要害！"
	prompt

OneHitKOText:
	text "一擊必殺！"
	prompt

SuperEffectiveText:
	text "效果絕佳！"
	prompt

NotVeryEffectiveText:
	text "效果不太理想……"
	prompt

TookDownWithItText:
	text "<TARGET>"
	line "和<USER>"
	cont "同歸於盡了！"
	prompt

RageBuildingText:
	text "<USER>的"
	line "怒氣上升了！"
	prompt

GotAnEncoreText:
	text "<TARGET>"
	line "中了再來一次！"
	prompt

SharedPainText:
	text "雙方分擔了"
	line "痛楚！"
	prompt

TookAimText:
	text "<USER>"
	line "瞄準了目標！"
	prompt

SketchedText:
	text "<USER>"
	line "寫生了"
	cont "@"
	text_ram wStringBuffer1
	text "！"
	prompt

DestinyBondEffectText:
	text "<USER>"
	line "想和對手"
	cont "同歸於盡！"
	prompt

SpiteEffectText:
	text "<TARGET>的"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "減少了@"
	text_decimal wTextDecimalByte, 1, 1
	text "點ＰＰ！"
	prompt

BellChimedText:
	text "鈴聲響起了！"
	line ""
	prompt

FellAsleepText:
	text "<TARGET>"
	line "睡著了！"
	prompt

AlreadyAsleepText:
	text "<TARGET>"
	line "已經睡著了！"
	prompt

WasPoisonedText:
	text "<TARGET>"
	line "中毒了！"
	prompt

BadlyPoisonedText:
	text "<TARGET>"
	line "中了劇毒！"
	prompt

AlreadyPoisonedText:
	text "<TARGET>"
	line "已經中毒了！"
	prompt

SuckedHealthText:
	text "吸取了"
	line "<TARGET>的"
	cont "體力！"
	prompt

DreamEatenText:
	text "<TARGET>的"
	line "夢被吃掉了！"
	prompt

WasBurnedText:
	text "<TARGET>"
	line "被灼傷了！"
	prompt

DefrostedOpponentText:
	text "<TARGET>"
	line "解凍了！"
	prompt

WasFrozenText:
	text "<TARGET>"
	line "被凍住了！"
	prompt

WontRiseAnymoreText:
	text "<USER>的"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "無法再提升了！"
	prompt

WontDropAnymoreText:
	text "<TARGET>的"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "無法再降低了！"
	prompt

FledFromBattleText::
	text "<USER>"
	line "從戰鬥中逃走了！"
	prompt

FledInFearText:
	text "<TARGET>"
	line "害怕地逃走了！"
	prompt

BlownAwayText:
	text "<TARGET>"
	line "被吹走了！"
	prompt

PlayerHitTimesText:
	text "擊中了@"
	text_decimal wPlayerDamageTaken, 1, 1
	text "次！"
	prompt

EnemyHitTimesText:
	text "擊中了@"
	text_decimal wEnemyDamageTaken, 1, 1
	text "次！"
	prompt

MistText:
	text "<USER>"
	line "被白霧包圍了！"
	prompt

ProtectedByMistText:
	text "<TARGET>"
	line "受到白霧保護。"
	prompt

GettingPumpedText:
	text_pause
	text "<USER>"
	line "幹勁十足！"
	prompt

RecoilText:
	text "<USER>"
	line "受到了反作用力！"
	prompt

MadeSubstituteText:
	text "<USER>"
	line "做出了替身！"
	prompt

HasSubstituteText:
	text "<USER>"
	line "已經有替身了！"
	prompt

TooWeakSubText:
	text "體力不足，"
	line "做不出替身！"
	prompt

SubTookDamageText:
	text "替身代替"
	line "<TARGET>"
	cont "承受了攻擊！"
	prompt

SubFadedText:
	text "<TARGET>的"
	line "替身消失了！"
	prompt

MimicLearnedMoveText:
	text "<USER>"
	line "學會了"
	cont "@"
	text_ram wStringBuffer1
	text "！"
	prompt

WasSeededText:
	text "<TARGET>"
	line "被種下了種子！"
	prompt

EvadedText:
	text "<TARGET>"
	line "躲開了攻擊！"
	prompt

WasDisabledText:
	text "<TARGET>的"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "被封住了！"
	prompt

CoinsScatteredText:
	text "金幣散落了"
	line "一地！"
	prompt

TransformedTypeText:
	text "<USER>"
	line "變成了"
	cont "@"
	text_ram wStringBuffer1
	text "屬性！"
	prompt

EliminatedStatsText:
	text "所有能力變化"
	line "都消失了！"
	prompt

TransformedText:
	text "<USER>"
	line "變身成了"
	cont "@"
	text_ram wStringBuffer1
	text "！"
	prompt

LightScreenEffectText:
	text "<USER>的"
	line "特防提升了！"
	prompt

ReflectEffectText:
	text "<USER>的"
	line "防禦提升了！"
	prompt

NothingHappenedText:
	text "但是什麼事"
	line "都沒發生。"
	prompt

ButItFailedText:
	text "但是失敗了！"
	prompt

ItFailedText:
	text "失敗了！"
	prompt

DidntAffect1Text:
	text "對<TARGET>"
	line "沒有效果！"
	prompt

DidntAffect2Text:
	text "對<TARGET>"
	line "沒有效果！"
	prompt

HPIsFullText:
	text "<USER>的"
	line "ＨＰ已經滿了！"
	prompt

DraggedOutText:
	text "<USER>"
	line "被拖出來了！"
	prompt

ParalyzedText:
	text "<TARGET>"
	line "麻痺了！"
	cont "可能無法行動！"
	prompt

FullyParalyzedText:
	text "<USER>"
	line "麻痺得動不了！"
	prompt

AlreadyParalyzedText:
	text "<TARGET>"
	line "已經麻痺了！"
	prompt

ProtectedByText:
	text "<TARGET>受到"
	line "@"
	text_ram wStringBuffer1
	text "的保護！"
	prompt

MirrorMoveFailedText:
	text "鸚鵡學舌"
	next "失敗了！"
	prompt

StoleText:
	text "<USER>"
	line "從對手那裡偷走了"
	cont "@"
	text_ram wStringBuffer1
	text "！"
	prompt

CantEscapeNowText:
	text "<TARGET>"
	line "逃不掉了！"
	prompt

StartedNightmareText:
	text "<TARGET>"
	line "開始做惡夢了！"
	prompt

WasDefrostedText:
	text "<USER>"
	line "解凍了！"
	prompt

PutACurseText:
	text "<USER>"
	line "削減自己的ＨＰ"
	para "詛咒了"
	line "<TARGET>！"
	prompt

ProtectedItselfText:
	text "<USER>"
	line "守住了自己！"
	prompt

ProtectingItselfText:
	text "<TARGET>"
	line "正在守護自己！"
	done

SpikesText:
	text "<TARGET>"
	line "的四周撒滿了"
	cont "撒菱！"
	prompt

IdentifiedText:
	text "<USER>"
	line "識破了"
	cont "<TARGET>！"
	prompt

StartPerishText:
	text "雙方的寶可夢"
	line "將在３回合後"
	cont "倒下！"
	prompt

SandstormBrewedText:
	text "颳起了沙暴！"
	prompt

BracedItselfText:
	text "<USER>"
	line "擺好了架勢！"
	prompt

FellInLoveText:
	text "<TARGET>"
	line "墜入愛河了！"
	prompt

CoveredByVeilText:
	text "<USER>"
	line "被神秘的帷幕"
	cont "包覆了！"
	prompt

SafeguardProtectText:
	text "<TARGET>"
	line "受到神秘守護"
	cont "的保護！"
	prompt

MagnitudeText:
	text "震級@"
	text_decimal wTextDecimalByte, 1, 1
	text "！"
	prompt

ReleasedByText:
	text "<USER>"
	line "被<TARGET>"
	cont "放開了！"
	prompt

ShedLeechSeedText:
	text "<USER>"
	line "甩掉了寄生種子！"
	prompt

BlewSpikesText:
	text "<USER>"
	line "吹走了撒菱！"
	prompt

DownpourText:
	text "下起了大雨！"
	prompt

SunGotBrightText:
	text "陽光變強了！"
	prompt

BellyDrumText:
	text "<USER>"
	line "削減ＨＰ"
	cont "攻擊提升到最大！"
	prompt

CopiedStatsText:
	text "<USER>"
	line "複製了"
	para "<TARGET>的"
	line "能力變化！"
	prompt

ForesawAttackText:
	text "<USER>"
	line "預知了攻擊！"
	prompt

BeatUpAttackText:
	text_ram wStringBuffer1
	text "的"
	line "攻擊！"
	done

PresentFailedText:
	text "<TARGET>"
	line "拒絕了禮物！"
	prompt

IgnoredOrders2Text:
	text "<USER>"
	line "無視了命令！"
	prompt

BattleText_LinkErrorBattleCanceled:
	text "連線錯誤……"
	para "對戰已經"
	line "取消了……"
	prompt

BattleText_NoTimeLeftToday: ; unreferenced
	text "今天已經沒有"
	line "時間了！"
	done

