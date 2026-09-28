; Pokemon Yellow Complete:
; after becoming Champion, every Poke Mart also sells
; Master Balls and Rare Candies for easy post-game Pokedex completion.
AddChampionMartItems::
	CheckEvent EVENT_BEAT_CHAMPION_RIVAL
	ret z

	ld hl, wItemList
	ld a, [hl]
	ld c, a
	inc a
	inc a
	ld [hl], a
	inc hl

; Find the original $ff terminator using the original item count.
.findEnd
	ld a, c
	and a
	jr z, .append
	inc hl
	dec c
	jr .findEnd

.append
	ld a, MASTER_BALL
	ld [hli], a
	ld a, RARE_CANDY
	ld [hli], a
	ld [hl], -1
	ret
