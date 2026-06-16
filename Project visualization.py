import tkinter as tk
from tkinter import ttk

class BCD2BinaryGUI:
    def __init__(self, root):
        self.root = root
        self.root.title("Structural Signed BCD to Signed Binary Converter")
        self.root.geometry("1150x520")
        self.root.configure(bg="#121212")
        
        # Style configuration
        self.style = ttk.Style()
        self.style.theme_use("clam")
        self.style.configure(".", background="#121212", foreground="#FFFFFF")
        
        # State Variables
        self.sign_val = tk.IntVar(value=0)
        self.bcd_input_val = tk.StringVar(value="226")
        
        self.create_widgets()
        self.update_circuit()

    def create_widgets(self):
        # --- Control Panel Top ---
        control_frame = tk.Frame(self.root, bg="#1e1e1e", bd=1, relief="solid")
        control_frame.pack(fill="x", padx=20, pady=15)
        
        tk.Label(control_frame, text="Sign Bit (S):", bg="#1e1e1e", fg="#BB86FC", font=("Arial", 11, "bold")).grid(row=0, column=0, padx=5, pady=10, sticky="w")
        tk.Radiobutton(control_frame, text="+ (0)", variable=self.sign_val, value=0, command=self.update_circuit, bg="#1e1e1e", fg="#FFFFFF", selectcolor="#2e2e2e", activebackground="#1e1e1e", activeforeground="#FFFFFF").grid(row=0, column=1, padx=10, pady=10)
        tk.Radiobutton(control_frame, text="- (1)", variable=self.sign_val, value=1, command=self.update_circuit, bg="#1e1e1e", fg="#FFFFFF", selectcolor="#2e2e2e", activebackground="#1e1e1e", activeforeground="#FFFFFF").grid(row=0, column=2, padx=10, pady=10)
        
        tk.Label(control_frame, text="3-Digit BCD Input (000-999):", bg="#1e1e1e", fg="#BB86FC", font=("Arial", 11, "bold")).grid(row=0, column=3, padx=20, pady=10, sticky="w")
        
        vcmd = (self.root.register(self.validate_input), '%P')
        self.entry = tk.Entry(control_frame, textvariable=self.bcd_input_val, width=10, bg="#2e2e2e", fg="#FFFFFF", insertbackground="white", font=("Arial", 11), validate="key", validatecommand=vcmd)
        self.entry.grid(row=0, column=4, padx=5, pady=10)
        self.bcd_input_val.trace_add("write", lambda *args: self.update_circuit())

        # --- Canvas for Block Diagram ---
        self.canvas = tk.Canvas(self.root, bg="#121212", highlightthickness=0)
        self.canvas.pack(fill="both", expand=True, padx=20, pady=10)

    def validate_input(self, P):
        if P == "": return True
        if P.isdigit() and len(P) <= 3:
            return True
        return False

    def draw_block(self, x1, y1, x2, y2, title, value_str, color="#03DAC6"):
        self.canvas.create_rectangle(x1, y1, x2, y2, fill="#1e1e1e", outline=color, width=2, tags="circuit")
        self.canvas.create_text((x1 + x2)/2, y1 + 15, text=title, fill="#888888", font=("Arial", 9, "bold"), tags="circuit")
        self.canvas.create_text((x1 + x2)/2, (y1 + y2)/2 + 5, text=value_str, fill="#FFFFFF", font=("Consolas", 11, "bold"), tags="circuit")

    # FIX: Added default arrow_type parameter to handle lines without arrowheads properly
    def draw_arrow(self, x1, y1, x2, y2, label="", color="#555555", dash=None, arrow_type=tk.LAST):
        self.canvas.create_line(x1, y1, x2, y2, arrow=arrow_type, fill=color, width=2, dash=dash, tags="circuit")
        if label:
            self.canvas.create_text((x1 + x2)/2, y1 - 10, text=label, fill=color, font=("Consolas", 9), tags="circuit")

    def update_circuit(self):
        self.canvas.delete("circuit")
        
        s = self.sign_val.get()
        bcd_str = self.bcd_input_val.get().zfill(3) if self.bcd_input_val.get() else "000"
        
        try:
            val = int(bcd_str)
        except ValueError:
            val = 0
            
        h = int(bcd_str[0])
        t = int(bcd_str[1])
        u = int(bcd_str[2])
        
        h_x100 = h * 100
        t_x10 = t * 10
        sum_7bit = t_x10 + u
        sum_10bit = h_x100 + sum_7bit
        
        bin_unsigned_str = format(sum_10bit, '010b')
        twos_val = (~sum_10bit + 1) & 0x3FF
        bin_twos_str = format(twos_val, '010b')
        
        final_magnitude_bin = bin_twos_str if s == 1 else bin_unsigned_str
        final_output_bin = f"{s}_{final_magnitude_bin}"
        
        # --- Draw Diagram Blocks ---
        self.draw_block(30, 180, 140, 260, "12-Bit BCD Input", f"{bcd_str}\n(Bin Slices)", "#BB86FC")
        
        self.draw_arrow(140, 200, 200, 120, f"H: {h:04b}")
        self.draw_arrow(140, 220, 200, 220, f"T: {t:04b}")
        self.draw_arrow(140, 240, 390, 320, f"U: {u:04b}")
        
        self.draw_block(200, 80, 330, 150, "100x Multiplier", f"Hex: {h_x100:03x}\nDec: {h_x100}")
        self.draw_block(200, 185, 330, 255, "10x Multiplier", f"Hex: {t_x10:02x}\nDec: {t_x10}")
        
        self.draw_arrow(330, 220, 390, 220)
        self.draw_block(390, 200, 500, 340, "7-Bit Adder", f"Sum: {sum_7bit}\nHex: {sum_7bit:02x}\n{format(sum_7bit, '07b')}")
        
        self.draw_arrow(330, 115, 560, 115)
        self.draw_arrow(500, 270, 560, 195)
        self.draw_block(560, 100, 680, 210, "10-Bit Adder", f"Mag: {sum_10bit}\nHex: {sum_10bit:03x}\n{bin_unsigned_str}")
        
        self.draw_arrow(680, 130, 820, 130, "Unsigned Stream")
        self.draw_arrow(680, 175, 710, 175)
        self.draw_arrow(710, 175, 710, 255, arrow_type=None) # FIX: Passed token via correct parameter
        self.draw_arrow(710, 255, 730, 255)
        
        self.draw_block(730, 220, 850, 290, "2's Complement", f"Negated Hex:\n{twos_val:03x}\n{bin_twos_str}")
        
        self.draw_arrow(850, 255, 890, 190)
        self.draw_arrow(820, 130, 890, 130)
        
        # MUX Shape
        self.canvas.create_polygon(890, 100, 950, 115, 950, 205, 890, 220, fill="#1e1e1e", outline="#CF6679", width=2, tags="circuit")
        self.canvas.create_text(920, 135, text="0", fill="#FFFFFF", font=("Arial", 10, "bold"), tags="circuit")
        self.canvas.create_text(920, 185, text="1", fill="#FFFFFF", font=("Arial", 10, "bold"), tags="circuit")
        self.canvas.create_text(920, 160, text="MUX", fill="#888888", font=("Arial", 9, "bold"), tags="circuit")
        
        sign_color = "#6200EE" if s == 1 else "#03DAC6"
        self.draw_arrow(920, 320, 920, 210, f"S = {s}", color=sign_color, dash=(4, 2))
        
        self.draw_arrow(950, 160, 1010, 160)
        
        final_dec = -val if s == 1 else val
        self.canvas.create_rectangle(1010, 120, 1130, 200, fill="#1e1e1e", outline="#03DAC6", width=2, tags="circuit")
        self.canvas.create_text(1070, 135, text="SIGNED BINARY", fill="#888888", font=("Arial", 8, "bold"), tags="circuit")
        self.canvas.create_text(1070, 155, text=f"Dec: {final_dec}", fill="#FFFFFF", font=("Arial", 10, "bold"), tags="circuit")
        self.canvas.create_text(1070, 178, text=final_output_bin, fill="#BB86FC", font=("Consolas", 9, "bold"), tags="circuit")

if __name__ == "__main__":
    root = tk.Tk()
    app = BCD2BinaryGUI(root)
    root.mainloop()