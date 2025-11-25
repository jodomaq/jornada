"""
Test script for SUBIBAJA - verifies core functionality without GUI
"""
import os
import sys

# Test imports
print("Testing imports...")
try:
    from game_logic import GameLogic
    from audio_manager import AudioManager
    from logger import GameLogger
    print("✓ All modules imported successfully")
except Exception as e:
    print(f"✗ Import error: {e}")
    sys.exit(1)

# Test logger
print("\nTesting logger...")
try:
    base_path = os.path.dirname(os.path.abspath(__file__))
    logger = GameLogger(base_path)
    logger.log_session_start()
    logger.log("Test log entry")
    logger.log_session_end()
    print("✓ Logger working correctly")
    print(f"  Log file: {logger.log_file}")
except Exception as e:
    print(f"✗ Logger error: {e}")

# Test audio manager
print("\nTesting audio manager...")
try:
    audio = AudioManager(base_path)
    if audio.audio_enabled:
        print("✓ Audio manager initialized with pygame")
    else:
        print("⚠ Audio manager initialized but pygame not available")
    
    # Check for audio files
    assets_path = os.path.join(base_path, 'assets')
    afirmativo = os.path.join(assets_path, 'afirmativo.wav')
    negativo = os.path.join(assets_path, 'negativo.wav')
    
    if os.path.exists(afirmativo):
        print(f"✓ Found afirmativo.wav")
    else:
        print(f"✗ Missing afirmativo.wav at {afirmativo}")
        
    if os.path.exists(negativo):
        print(f"✓ Found negativo.wav")
    else:
        print(f"✗ Missing negativo.wav at {negativo}")
        
except Exception as e:
    print(f"✗ Audio manager error: {e}")

# Test game logic
print("\nTesting game logic...")
try:
    game = GameLogic(logger, audio)
    
    # Test initial state
    assert game.get_team_score(1) == 0, "Team 1 should start at 0"
    print("✓ Initial team scores are 0")
    
    # Test moving up
    new_score = game.move_team_up(1)
    assert new_score == 1, "Team 1 should be at 1 after moving up"
    print("✓ Move up works correctly")
    
    # Test moving down
    new_score = game.move_team_down(1)
    assert new_score == 0, "Team 1 should be back at 0"
    print("✓ Move down works correctly")
    
    # Test points text
    points_text = game.get_points_text(5)
    assert points_text == "50 puntos", f"Expected '50 puntos', got '{points_text}'"
    print("✓ Points text conversion works")
    
    # Test bounds
    assert game.MAX_SCORE == 10, "Max score should be 10"
    assert game.MIN_SCORE == -10, "Min score should be -10"
    print("✓ Score bounds are correct")
    
    print("✓ Game logic working correctly")
    
except Exception as e:
    print(f"✗ Game logic error: {e}")
    import traceback
    traceback.print_exc()

print("\n" + "="*50)
print("All tests completed!")
print("="*50)
print("\nTo run the full application:")
print("  python main.py")
print("or")
print("  run.bat")
