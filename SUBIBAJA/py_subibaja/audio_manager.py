"""
Audio manager for SUBIBAJA
Handles WAV file playback using pygame
"""
import os
import sys


class AudioManager:
    """Manages audio playback for game sounds"""
    
    def __init__(self, base_path):
        """Initialize audio manager with base path for assets"""
        self.base_path = base_path
        self.assets_path = os.path.join(base_path, 'assets')
        
        # Try to import and initialize pygame for audio
        try:
            import pygame
            pygame.mixer.init()
            self.pygame = pygame
            self.audio_enabled = True
        except ImportError:
            print("Warning: pygame not installed. Audio will be disabled.")
            print("Install pygame with: pip install pygame")
            self.audio_enabled = False
            self.pygame = None
            
    def play_sound(self, sound_name):
        """Play a WAV sound file"""
        if not self.audio_enabled:
            return
            
        try:
            # Build path to sound file
            sound_file = os.path.join(self.assets_path, f"{sound_name}.wav")
            
            # Check if file exists
            if not os.path.exists(sound_file):
                print(f"Warning: Sound file not found: {sound_file}")
                return
                
            # Load and play sound
            sound = self.pygame.mixer.Sound(sound_file)
            sound.play()
            
        except Exception as e:
            print(f"Error playing sound {sound_name}: {e}")
