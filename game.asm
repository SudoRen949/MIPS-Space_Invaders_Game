######################################
# 
#         SPACE INVADERS
# 
# Created by: 	Group-2 Trespassers
# Date created:	Nov 3, 2026
# Section: CPE - 4C
# 
# A project intended for CAO
# 
# Members:
# 
# 	Abian, Asher Dreck
# 	Catucod, Renato Jr.
# 	Conde, Janice V.
# 	Emorecha, Katherine A.
# 	Malagum, Glyce Francine C.
# 
######################################


.include "game-utils.asm"

.data

# VARIABLES

playerX:		.word 30
playerY:		.word 56
playerLife:		.word 5
bulletX:		.word 0
bulletY:		.word 0
enemy0X:		.word 0
enemy0Y:		.word 0
enemy1X:		.word 0
enemy1Y:		.word 0
enemy2X:		.word 0
enemy2Y:		.word 0
enemy3X:		.word 0
enemy3Y:		.word 0
enemy4X:		.word 0
enemy4Y:		.word 0
enemy5X:		.word 0
enemy5Y:		.word 0
enemy6X:		.word 0
enemy6Y:		.word 0
enemy0Life:		.word 0
enemy1Life:		.word 0
enemy2Life:		.word 0
enemy3Life:		.word 0
enemy4Life:		.word 0
enemy5Life:		.word 0
enemy6Life:		.word 0
enemy0BulletX:	.word 0
enemy0BulletY:	.word 0
enemy1BulletX:	.word 0
enemy1BulletY:	.word 0
enemy2BulletX:	.word 0
enemy2BulletY:	.word 0
enemy3BulletX:	.word 0
enemy3BulletY:	.word 0
enemy4BulletX:	.word 0
enemy4BulletY:	.word 0
enemy5BulletX:	.word 0
enemy5BulletY:	.word 0
enemy6BulletX:	.word 0
enemy6BulletY:	.word 0

enemy0AppearTime:	.word 0
enemy1AppearTime:	.word 0
enemy2AppearTime:	.word 0
enemy3AppearTime:	.word 0
enemy4AppearTime:	.word 0
enemy5AppearTime:	.word 0
enemy6AppearTime:	.word 0
enemy0FireTime:		.word 0
enemy1FireTime:		.word 0
enemy2FireTime:		.word 0
enemy3FireTime:		.word 0
enemy4FireTime:		.word 0
enemy5FireTime:		.word 0
enemy6FireTime:		.word 0

level:				.word 1
enemyWidth:			.word 5
enemyHeight:		.word 3
enemyMovementDelay:	.word 0
bulletCooldown:		.word 0
delayTime:			.word 50
score:				.word 0

# CONSTANTS

cEnemyMovementDelay:	.word 10
cBulletCooldown:		.word 10
cPlayerWidth:			.word 5
cPlayerHeight:			.word 3

LevelText:			.space 2
PlayerLifeText:		.space 2
GameTitle:			.asciiz " SPACE\nINVADERS"
PressKeyText:		.asciiz "PRESS P\nTO PLAY"
LevelUpText:		.asciiz "LEVEL UP"
GameEndText:		.asciiz "GAME\nOVER"
YouWinText:			.asciiz "YOU WIN"
YouLoseText:		.asciiz "YOU DIED"
InvadedText:		.asciiz "YOU HAVE\n  BEEN\n INVADED"

.text

Main:

	SetToRandomRange (enemy0X, 16, 48)
	SetToRandomRange (enemy1X, 16, 48)
	SetToRandomRange (enemy2X, 16, 48)
	SetToRandomRange (enemy3X, 16, 48)
	SetToRandomRange (enemy4X, 16, 48)
	SetToRandomRange (enemy5X, 16, 48)
	SetToRandomRange (enemy6X, 16, 48)
	
	SetToRandomRange (enemy0AppearTime, 1, 100)
	SetToRandomRange (enemy1AppearTime, 1, 100)
	SetToRandomRange (enemy2AppearTime, 1, 100)
	SetToRandomRange (enemy3AppearTime, 1, 100)
	SetToRandomRange (enemy4AppearTime, 1, 100)
	SetToRandomRange (enemy5AppearTime, 1, 100)
	SetToRandomRange (enemy6AppearTime, 1, 100)
	
	SetToRandomRange (enemy0Life, 2, 5)
	SetToRandomRange (enemy1Life, 2, 5)
	SetToRandomRange (enemy2Life, 2, 5)
	SetToRandomRange (enemy3Life, 2, 5)
	SetToRandomRange (enemy4Life, 2, 5)
	SetToRandomRange (enemy5Life, 2, 5)
	SetToRandomRange (enemy6Life, 2, 5)
	
	SetToRandomRange (enemy0FireTime, 5, 10)
	SetToRandomRange (enemy1FireTime, 5, 10)
	SetToRandomRange (enemy2FireTime, 5, 10)
	SetToRandomRange (enemy3FireTime, 5, 10)
	SetToRandomRange (enemy4FireTime, 5, 10)
	SetToRandomRange (enemy5FireTime, 5, 10)
	SetToRandomRange (enemy6FireTime, 5, 10)
	
	wSetValue (enemyMovementDelay, cEnemyMovementDelay)
	
	wSetValue (bulletX, playerX)
	wSetValue (bulletY, playerY)
	
	ClearScreen (0)
	
	Menu:
	
		DrawString (GameTitle, 10, 2, 0x00FFFFFF)
		DrawString (PressKeyText, 10, 20, 0x00F0FF0F)
		
		DrawPlayer (playerX, playerY, 0x000FFAFF)
		
		ReadKey:
		
			InitKeyPress (ReadKey)
			CheckKeyPress ('P', GameLoop)
			CheckKeyPress ('p', GameLoop)
			NoKeyPress (ReadKey)
			
	LevelUpScreen:
	
		ClearScreen (0x000505FF)
		
		DrawString (LevelUpText, 10, 27, 0x00FFFF00)
		
		Increment (level, 1)
		
		# resets all variables
		
		SetToRandomRange (enemy0X, 12, 48)
		SetToRandomRange (enemy1X, 12, 48)
		SetToRandomRange (enemy2X, 12, 48)
		SetToRandomRange (enemy3X, 12, 48)
		SetToRandomRange (enemy4X, 12, 48)
		SetToRandomRange (enemy5X, 12, 48)
		SetToRandomRange (enemy6X, 12, 48)
		
		SetToRandomRange (enemy0AppearTime, 1, 100)
		SetToRandomRange (enemy1AppearTime, 1, 100)
		SetToRandomRange (enemy2AppearTime, 1, 100)
		SetToRandomRange (enemy3AppearTime, 1, 100)
		SetToRandomRange (enemy4AppearTime, 1, 100)
		SetToRandomRange (enemy5AppearTime, 1, 100)
		SetToRandomRange (enemy6AppearTime, 1, 100)
		
		SetToRandomRange (enemy0Life, 2, 5)
		SetToRandomRange (enemy1Life, 2, 5)
		SetToRandomRange (enemy2Life, 2, 5)
		SetToRandomRange (enemy3Life, 2, 5)
		SetToRandomRange (enemy4Life, 2, 5)
		SetToRandomRange (enemy5Life, 2, 5)
		SetToRandomRange (enemy6Life, 2, 5)
		
		SetValue (enemy0Y, 0)
		SetValue (enemy1Y, 0)
		SetValue (enemy2Y, 0)
		SetValue (enemy3Y, 0)
		SetValue (enemy4Y, 0)
		SetValue (enemy5Y, 0)
		SetValue (enemy6Y, 0)
		
		wSetValue (enemyMovementDelay, cEnemyMovementDelay)
		
		# moves enemies a little faster
		
		Decrement (cEnemyMovementDelay, 2)
		
		Delay (3000)

	GameLoop:
	
		ClearScreen (0)
		
		wIntToStr (level, LevelText)
		wIntToStr (playerLife, PlayerLifeText)
		
		DrawString (LevelText, 1, 57, 0x00F0FF0F)
		DrawString (PlayerLifeText, 57, 57, 0x0000FF00)
		
		JumpTo (MoveEnemy)
		
		Game:
			
			GotoIfGreaterThan (bulletCooldown, 0, UpdateBulletCooldown)
			
			JumpTo (UpdateEnemyAppearTime)
			
			UpdateBulletCooldown:
			
				Decrement (bulletCooldown, 1)
				
			UpdateEnemyAppearTime:
			
				Decrement (enemy0AppearTime, 1)
				Decrement (enemy1AppearTime, 1)
				Decrement (enemy2AppearTime, 1)
				Decrement (enemy3AppearTime, 1)
				Decrement (enemy4AppearTime, 1)
				Decrement (enemy5AppearTime, 1)
				Decrement (enemy6AppearTime, 1)
			
			CheckEnemiesLife:
			
				GotoIfEqual (level, 1, CheckForEnemy01Life)
				GotoIfEqual (level, 2, CheckForEnemy0123Life)
				GotoIfEqual (level, 3, CheckForEnemy0123456Life)
				
				JumpTo (Drawing)
				
				CheckForEnemy01Life:
				
					GotoIfEqual (enemy0Life, 0, CheckForEnemy1Life0)
					
					JumpTo (Drawing)
					
					CheckForEnemy1Life0:
					
						GotoIfEqual (enemy1Life, 0, LevelUpScreen)
						
						JumpTo (Drawing)
				
				CheckForEnemy0123Life:
				
					GotoIfEqual (enemy0Life, 0, CheckForEnemy1Life1)
					
					JumpTo (Drawing)
					
					CheckForEnemy1Life1:
					
						GotoIfEqual (enemy1Life, 0, CheckForEnemy2Life0)
						
						JumpTo (Drawing)
						
					CheckForEnemy2Life0:
					
						GotoIfEqual (enemy2Life, 0, CheckForEnemy3Life0)
						
						JumpTo (Drawing)
						
					CheckForEnemy3Life0:
					
						GotoIfEqual (enemy3Life, 0, LevelUpScreen)
						
						JumpTo (Drawing)
				
				CheckForEnemy0123456Life:
				
					GotoIfEqual (enemy0Life, 0, CheckForEnemy1Life2)
					
					JumpTo (Drawing)
					
					CheckForEnemy1Life2:
					
						GotoIfEqual (enemy1Life, 0, CheckForEnemy2Life1)
						
						JumpTo (Drawing)
						
					CheckForEnemy2Life1:
					
						GotoIfEqual (enemy2Life, 0, CheckForEnemy3Life1)
						
						JumpTo (Drawing)
						
					CheckForEnemy3Life1:
					
						GotoIfEqual (enemy3Life, 0, CheckForEnemy4Life0)
						
						JumpTo (Drawing)
						
					CheckForEnemy4Life0:
					
						GotoIfEqual (enemy3Life, 0, CheckForEnemy5Life0)
						
						JumpTo (Drawing)
						
					CheckForEnemy5Life0:
					
						GotoIfEqual (enemy3Life, 0, CheckForEnemy6Life0)
						
						JumpTo (Drawing)
						
					CheckForEnemy6Life0:
					
						GotoIfEqual (enemy3Life, 0, WinScreen)
				
			Drawing:
			
				CheckEnemy0LifeToDraw:
				
					GotoIfNotEqual (enemy0Life, 0, DrawEnemy0)
					
					JumpTo (CheckEnemy1LifeToDraw)
				
				DrawEnemy0:
				
					GotoIfLessThanOrEqual (enemy0AppearTime, 0, ContinueDrawingEnemy0)
					
					JumpTo (CheckEnemy1LifeToDraw)
					
					ContinueDrawingEnemy0:
						
						DrawBullet (enemy0BulletX, enemy0BulletY, 0x0000AFCF)
						DrawEnemy (enemy0X, enemy0Y, 0x00FF0000)
				
				CheckEnemy1LifeToDraw:
				
					GotoIfNotEqual (enemy1Life, 0, DrawEnemy1)
					
					JumpTo (CheckLevel1ToDraw)
				
				DrawEnemy1:
				
					GotoIfLessThanOrEqual (enemy1AppearTime, 0, ContinueDrawingEnemy1)
					
					JumpTo (CheckLevel1ToDraw)
					
					ContinueDrawingEnemy1:
				
						DrawBullet (enemy1BulletX, enemy1BulletY, 0x00BACAAC)
						DrawEnemy (enemy1X, enemy1Y, 0x00FF0000)
				
				CheckLevel1ToDraw:
				
					GotoIfEqual (level, 1, DrawOthers)
					
				CheckEnemy2LifeToDraw:
				
					GotoIfNotEqual (enemy2Life, 0, DrawEnemy2)
					
					JumpTo (CheckEnemy3LifeToDraw)
					
				DrawEnemy2:
				
					GotoIfLessThanOrEqual (enemy2AppearTime, 0, ContinueDrawingEnemy2)
					
					JumpTo (CheckEnemy3LifeToDraw)
					
					ContinueDrawingEnemy2:
				
						DrawBullet (enemy2BulletX, enemy2BulletY, 0x0000AFCF)
						DrawEnemy (enemy2X, enemy2Y, 0x00FF00FF)
					
				CheckEnemy3LifeToDraw:
				
					GotoIfNotEqual (enemy3Life, 0, DrawEnemy3)
					
					JumpTo (CheckLevel2ToDraw)
					
				DrawEnemy3:
				
					GotoIfLessThanOrEqual (enemy3AppearTime, 0, ContinueDrawingEnemy3)
					
					JumpTo (CheckLevel2ToDraw)
					
					ContinueDrawingEnemy3:
				
						DrawBullet (enemy3BulletX, enemy3BulletY, 0x0000AFCF)
						DrawEnemy (enemy3X, enemy3Y, 0x00FF00FF)
						
				CheckLevel2ToDraw:
				
					GotoIfEqual (level, 2, DrawOthers)
					
				CheckEnemy4LifeToDraw:
				
					GotoIfNotEqual (enemy4Life, 0, DrawEnemy4)
					
					JumpTo (CheckEnemy5LifeToDraw)
					
				DrawEnemy4:
				
					GotoIfLessThanOrEqual (enemy4AppearTime, 0, ContinueDrawingEnemy4)
					
					JumpTo (CheckEnemy5LifeToDraw)
					
					ContinueDrawingEnemy4:
					
						DrawBullet (enemy4BulletX, enemy4BulletY, 0x0000AFCF)
						DrawEnemy (enemy4X, enemy4Y, 0x00AAAAAA)
						
				CheckEnemy5LifeToDraw:
				
					GotoIfNotEqual (enemy5Life, 0, DrawEnemy5)
					
					JumpTo (CheckEnemy6LifeToDraw)
					
				DrawEnemy5:
				
					GotoIfLessThanOrEqual (enemy5AppearTime, 0, ContinueDrawingEnemy5)
					
					JumpTo (CheckEnemy6LifeToDraw)
					
					ContinueDrawingEnemy5:
					
						DrawBullet (enemy5BulletX, enemy5BulletY, 0x0000AFCF)
						DrawEnemy (enemy5X, enemy5Y, 0x00AAAAAA)
				
				CheckEnemy6LifeToDraw:
				
					GotoIfNotEqual (enemy6Life, 0, DrawEnemy6)
					
					JumpTo (DrawOthers)
					
				DrawEnemy6:
				
					GotoIfLessThanOrEqual (enemy6AppearTime, 0, ContinueDrawingEnemy6)
					
					JumpTo (DrawOthers)
					
					ContinueDrawingEnemy6:
					
						DrawBullet (enemy6BulletX, enemy6BulletY, 0x0000AFCF)
						DrawEnemy (enemy6X, enemy6Y, 0x00555555)
				
				DrawOthers:
				
					DrawBullet (bulletX, bulletY, 0x00F0AAFF)
					DrawPlayer (playerX, playerY, 0x000FFAFF)
	
			Keyboard:
					
				InitKeyPress (JobFinished)
				CheckKeyPress ('a', MovePlayerLeft)
				CheckKeyPress ('d', MovePlayerRight)
				CheckKeyPress (' ', Fire)
				NoKeyPress (JobFinished)
			
			JumpTo (JobFinished)
		
		MovePlayerLeft:
		
			Decrement (playerX, 1)
			Decrement (bulletX, 1)
			
			JumpTo (JobFinished)
			
		MovePlayerRight:
		
			Increment (playerX, 1)
			Increment (bulletX, 1)
			
			JumpTo (JobFinished)
			
		Fire:
			
			GotoIfNotEqual (bulletCooldown, 0, JobFinished)
			
			JumpTo (MoveBullet)
			
			MoveBullet:
				
				CheckEnemy0Life:
				
					GotoIfNotEqual (enemy0Life, 0, CheckCollisionEnemy0)
					
					JumpTo (CheckEnemy1Life)
				
					CheckCollisionEnemy0:
				
						CheckCollision (bulletX, bulletY, enemy0X, enemy0Y, enemyWidth, enemyHeight, DamageEnemy0, CheckEnemy1Life)
				
				CheckEnemy1Life:
				
					GotoIfNotEqual (enemy1Life, 0, CheckCollisionEnemy1)
					
					JumpTo (CheckEnemy2Life)
				
					CheckCollisionEnemy1:
				
						CheckCollision (bulletX, bulletY, enemy1X, enemy1Y, enemyWidth, enemyHeight, DamageEnemy1, CheckEnemy2Life)
				
				CheckEnemy2Life:
				
					GotoIfNotEqual (enemy2Life, 0, CheckCollisionEnemy2)
					
					JumpTo (CheckEnemy3Life)
					
					CheckCollisionEnemy2:
				
						CheckCollision (bulletX, bulletY, enemy2X, enemy2Y, enemyWidth, enemyHeight, DamageEnemy2, CheckEnemy3Life)
					
				CheckEnemy3Life:
				
					GotoIfNotEqual (enemy3Life, 0, CheckCollisionEnemy3)
					
					JumpTo (CheckEnemy4Life)
					
					CheckCollisionEnemy3:
				
						CheckCollision (bulletX, bulletY, enemy3X, enemy3Y, enemyWidth, enemyHeight, DamageEnemy3, CheckEnemy4Life)
					
				CheckEnemy4Life:
				
					GotoIfNotEqual (enemy4Life, 0, CheckCollisionEnemy4)
					
					JumpTo (CheckEnemy5Life)
					
					CheckCollisionEnemy4:
				
						CheckCollision (bulletX, bulletY, enemy4X, enemy4Y, enemyWidth, enemyHeight, DamageEnemy4, CheckEnemy5Life)
					
				CheckEnemy5Life:
				
					GotoIfNotEqual (enemy5Life, 0, CheckCollisionEnemy5)
					
					JumpTo (CheckEnemy6Life)
				
					CheckCollisionEnemy5:
				
						CheckCollision (bulletX, bulletY, enemy5X, enemy5Y, enemyWidth, enemyHeight, DamageEnemy5, CheckEnemy6Life)
					
				CheckEnemy6Life:
				
					GotoIfNotEqual (enemy6Life, 0, CheckCollisionEnemy6)
					
					JumpTo (ContinueMoveBullet)
					
					CheckCollisionEnemy6:
					
						CheckCollision (bulletX, bulletY, enemy6X, enemy6Y, enemyWidth, enemyHeight, DamageEnemy6, ContinueMoveBullet)
				
				ContinueMoveBullet:
		
					Decrement (bulletY, 1)
					DrawBullet (bulletX, bulletY, 0x00F0AAFF)
					
					GotoIfGreaterThan (bulletY, 0, MoveBullet)
					
					JumpTo (BulletMoveDone)
					
			DamageEnemy0:
			
				Decrement (enemy0Life, 1)
				Increment (score, 1)
				
				JumpTo (BulletMoveDone)
			
			DamageEnemy1:
			
				Decrement (enemy1Life, 1)
				Increment (score, 1)
				
				JumpTo (BulletMoveDone)
				
			DamageEnemy2:
			
				Decrement (enemy2Life, 1)
				Increment (score, 3)
				
				JumpTo (BulletMoveDone)

			DamageEnemy3:
			
				Decrement (enemy3Life, 1)
				Increment (score, 3)
				
				JumpTo (BulletMoveDone)
				
			DamageEnemy4:
			
				Decrement (enemy4Life, 1)
				Increment (score, 10)
				
				JumpTo (BulletMoveDone)
				
			DamageEnemy5:
			
				Decrement (enemy5Life, 1)
				Increment (score, 10)
				
				JumpTo (BulletMoveDone)
			
			DamageEnemy6:
			
				Decrement (enemy6Life, 1)
				Increment (score, 12)
				
				JumpTo (BulletMoveDone)
			
			BulletMoveDone:
			
				wSetValue (bulletY, playerY)
				
				wSetValue (bulletCooldown, cBulletCooldown)
			
				JumpTo (JobFinished)
			
		MoveEnemy:
		
			wSetValue (enemy0BulletX, enemy0X)
			wSetValue (enemy0BulletY, enemy0Y)
			wSetValue (enemy1BulletX, enemy1X)
			wSetValue (enemy1BulletY, enemy1Y)
			wSetValue (enemy2BulletX, enemy2X)
			wSetValue (enemy2BulletY, enemy2Y)
			wSetValue (enemy3BulletX, enemy3X)
			wSetValue (enemy3BulletY, enemy3Y)
			wSetValue (enemy4BulletX, enemy4X)
			wSetValue (enemy4BulletY, enemy4Y)
			wSetValue (enemy5BulletX, enemy5X)
			wSetValue (enemy5BulletY, enemy5Y)
			wSetValue (enemy6BulletX, enemy6X)
			wSetValue (enemy6BulletY, enemy6Y)
		
			Decrement (enemyMovementDelay, 1)
			
			GotoIfEqual (enemyMovementDelay, 0, MoveEnemyNow)
			
			JumpTo (Game)
			
			MoveEnemyNow:
			
				GotoIfLessThanOrEqual (enemy0AppearTime, 0, MoveEnemy0)
				
				JumpTo (MoveEnemy1)
				
				MoveEnemy0:
				
					Increment (enemy0Y, 1)
					
				MoveEnemy1:
				
					GotoIfLessThanOrEqual (enemy1AppearTime, 0, ContinueMovingEnemy1)
					
					JumpTo (CheckLevel1ToMove)
					
					ContinueMovingEnemy1:

						Increment (enemy1Y, 1)
					
				CheckLevel1ToMove:
				
					GotoIfEqual (level, 1, ResetEnemiesMoveDelay)
					
					JumpTo (MoveEnemy2)
				
				MoveEnemy2:
				
					GotoIfLessThanOrEqual (enemy2AppearTime, 0, ContinueMovingEnemy2)
					
					JumpTo (MoveEnemy3)
					
					ContinueMovingEnemy2:
					
						Increment (enemy2Y, 1)
				
				MoveEnemy3:
				
					GotoIfLessThanOrEqual (enemy3AppearTime, 0, ContinueMovingEnemy3)
					
					JumpTo (ResetEnemiesMoveDelay)
					
					ContinueMovingEnemy3:
					
						Increment (enemy3Y, 1)
						
				CheckForLevel2ToMove:
				
					GotoIfEqual (level, 2, ResetEnemiesMoveDelay)
					
					JumpTo (MoveEnemy4)
					
				MoveEnemy4:
				
					GotoIfLessThanOrEqual (enemy4AppearTime, 0, ContinueMovingEnemy4)
					
					JumpTo (MoveEnemy5)
					
					ContinueMovingEnemy4:
					
						Increment (enemy4Y, 1)
				
				MoveEnemy5:
				
					GotoIfLessThanOrEqual (enemy5AppearTime, 0, ContinueMovingEnemy5)
					
					JumpTo (MoveEnemy6)
					
					ContinueMovingEnemy5:
					
						Increment (enemy5Y, 1)
				
				MoveEnemy6:
				
					GotoIfLessThanOrEqual (enemy6AppearTime, 0, ContinueMovingEnemy6)
					
					JumpTo (ResetEnemiesMoveDelay)
					
					ContinueMovingEnemy6:
					
						Increment (enemy6Y, 1)
				
				ResetEnemiesMoveDelay:
				
					wSetValue (enemyMovementDelay, cEnemyMovementDelay)
			
			EnemyFire:
			
				GotoIfEqual (level, 1, FireForLevel1)
				GotoIfEqual (level, 2, FireForLevel2)
				GotoIfEqual (level, 3, FireForLevel3)
				
				FireForLevel1:
				
					Decrement (enemy0FireTime, 1)
					Decrement (enemy1FireTime, 1)
					
					JumpTo (FireChecking)
					
				FireForLevel2:
				
					Decrement (enemy0FireTime, 1)
					Decrement (enemy1FireTime, 1)
					Decrement (enemy2FireTime, 1)
					Decrement (enemy3FireTime, 1)
					
					JumpTo (FireChecking)
				
				FireForLevel3:
				
					Decrement (enemy0FireTime, 1)
					Decrement (enemy1FireTime, 1)
					Decrement (enemy2FireTime, 1)
					Decrement (enemy3FireTime, 1)
					Decrement (enemy4FireTime, 1)
					Decrement (enemy5FireTime, 1)
					Decrement (enemy6FireTime, 1)
					
				FireChecking:
				
					GotoIfLessThanOrEqual (enemy0FireTime, 0, FireEnemy0)
					GotoIfLessThanOrEqual (enemy1FireTime, 0, FireEnemy1)
					GotoIfLessThanOrEqual (enemy2FireTime, 0, FireEnemy2)
					GotoIfLessThanOrEqual (enemy3FireTime, 0, FireEnemy3)
					GotoIfLessThanOrEqual (enemy4FireTime, 0, FireEnemy4)
					GotoIfLessThanOrEqual (enemy5FireTime, 0, FireEnemy5)
					GotoIfLessThanOrEqual (enemy6FireTime, 0, FireEnemy6)
				
					JumpTo (DoneFire)
					
					FireEnemy0:
				
						GotoIfLessThanOrEqual (enemy0Life, 0, DoneFiring0)
				
						Increment (enemy0BulletY, 1)
						
						CheckCollision (enemy0BulletX, enemy0BulletY, playerX, playerY, cPlayerWidth, cPlayerHeight, DamagePlayer0, ContinueFireEnemy0)
						
						DamagePlayer0:
						
							Decrement (playerLife, 1)
							
							GotoIfLessThanOrEqual (playerLife, 0, DeathScreen)
							
							JumpTo (DoneFiring0)
						
						ContinueFireEnemy0:
						
							DrawBullet (enemy0BulletX, enemy0BulletY, 0x0000AFCF)
						
							GotoIfLessThan (enemy0BulletY, 63, FireEnemy0)
						
						DoneFiring0:
					
							SetToRandomRange (enemy0FireTime, 5, 10)
						
							JumpTo (DoneFire)
						
					FireEnemy1:
				
						GotoIfLessThanOrEqual (enemy1Life, 0, DoneFiring1)
				
						Increment (enemy1BulletY, 1)
						
						CheckCollision (enemy1BulletX, enemy1BulletY, playerX, playerY, cPlayerWidth, cPlayerHeight, DamagePlayer1, ContinueFireEnemy1)
						
						DamagePlayer1:
						
							Decrement (playerLife, 1)
							
							GotoIfLessThanOrEqual (playerLife, 0, DeathScreen)
							
							JumpTo (DoneFiring1)
					
						ContinueFireEnemy1:
					
							DrawBullet (enemy1BulletX, enemy1BulletY, 0x0000AFCF)
						
							GotoIfLessThan (enemy1BulletY, 63, FireEnemy1)
					
						DoneFiring1:
					
							SetToRandomRange (enemy1FireTime, 5, 10)
					
							JumpTo (DoneFire)
					
					FireEnemy2:
				
						GotoIfLessThanOrEqual (enemy2Life, 0, DoneFiring2)
				
						Increment (enemy2BulletY, 1)
						
						CheckCollision (enemy2BulletX, enemy2BulletY, playerX, playerY, cPlayerWidth, cPlayerHeight, DamagePlayer2, ContinueFireEnemy2)
						
						DamagePlayer2:
						
							Decrement (playerLife, 1)
							
							GotoIfLessThanOrEqual (playerLife, 0, DeathScreen)
							
							JumpTo (DoneFiring2)
						
						ContinueFireEnemy2:
						
							DrawBullet (enemy2BulletX, enemy2BulletY, 0x0000AFCF)
						
							GotoIfLessThan (enemy2BulletY, 63, FireEnemy2)
					
						DoneFiring2:
						
							SetToRandomRange (enemy2FireTime, 5, 10)
						
							JumpTo (DoneFire)
					
					FireEnemy3:
				
						GotoIfLessThanOrEqual (enemy3Life, 0, DoneFiring3)
				
						Increment (enemy3BulletY, 1)
						
						CheckCollision (enemy3BulletX, enemy3BulletY, playerX, playerY, cPlayerWidth, cPlayerHeight, DamagePlayer3, ContinueFireEnemy3)
						
						DamagePlayer3:
						
							Decrement (playerLife, 1)
							
							GotoIfLessThanOrEqual (playerLife, 0, DeathScreen)
							
							JumpTo (DoneFiring3)
						
						ContinueFireEnemy3:
						
							DrawBullet (enemy3BulletX, enemy3BulletY, 0x0000AFCF)
							
							GotoIfLessThan (enemy3BulletY, 63, FireEnemy3)
						
						DoneFiring3:
						
							SetToRandomRange (enemy3FireTime, 5, 10)
							
							JumpTo (DoneFire)
				
					FireEnemy4:
				
						GotoIfLessThanOrEqual (enemy4Life, 0, DoneFiring4)
					
						Increment (enemy4BulletY, 1)
						
						CheckCollision (enemy4BulletX, enemy4BulletY, playerX, playerY, cPlayerWidth, cPlayerHeight, DamagePlayer4, ContinueFireEnemy4)
						
						DamagePlayer4:
						
							Decrement (playerLife, 1)
							
							GotoIfLessThanOrEqual (playerLife, 0, DeathScreen)
							
							JumpTo (DoneFiring4)
							
						ContinueFireEnemy4:
					
							DrawBullet (enemy4BulletX, enemy4BulletY, 0x0000AFCF)
							
							GotoIfLessThan (enemy4BulletY, 63, FireEnemy4)
						
						DoneFiring4:
					
							SetToRandomRange (enemy4FireTime, 5, 10)
						
							JumpTo (DoneFire)
				
					FireEnemy5:
				
						GotoIfLessThanOrEqual (enemy5Life, 0, DoneFiring5)
				
						Increment (enemy5BulletY, 1)
						
						CheckCollision (enemy5BulletX, enemy5BulletY, playerX, playerY, cPlayerWidth, cPlayerHeight, DamagePlayer5, ContinueFireEnemy5)
						
						DamagePlayer5:
						
							Decrement (playerLife, 1)
							
							GotoIfLessThanOrEqual (playerLife, 0, DeathScreen)
							
							JumpTo (DoneFiring5)
						
						ContinueFireEnemy5:
						
							DrawBullet (enemy5BulletX, enemy5BulletY, 0x0000AFCF)
						
							GotoIfLessThan (enemy5BulletY, 63, FireEnemy5)
					
						DoneFiring5:
											
							SetToRandomRange (enemy5FireTime, 5, 10)
						
							JumpTo (DoneFire)
				
					FireEnemy6:
				
						GotoIfLessThanOrEqual (enemy6Life, 0, DoneFiring6)
				
						Increment (enemy6BulletY, 1)
						
						CheckCollision (enemy6BulletX, enemy6BulletY, playerX, playerY, cPlayerWidth, cPlayerHeight, DamagePlayer6, ContinueFireEnemy6)
						
						DamagePlayer6:
						
							Decrement (playerLife, 1)
							
							GotoIfLessThanOrEqual (playerLife, 0, DeathScreen)
							
							JumpTo (DoneFiring6)
						
						ContinueFireEnemy6:
						
							DrawBullet (enemy6BulletX, enemy6BulletY, 0x0000AFCF)
						
							GotoIfLessThan (enemy6BulletY, 63, FireEnemy6)
					
						DoneFiring6:
						
							SetToRandomRange (enemy6FireTime, 5, 10)
				
					DoneFire:
				
						wSetValue (enemy0BulletY, enemy0Y)
						wSetValue (enemy1BulletY, enemy1Y)
						wSetValue (enemy2BulletY, enemy2Y)
						wSetValue (enemy3BulletY, enemy3Y)
						wSetValue (enemy4BulletY, enemy4Y)
						wSetValue (enemy5BulletY, enemy5Y)
						wSetValue (enemy6BulletY, enemy6Y)
				
				CheckBoundary:
				
					wGotoIfGreaterThan (enemy0Y, playerY, InvadedScreen)
					wGotoIfGreaterThan (enemy1Y, playerY, InvadedScreen)
					wGotoIfGreaterThan (enemy2Y, playerY, InvadedScreen)
					wGotoIfGreaterThan (enemy3Y, playerY, InvadedScreen)
					wGotoIfGreaterThan (enemy4Y, playerY, InvadedScreen)
					wGotoIfGreaterThan (enemy5Y, playerY, InvadedScreen)
					wGotoIfGreaterThan (enemy6Y, playerY, InvadedScreen)
				
				JumpTo (Game)
		
		JobFinished:
		
			wDelay (delayTime)
			
			JumpTo (GameLoop)
			
	WinScreen:
	
		ClearScreen (0x000000FF)
		
		DrawString (YouWinText, 12, 27, 0x00FFFF00)
		
		JumpTo (GameDone)
		
	DeathScreen:
	
		ClearScreen (0x00FF0000)
		
		DrawString (YouLoseText, 10, 27, 0x00FFFFFF)
	
		JumpTo (GameDone)
	
	InvadedScreen:
	
		ClearScreen (0x00FF0055)
		
		DrawString (InvadedText, 10, 25, 0x00FFFFFF)
	
	GameDone:
	
		.data
		
		ScoreText:	.asciiz "Score: "
	
		.text
		
		Delay (2000)
	
		wDisplayMessageWithInt (ScoreText, score)
		
		# nothing goes here

