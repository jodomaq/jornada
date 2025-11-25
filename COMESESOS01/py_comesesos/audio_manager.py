#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Audio manager for ComeSesos application
Handles audio playback using pygame.mixer
"""

import pygame
from pathlib import Path
from typing import Optional

from config import TIMER_AUDIO, ANSWER_AUDIO, PARENT_DIR, AUDIO_DIR, APP_DIR


class AudioManager:
    """Manages audio playback for timer and answer sounds"""
    
    def __init__(self):
        self.initialized = False
        self.timer_sound = None
        self.answer_sound = None
        self.timer_audio_path = None
        self.answer_audio_path = None
        self._initialize()
    
    def _initialize(self):
        """Initialize pygame mixer and load audio files"""
        try:
            # Initialize pygame mixer
            pygame.mixer.init(frequency=22050, size=-16, channels=2, buffer=512)
            self.initialized = True
            print("Audio system initialized")
            
            # Locate and load audio files
            self._locate_and_load_audio()
            
        except Exception as e:
            print(f"Error initializing audio system: {e}")
            self.initialized = False
    
    def _locate_audio_file(self, filename: str) -> Optional[Path]:
        """Find audio file in various possible locations"""
        possible_paths = [
            PARENT_DIR / filename,  # Parent directory (original location)
            AUDIO_DIR / filename,   # audio subdirectory
            APP_DIR / filename,     # Current directory
        ]
        
        for path in possible_paths:
            if path.exists():
                print(f"Found audio file: {path}")
                return path
        
        print(f"Warning: Audio file '{filename}' not found")
        return None
    
    def _locate_and_load_audio(self):
        """Locate and load all audio files"""
        # Timer audio (tictac.wav)
        self.timer_audio_path = self._locate_audio_file(TIMER_AUDIO)
        if self.timer_audio_path:
            try:
                self.timer_sound = pygame.mixer.Sound(str(self.timer_audio_path))
                print(f"Loaded timer sound: {self.timer_audio_path}")
            except Exception as e:
                print(f"Error loading timer sound: {e}")
                self.timer_sound = None
        
        # Answer audio (Musica-Abrir.wav)
        self.answer_audio_path = self._locate_audio_file(ANSWER_AUDIO)
        if self.answer_audio_path:
            try:
                self.answer_sound = pygame.mixer.Sound(str(self.answer_audio_path))
                print(f"Loaded answer sound: {self.answer_audio_path}")
            except Exception as e:
                print(f"Error loading answer sound: {e}")
                self.answer_sound = None
    
    def play_timer_sound(self, loops: int = -1):
        """
        Play the timer countdown sound
        
        Args:
            loops: Number of times to loop (-1 for infinite loop)
        """
        if not self.initialized or not self.timer_sound:
            print("Timer sound not available")
            return
        
        try:
            # Stop any currently playing timer sound
            self.stop_timer_sound()
            # Play with looping
            self.timer_sound.play(loops=loops)
            print("Playing timer sound (looping)")
        except Exception as e:
            print(f"Error playing timer sound: {e}")
    
    def stop_timer_sound(self):
        """Stop the timer countdown sound"""
        if not self.initialized or not self.timer_sound:
            return
        
        try:
            self.timer_sound.stop()
            print("Timer sound stopped")
        except Exception as e:
            print(f"Error stopping timer sound: {e}")
    
    def play_answer_sound(self):
        """Play the answer reveal sound"""
        if not self.initialized or not self.answer_sound:
            print("Answer sound not available")
            return
        
        try:
            # Play once (no looping)
            self.answer_sound.play()
            print("Playing answer sound")
        except Exception as e:
            print(f"Error playing answer sound: {e}")
    
    def stop_answer_sound(self):
        """Stop the answer reveal sound"""
        if not self.initialized or not self.answer_sound:
            return
        
        try:
            self.answer_sound.stop()
        except Exception as e:
            print(f"Error stopping answer sound: {e}")
    
    def stop_all_sounds(self):
        """Stop all currently playing sounds"""
        self.stop_timer_sound()
        self.stop_answer_sound()
    
    def set_timer_volume(self, volume: float):
        """
        Set volume for timer sound
        
        Args:
            volume: Volume level (0.0 to 1.0)
        """
        if self.timer_sound:
            self.timer_sound.set_volume(max(0.0, min(1.0, volume)))
    
    def set_answer_volume(self, volume: float):
        """
        Set volume for answer sound
        
        Args:
            volume: Volume level (0.0 to 1.0)
        """
        if self.answer_sound:
            self.answer_sound.set_volume(max(0.0, min(1.0, volume)))
    
    def cleanup(self):
        """Clean up audio resources"""
        try:
            self.stop_all_sounds()
            if self.initialized:
                pygame.mixer.quit()
                self.initialized = False
                print("Audio system cleaned up")
        except Exception as e:
            print(f"Error during audio cleanup: {e}")
    
    def __del__(self):
        """Destructor to ensure cleanup"""
        self.cleanup()


# Global audio manager instance
_audio_manager = None


def get_audio_manager() -> AudioManager:
    """Get the global AudioManager instance"""
    global _audio_manager
    if _audio_manager is None:
        _audio_manager = AudioManager()
    return _audio_manager


if __name__ == "__main__":
    # Test the audio manager
    print("Testing AudioManager...")
    audio = get_audio_manager()
    
    import time
    
    if audio.initialized:
        print("\nTesting timer sound (3 seconds)...")
        audio.play_timer_sound()
        time.sleep(3)
        audio.stop_timer_sound()
        
        print("\nTesting answer sound...")
        audio.play_answer_sound()
        time.sleep(2)
        
        print("\nCleaning up...")
        audio.cleanup()
    else:
        print("Audio system not initialized properly")
