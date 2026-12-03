; Yellow's starter-Pikachu emotions (pret/pokeyellow data/pikachu/pikachu_emotions.asm),
; rewritten as Crystal event scripts by tools-tw/import_pikachu_yellow.py.

PikachuEmotionScripts:
	dw PikachuEmotion0
	dw PikachuEmotionBlink
	dw PikachuEmotionExcited
	dw PikachuEmotionEarTwitch
	dw PikachuEmotionHappy
	dw PikachuEmotionSad
	dw PikachuEmotionSideBlink
	dw PikachuEmotionJump
	dw PikachuEmotionSmile
	dw PikachuEmotionBackTurn
	dw PikachuEmotionJoy
	dw PikachuEmotionSleep
	dw PikachuEmotionBored
	dw PikachuEmotionSide
	dw PikachuEmotionAngryBolt
	dw PikachuEmotionFistPump
	dw PikachuEmotionHeart
	dw PikachuEmotionMad
	dw PikachuEmotionWink
	dw PikachuEmotion2Hearts
	dw PikachuEmotionLove
	dw PikachuEmotionBucket
	dw PikachuEmotionScared
	dw PikachuEmotionConfused
	dw PikachuEmotionHeadShake
	dw PikachuEmotionLightning
	dw PikachuEmotionWakeUp
	dw PikachuEmotionSurprised
	dw PikachuEmotionCry
	dw PikachuEmotionJoy2
	dw PikachuEmotionLove2
	dw PikachuEmotionConfused2
	dw PikachuEmotionConfused3
	dw PikachuEmotion33

PikachuEmotion0:
	end

PikachuEmotionBlink:
	pikapic PIKAPIC_BLINK2
	end

PikachuEmotionExcited:
	showemote EMOTE_HAPPY, LAST_TALKED, 15
	pikapcm 35
	pikapic PIKAPIC_EXCITED
	end

PikachuEmotionEarTwitch:
	pikapcm 40
	pikapic PIKAPIC_EARTWITCH
	end

PikachuEmotionHappy:
	pikahop 1
	pikapcm 29
	pikapic PIKAPIC_HAPPY
	end

PikachuEmotionSad:
	pikapcm 31
	pikapic PIKAPIC_SAD
	end

PikachuEmotionSideBlink:
	pikaturn 1
	showemote EMOTE_SAD, LAST_TALKED, 15
	pikapic PIKAPIC_SIDEBLINK
	end

PikachuEmotionJump:
	pikahop 0
	pikapcm 1
	pikahop 0
	pikapic PIKAPIC_JUMP
	end

PikachuEmotionSmile:
	pikapcm 39
	pikapic PIKAPIC_SMILE
	end

PikachuEmotionBackTurn:
	pikapcm 6
	pikaturn 2
	showemote EMOTE_SAD, LAST_TALKED, 15
	pikapic PIKAPIC_BACKTURN
	end

PikachuEmotionJoy:
	showemote EMOTE_HEART, LAST_TALKED, 15
	pikapcm 5
	pikapic PIKAPIC_JOY
	end

PikachuEmotionSleep:
	showemote EMOTE_SLEEP, LAST_TALKED, 15
	pikapcm 37
	pikapic PIKAPIC_SLEEP
	end

PikachuEmotionBored:
	pikapic PIKAPIC_BORED
	end

PikachuEmotionSide:
	pikaturn 1
	pikapic PIKAPIC_SIDE
	end

PikachuEmotionAngryBolt:
	showemote EMOTE_BOLT, LAST_TALKED, 15
	pikapcm 10
	pikapic PIKAPIC_ANGRYBOLT
	end

PikachuEmotionFistPump:
	pikapcm 34
	pikapic PIKAPIC_FISTPUMP
	end

PikachuEmotionHeart:
	pikapcm 33
	pikapic PIKAPIC_HEART
	end

PikachuEmotionMad:
	pikapcm 13
	pikapic PIKAPIC_MAD
	end

PikachuEmotionWink:
	pikapic PIKAPIC_WINK
	end

PikachuEmotion2Hearts:
	showemote EMOTE_HEART, LAST_TALKED, 15
	pikapcm 33
	pikapic PIKAPIC_2HEARTS
	end

PikachuEmotionLove:
	showemote EMOTE_HEART, LAST_TALKED, 15
	pikapcm 5
	pikapic PIKAPIC_LOVE
	end

PikachuEmotionBucket:
	showemote EMOTE_FISH, LAST_TALKED, 15
	pikapic PIKAPIC_BUCKET
	end

PikachuEmotionScared:
	pikapcm 4
	pikapic PIKAPIC_SCARED
	end

PikachuEmotionConfused:
	pikapcm 19
	pikapic PIKAPIC_CONFUSED
	end

PikachuEmotionHeadShake:
	showemote EMOTE_SHOCK, LAST_TALKED, 15
	pikapic PIKAPIC_HEADSHAKE
	end

PikachuEmotionLightning:
	showemote EMOTE_BOLT, LAST_TALKED, 15
	pikapcm 35
	pikapic PIKAPIC_LIGHTNING
	end

PikachuEmotionWakeUp:
	showemote EMOTE_SLEEP, LAST_TALKED, 15
	pikapcm 37
	pikapic PIKAPIC_WAKEUP
	end

PikachuEmotionSurprised:
	pikapcm 9
	pikapic PIKAPIC_SURPRISED
	end

PikachuEmotionCry:
	pikapcm 15
	pikapic PIKAPIC_CRY
	end

PikachuEmotionJoy2:
	pikapcm 5
	pikapic PIKAPIC_JOY
	end

PikachuEmotionLove2:
	pikaturn 2
	showemote EMOTE_HEART, LAST_TALKED, 15
	pikapcm 5
	pikapic PIKAPIC_LOVE
	end

PikachuEmotionConfused2:
	pikapcm 19
	pikapic PIKAPIC_CONFUSED
	end

PikachuEmotionConfused3:
	pikapcm 26
	pikapic PIKAPIC_CONFUSED
	end

PikachuEmotion33:
	end

