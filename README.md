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

When executed, `student_dashboard.sh` switches into `~/StudentDashboard`, creates a `.venv` environment with `uv`, installs `streamlit` and `pandas`, writes `app.py` (which also exports `students.csv`), and launches the dashboard.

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
