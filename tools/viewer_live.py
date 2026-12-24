import sys, threading, tkinter as tk
from pathlib import Path
sys.path.insert(0, str(Path(sys.argv[1]) / "tools"))
from vr04_screen_rec import RecorderState, receiver_loop

state = RecorderState()
state.preview = True
last_frame = -1
root = tk.Tk()
root.title("BlakMod - Gafas a PC")
root.configure(bg="black")
label = tk.Label(root, text="Esperando video USB de las gafas (HD o analogico)...", fg="white", bg="black")
label.pack(fill="both", expand=True)
root.geometry("960x540")
threading.Thread(target=receiver_loop, args=("192.168.3.1", 8088, state), daemon=True).start()
def update():
    global last_frame
    if state.have_first_frame.is_set() and state.rx_frames != last_frame:
        with state.lock:
            frame = state.frame_rgb.copy()
            last_frame = state.rx_frames
            mode = state.mode_label
        h, w = frame.shape[:2]
        image = tk.PhotoImage(data=f"P6\n{w} {h}\n255\n".encode() + frame.tobytes(), format="PPM")
        label.configure(image=image, text="")
        label.image = image
        root.title("BlakMod - Gafas a PC | " + mode)
    root.after(25, update)
def close():
    state.stop.set()
    root.destroy()
root.protocol("WM_DELETE_WINDOW", close)
update()
root.mainloop()
