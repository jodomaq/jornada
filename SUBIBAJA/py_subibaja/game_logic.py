"""
Game logic for SUBIBAJA
Handles team state, scoring, and game rules
"""


class GameLogic:
    """Manages game state and team scoring logic"""
    
    MAX_SCORE = 10
    MIN_SCORE = -10
    
    def __init__(self, logger, audio_manager):
        """Initialize game logic with logger and audio manager"""
        self.logger = logger
        self.audio = audio_manager
        
        # Team scores (1-indexed: teams 1, 2, 3, 4)
        self.team_scores = {1: 0, 2: 0, 3: 0, 4: 0}
        
        # Question/move counter
        self.move_counter = 1
        
    def get_team_score(self, team_num):
        """Get current score for a team (1-4)"""
        return self.team_scores.get(team_num, 0)
        
    def move_team_up(self, team_num):
        """Move team up (increase score by 1)"""
        # Increment score
        self.team_scores[team_num] += 1
        new_score = self.team_scores[team_num]
        
        # Log the move
        self.log_team_state(team_num, new_score)
        
        # Play positive sound
        self.audio.play_sound('afirmativo')
        
        return new_score
        
    def move_team_down(self, team_num):
        """Move team down (decrease score by 1)"""
        # Decrement score
        self.team_scores[team_num] -= 1
        new_score = self.team_scores[team_num]
        
        # Log the move
        self.log_team_state(team_num, new_score)
        
        # Play negative sound
        self.audio.play_sound('negativo')
        
        return new_score
        
    def log_team_state(self, team_num, new_score):
        """Log the team state after a move"""
        from datetime import datetime
        
        # Log the specific move
        self.logger.log(f"Equipo: {team_num} / Nivel: {new_score} / Consecutivo: {self.move_counter}")
        self.move_counter += 1
        
        # Log timestamp
        now = datetime.now()
        separator = f"-------------------------- {now.strftime('%H:%M:%S')} {now.strftime('%Y-%m-%d')}"
        self.logger.log(separator)
        
        # Log all team scores
        for team in range(1, 5):
            score = self.team_scores[team]
            self.logger.log(f"Equipo: {team} Tiene: {score} puntos")
            
        self.logger.log(separator)
        self.logger.log("")
        
    def get_points_text(self, score):
        """Convert numeric score to text display (e.g., '50 puntos')"""
        # Convert score level (-10 to 10) to points (-100 to 100)
        points = score * 10
        return f"{points} puntos"
