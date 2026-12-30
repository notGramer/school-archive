import subprocess
import platform

# Funktion
def my_function():
    print("Hello World")

# Erstellt eine Datei mit Textinhalt
def create_payload():
    with open("myfile.txt", "w") as file:
        file.write("Hello, World!")

# Öffnet das Terminal und führt Befehle aus
def open_terminal():
    commands = "cd ~/Documents; exec bash"
    subprocess.run(["gnome-terminal", "--", "bash", "-c", commands])


# Programmstart
answer = 'Y'
if answer == "Y":
    # OS Detection
    def OS_Detection():
        os_name = platform.system()
        if os_name == "Windows":
            print("You're using Windows!")
        elif os_name == "Linux":
            print("You're using Linux!")
        elif os_name == "Darwin":  # macOS ist 'Darwin'
            print("You're using macOS!")
        else:
            print("Unknown OS:", os_name)

            
    OS_Detection()  # Betriebssystem erkennen
    create_payload()  # Datei erstellen
    #open_terminal()  # Terminal öffnen und Befehle ausführen
else:
    exit()
