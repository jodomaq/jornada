"""
Logger for SUBIBAJA game
Handles game session logging to file
"""
import os
from datetime import datetime


class GameLogger:
    """Manages game session logging"""
    
    def __init__(self, base_path):
        """Initialize logger with base path"""
        self.base_path = base_path
        self.log_dir = os.path.join(base_path, 'logs')
        
        # Create logs directory if it doesn't exist
        if not os.path.exists(self.log_dir):
            os.makedirs(self.log_dir)
            
        # Log file path
        self.log_file = os.path.join(self.log_dir, 'game_log.txt')
        
    def log(self, message):
        """Write a message to the log file"""
        try:
            with open(self.log_file, 'a', encoding='utf-8') as f:
                f.write(message + '\n')
        except Exception as e:
            print(f"Error writing to log: {e}")
            
    def log_session_start(self):
        """Log the start of a game session"""
        now = datetime.now()
        date_str = now.strftime('%Y-%m-%d')
        time_str = now.strftime('%H:%M:%S')
        self.log(f"*************************** Inicia juego {date_str} {time_str} ***************************")
        
    def log_session_end(self):
        """Log the end of a game session"""
        now = datetime.now()
        date_str = now.strftime('%Y-%m-%d')
        time_str = now.strftime('%H:%M:%S')
        self.log(f"*************************** Termina juego {date_str} {time_str} ***************************")
        self.log("")
