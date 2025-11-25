"""
SUBIBAJA - Team Score Board Game
Ported from VB6 to Python using tkinter
"""
import tkinter as tk
from tkinter import messagebox
import os
import sys
from datetime import datetime
from game_logic import GameLogic
from audio_manager import AudioManager
from logger import GameLogger


class SubibajaApp:
    """Main application window for the SUBIBAJA scoreboard game"""
    
    def __init__(self, root):
        self.root = root
        self.root.title("SUBIBAJA")
        
        # Configure window to be fullscreen and borderless
        self.root.attributes('-fullscreen', True)
        self.root.configure(bg='#FFFFC0')  # Light cyan background
        
        # Enable key preview (capture all key events)
        self.root.bind('<KeyPress>', self.on_key_press)
        
        # Initialize game components
        base_path = os.path.dirname(os.path.abspath(__file__))
        self.logger = GameLogger(base_path)
        self.audio = AudioManager(base_path)
        self.game_logic = GameLogic(self.logger, self.audio)
        
        # Store references to UI elements
        self.team_images = []
        self.team_labels = []
        self.blue_shapes = []
        self.red_shapes = []
        self.team_canvases = []
        
        # Current focused team (0-3)
        self.focused_team = 0
        
        # Create UI
        self.create_ui()
        
        # Log session start
        self.logger.log_session_start()
        
    def create_ui(self):
        """Create the user interface matching VB6 layout"""
        
        # Get screen dimensions
        screen_width = self.root.winfo_screenwidth()
        screen_height = self.root.winfo_screenheight()
        
        # Create main container
        main_frame = tk.Frame(self.root, bg='#FFFFC0')
        main_frame.pack(fill=tk.BOTH, expand=True)
        
        # Create left-side scale (vertical ruler with labels)
        self.create_scale_frame(main_frame, screen_height)
        
        # Calculate team column positions (distributed across screen)
        scale_width = 80
        available_width = screen_width - scale_width
        column_width = available_width // 4
        
        # Create 4 team columns
        for i in range(4):
            x_pos = scale_width + (i * column_width)
            self.create_team_column(main_frame, i, x_pos, column_width, screen_height)
            
    def create_scale_frame(self, parent, screen_height):
        """Create the vertical scale with score labels from 100 to -100"""
        scale_frame = tk.Frame(parent, bg='#FFFFC0', width=80)
        scale_frame.pack(side=tk.LEFT, fill=tk.Y)
        
        # Add top padding
        tk.Label(scale_frame, text="", bg='#FFFFC0', height=2).pack()
        
        # Score labels from 100 to -100 in steps of 10
        scores = [100, 90, 80, 70, 60, 50, 40, 30, 20, 10, 0, 
                  -10, -20, -30, -40, -50, -60, -70, -80, -90, -100]
        
        for score in scores:
            label = tk.Label(scale_frame, text=str(score), 
                           font=('Arial', 12, 'bold italic'),
                           bg='#FFFFC0', fg='black', width=6)
            label.pack(pady=2)
            
    def create_team_column(self, parent, team_index, x_position, column_width, screen_height):
        """Create a team column with frame, canvas, and labels"""
        
        # Column container with fixed uniform width
        column_frame = tk.Frame(parent, bg='#FFFFC0', width=column_width)
        column_frame.pack(side=tk.LEFT, fill=tk.BOTH, expand=True)
        column_frame.pack_propagate(False)  # Maintain uniform width
        
        # Team label at top (e.g., "Equipo 1")
        team_name = tk.Label(column_frame, text=f"Equipo {team_index + 1}",
                            font=('Arial', 14, 'bold'),
                            bg='#FFFFC0', fg='#FF0000')
        team_name.pack(pady=5)
        
        # Points label (shows current score)
        points_label = tk.Label(column_frame, text="0 puntos",
                               font=('Arial', 16, 'bold italic'),
                               bg='#FFFFC0', fg='#0000FF')
        points_label.pack(pady=5)
        self.team_labels.append(points_label)
        
        # Main frame for team
        team_frame = tk.Frame(column_frame, bg='white',
                             relief=tk.RAISED, borderwidth=2)
        team_frame.pack(fill=tk.BOTH, expand=True, padx=10, pady=5)
        
        # Canvas for shapes and team marker (use relative height)
        canvas_height = int(screen_height * 0.75)  # 75% of screen height
        canvas = tk.Canvas(team_frame, bg='white', 
                          highlightthickness=0)
        canvas.pack(fill=tk.BOTH, expand=True)
        self.team_canvases.append(canvas)
        
        # Store canvas height for calculations
        canvas.update_idletasks()
        self.canvas_height = canvas_height
        
        # Create blue shape (positive scores)
        blue_shape = canvas.create_rectangle(10, 100, 0, 0,
                                            fill='#FF0000', outline='',
                                            state='hidden')
        self.blue_shapes.append(blue_shape)
        
        # Create red shape (negative scores)
        red_shape = canvas.create_rectangle(10, 100, 0, 0,
                                           fill='#0000FF', outline='',
                                           state='hidden')
        self.red_shapes.append(red_shape)
        
        # Create team marker (circle representing the team)
        # Will be positioned after canvas is rendered
        marker = canvas.create_oval(0, 0, 0, 0,
                                   fill='yellow', outline='black', width=2,
                                   tags=f'team{team_index}')
        self.team_images.append(marker)
        
        # Bind focus events to canvas
        canvas.bind('<Button-1>', lambda e, idx=team_index: self.set_focus(idx))
        
        # Schedule initial positioning after canvas is rendered
        self.root.after(100, lambda: self.update_team_display(team_index, 0))
        
    def set_focus(self, team_index):
        """Set focus to a specific team"""
        self.focused_team = team_index
        
        # Update visual feedback for all teams
        for i, canvas in enumerate(self.team_canvases):
            if i == team_index:
                # Highlight focused team marker
                canvas.itemconfig(f'team{i}', width=3)
            else:
                canvas.itemconfig(f'team{i}', width=1)
                
    def on_key_press(self, event):
        """Handle keyboard events"""
        
        # Escape key - exit application
        if event.keysym == 'Escape':
            response = messagebox.askyesno("Salir", "¿Desea salir?")
            if response:
                self.logger.log_session_end()
                self.root.quit()
                
        # Up arrow - move team up (positive score)
        elif event.keysym == 'Up':
            self.handle_team_move_up()
            
        # Down arrow - move team down (negative score)
        elif event.keysym == 'Down':
            self.handle_team_move_down()
            
        # Number keys 1-4 to select team
        elif event.char in '1234':
            team_idx = int(event.char) - 1
            self.set_focus(team_idx)
            
    def handle_team_move_up(self):
        """Handle moving the focused team up (positive direction)"""
        team_num = self.focused_team + 1  # Teams are 1-indexed in logic
        
        # Check bounds before moving
        current_score = self.game_logic.get_team_score(team_num)
        
        if current_score >= self.game_logic.MAX_SCORE:
            messagebox.showinfo("You Win", "You Win")
            return
            
        # Move up
        new_score = self.game_logic.move_team_up(team_num)
        self.update_team_display(self.focused_team, new_score)
        
    def handle_team_move_down(self):
        """Handle moving the focused team down (negative direction)"""
        team_num = self.focused_team + 1
        
        # Check bounds before moving
        current_score = self.game_logic.get_team_score(team_num)
        
        if current_score <= self.game_logic.MIN_SCORE:
            messagebox.showinfo("You Lose", "You Lose")
            return
            
        # Move down
        new_score = self.game_logic.move_team_down(team_num)
        self.update_team_display(self.focused_team, new_score)
        
    def update_team_display(self, team_index, score):
        """Update the visual display for a team based on their score"""
        
        canvas = self.team_canvases[team_index]
        marker = self.team_images[team_index]
        blue_shape = self.blue_shapes[team_index]
        red_shape = self.red_shapes[team_index]
        
        # Update canvas to get current dimensions
        canvas.update_idletasks()
        canvas_width = canvas.winfo_width()
        canvas_height = canvas.winfo_height()
        
        # Ensure minimum dimensions
        if canvas_width < 50 or canvas_height < 100:
            canvas_width = 200
            canvas_height = 500
        
        # Update points label
        points_text = self.game_logic.get_points_text(score)
        self.team_labels[team_index].config(text=points_text)
        
        # Get Y position for marker based on score (normalized to canvas height)
        y_pos = self.get_y_position(score, canvas_height)
        zero_y = self.get_y_position(0, canvas_height)
        
        # Marker dimensions (relative to canvas)
        marker_width = max(40, canvas_width * 0.6)
        marker_height = max(30, canvas_height * 0.04)
        marker_x1 = (canvas_width - marker_width) / 2
        marker_x2 = marker_x1 + marker_width
        
        # Update marker position
        canvas.coords(marker, marker_x1, y_pos, marker_x2, y_pos + marker_height)
        
        # Shape dimensions
        shape_x1 = max(10, canvas_width * 0.1)
        shape_x2 = min(canvas_width - 10, canvas_width * 0.9)
        
        # Update shapes based on score
        if score > 0:
            # Show blue shape (positive)
            canvas.itemconfig(blue_shape, state='normal')
            canvas.itemconfig(red_shape, state='hidden')
            
            # Blue shape from marker to zero line
            canvas.coords(blue_shape, shape_x1, y_pos + marker_height, 
                         shape_x2, zero_y)
            
        elif score < 0:
            # Show red shape (negative)
            canvas.itemconfig(blue_shape, state='hidden')
            canvas.itemconfig(red_shape, state='normal')
            
            # Red shape from zero line to marker
            canvas.coords(red_shape, shape_x1, zero_y, 
                         shape_x2, y_pos)
            
        else:
            # Score is 0 - hide both shapes
            canvas.itemconfig(blue_shape, state='hidden')
            canvas.itemconfig(red_shape, state='hidden')
            
    def get_y_position(self, score, canvas_height):
        """Convert score to Y pixel position (normalized to canvas height)"""
        # Score ranges from -10 to +10
        # Map to canvas height with padding
        padding_top = canvas_height * 0.05
        padding_bottom = canvas_height * 0.05
        usable_height = canvas_height - padding_top - padding_bottom
        
        # Normalize score (-10 to +10) to position (0 to 1)
        # Invert because positive scores should be at top
        normalized = (10 - score) / 20.0  # 0 at top (score=10), 1 at bottom (score=-10)
        
        y_pos = padding_top + (normalized * usable_height)
        return int(y_pos)


def main():
    """Main entry point"""
    root = tk.Tk()
    app = SubibajaApp(root)
    
    # Set initial focus to team 1
    app.set_focus(0)
    
    root.mainloop()


if __name__ == '__main__':
    main()
