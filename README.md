# bash-streamlit-dashboard-demo

Automate setting up, creating, and launching an interactive **Student Performance Dashboard** with a single Bash script (`.sh`).

## Dashboard Preview

![Student Performance Dashboard](dashboard-preview.jpg)

*Example preview of Dashboard.*

---

## Project Structure

```text
bash-streamlit-dashboard-demo/
├── dashboard-preview.jpg
├── README.md
└── student_dashboard.sh
```

`student_dashboard.sh` creates `app.py` (and a virtual environment .venv) and installs pandas and streamlit automatically when you run it.
Steps inside the .sh file are as follows:
step 1: Creates a 'StudentDashboard' directory
step 2: Installs uv, creates .venv and install necessary libraries
step 3: Creates dashboard using python script
step 4: Runs the `app.py` file

---

## Prerequisites

- **Python 3.x** (`python3` or `python`)
- **pip**
- **Bash shell** (built-in on Linux/macOS; **Git Bash** or **WSL** on Windows)

---

## Run Commands by OS

### Linux / macOS

```bash
chmod +x student_dashboard.sh
./setup.sh
```

### Windows — Git Bash (Recommended)

Open **Git Bash** in the project folder:

```bash
bash student_dashboard.sh
```

### Windows — WSL

Open your WSL terminal in the project folder:

```bash
chmod +x student_dashboard.sh
./setup.sh
```

### Windows — PowerShell / CMD (Fallback via Git Bash or WSL)

PowerShell and CMD do not execute `.sh` files natively. Call Git Bash or WSL directly:

```powershell
& "C:\Program Files\Git\bin\bash.exe" ./student_dashboard.sh
```

---

## Stop & Troubleshooting

- **Stop the server:** Press `Ctrl + C` in the terminal.
- **Port 8501 in use:** Run `streamlit run app.py --server.port 8502`.
