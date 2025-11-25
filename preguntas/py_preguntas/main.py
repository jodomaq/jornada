import tkinter as tk
from tkinter import ttk, messagebox
import openpyxl
import pygame
import threading
import os

# Initialize pygame mixer
pygame.mixer.init()

# Load workbook
try:
    workbook = openpyxl.load_workbook('PREGUNTAS.xlsx')
    sheets = {
        'SUBEYBAJA': workbook['SUBEYBAJA'],
        'ULTIMOESF': workbook['ULTIMOESF']
    }
except FileNotFoundError:
    messagebox.showerror("Error", "PREGUNTAS.xlsx not found")
    exit(1)

class QuestionBoard:
    def __init__(self, root):
        self.root = root
        self.root.title("Tablero de Preguntas")
        self.root.configure(bg='red')
        self.root.geometry("800x600")

        self.current_sheet = None
        self.current_row = None
        self.contador = 15
        self.timer_running = False
        self.timer_id = None

        # UI Elements
        game_frame = tk.Frame(root, bg='red')
        game_frame.pack(pady=10)

        self.game_label = tk.Label(game_frame, text="Selecciona el juego", bg='red', fg='white', font=("Arial", 12))
        self.game_label.pack(side=tk.LEFT, padx=5)

        self.game_var = tk.StringVar()
        self.game_combo = ttk.Combobox(game_frame, textvariable=self.game_var, values=["SUBEYBAJA", "ULTIMOESF"])
        self.game_combo.pack(side=tk.LEFT, padx=5)
        self.game_combo.bind("<<ComboboxSelected>>", self.select_game)

        num_frame = tk.Frame(root, bg='red')
        num_frame.pack(pady=5)

        self.num_label = tk.Label(num_frame, text="Escribe el número de pregunta", bg='red', fg='white', font=("Arial", 12))
        self.num_label.pack(side=tk.LEFT, padx=5)

        self.num_preg_var = tk.StringVar()
        self.num_preg_entry = tk.Entry(num_frame, textvariable=self.num_preg_var, font=("Arial", 14))
        self.num_preg_entry.pack(side=tk.LEFT, padx=5)

        self.display_text = tk.Text(root, height=10, width=50, font=("Arial", 16), bg='white')
        self.display_text.pack(pady=10)

        # New frame for buttons in a row
        button_frame = tk.Frame(root, bg='red')
        button_frame.pack(pady=5)

        self.pregunta_btn = tk.Button(button_frame, text="Pregunta", command=self.show_question)
        self.pregunta_btn.pack(side=tk.LEFT, padx=5)

        self.respuesta_btn = tk.Button(button_frame, text="Respuesta", command=self.show_answer)
        self.respuesta_btn.pack(side=tk.LEFT, padx=5)

        self.corre_tiempo_btn = tk.Button(button_frame, text="Corre Tiempo", command=self.start_timer)
        self.corre_tiempo_btn.pack(side=tk.LEFT, padx=5)

        self.detener_btn = tk.Button(button_frame, text="Detener", command=self.stop_timer)
        self.detener_btn.pack(side=tk.LEFT, padx=5)

        self.limpia_btn = tk.Button(button_frame, text="Limpia Pant.", command=self.clear_display)
        self.limpia_btn.pack(side=tk.LEFT, padx=5)

        self.timer_label = tk.Label(root, text="15", font=("Arial", 24), bg='red', fg='white')
        self.timer_label.pack()

        self.status_label = tk.Label(root, text="Selecciona un juego", bg='red', fg='white')
        self.status_label.pack(side=tk.BOTTOM, fill=tk.X)

        # Load sounds
        self.sounds = {}
        for sound in ['CHICHARRA.wav', 'drumroll.wav', 'CLICK.wav']:
            try:
                self.sounds[sound] = pygame.mixer.Sound(sound)
            except pygame.error:
                print(f"Warning: {sound} not found")

    def select_game(self, event):
        game = self.game_var.get()
        if game in sheets:
            self.current_sheet = sheets[game]
            self.status_label.config(text="Escribir la clave de la pregunta en número")
        else:
            messagebox.showwarning("Advertencia", "Selecciona otro juego")

    def show_question(self):
        if not self.current_sheet:
            messagebox.showwarning("Advertencia", "Selecciona un juego primero")
            return
        key = self.num_preg_var.get().strip().upper()
        if not key:
            messagebox.showwarning("Advertencia", "Debe insertar un número de pregunta")
            return
        found = False
        for row in self.current_sheet.iter_rows(min_row=2, values_only=True):
            if row[0] and key in str(row[0]).upper():
                self.display_text.delete(1.0, tk.END)
                self.display_text.insert(tk.END, str(row[1]))  # PREGUNTA
                self.current_row = row
                found = True
                break
        if not found:
            messagebox.showwarning("Advertencia", "Pregunta no encontrada")

    def show_answer(self):
        self.stop_timer()
        if not self.current_row:
            messagebox.showwarning("Advertencia", "Primero muestra una pregunta")
            return
        respuesta = self.current_row[2]  # RESPUESTA
        if isinstance(respuesta, (int, float)):
            resultado = str(respuesta)
        else:
            resultado = str(respuesta)
        self.display_text.delete(1.0, tk.END)
        self.display_text.insert(tk.END, resultado)
        if 'drumroll.wav' in self.sounds:
            self.sounds['drumroll.wav'].play()
        self.contador = 15
        self.timer_label.config(text=str(self.contador))

    def start_timer(self):
        if self.timer_running:
            return
        self.timer_running = True
        self.update_timer()

    def update_timer(self):
        if not self.timer_running:
            return
        self.timer_label.config(text=str(self.contador))
        if self.contador == 0:
            self.time_up()
        else:
            self.contador -= 1
            if 'CLICK.wav' in self.sounds:
                self.sounds['CLICK.wav'].play()
            self.timer_id = self.root.after(1000, self.update_timer)

    def stop_timer(self):
        self.timer_running = False
        if self.timer_id:
            self.root.after_cancel(self.timer_id)
        self.contador = 15
        self.timer_label.config(text=str(self.contador))

    def time_up(self):
        self.timer_running = False
        if 'CHICHARRA.wav' in self.sounds:
            self.sounds['CHICHARRA.wav'].play()
        self.display_text.delete(1.0, tk.END)
        # Show image, for now just hide text or message
        messagebox.showinfo("Tiempo terminado", "¡Tiempo agotado!")

    def clear_display(self):
        self.display_text.delete(1.0, tk.END)
        self.stop_timer()

if __name__ == "__main__":
    root = tk.Tk()
    app = QuestionBoard(root)
    root.mainloop()