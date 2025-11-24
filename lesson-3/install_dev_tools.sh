set -e

LOG_FILE="install.log"

echo "===== Starting installation $(date) =====" | tee -a "$LOG_FILE"

check_cmd() {
  command -v "$1" >/dev/null 2>&1
}

if check_cmd docker; then
  echo "Docker already installed" | tee -a "$LOG_FILE"
else
  echo "Installing Docker..." | tee -a "$LOG_FILE"
  if check_cmd apt-get; then
    sudo apt-get update
    sudo apt-get install -y docker.io
  else
    echo "apt-get not found. Please install Docker manually on this OS." | tee -a "$LOG_FILE"
  fi
fi


if check_cmd docker-compose; then
  echo "docker-compose already installed" | tee -a "$LOG_FILE"
else
  echo "Installing docker-compose..." | tee -a "$LOG_FILE"
  if check_cmd apt-get; then
    sudo apt-get install -y docker-compose
  else
    echo "apt-get not found. Please install docker-compose manually on this OS." | tee -a "$LOG_FILE"
  fi
fi

if check_cmd python3; then
  echo "Python3 already installed" | tee -a "$LOG_FILE"
else
  echo "Installing Python3..." | tee -a "$LOG_FILE"
  if check_cmd apt-get; then
    sudo apt-get update
    sudo apt-get install -y python3 python3-pip
  else
    echo "apt-get not found. Please install Python3 manually on this OS." | tee -a "$LOG_FILE"
  fi
fi

if check_cmd pip3; then
  echo "pip3 already installed" | tee -a "$LOG_FILE"
else
  echo "Installing pip3..." | tee -a "$LOG_FILE"
  if check_cmd apt-get; then
    sudo apt-get install -y python3-pip
  else
    echo "apt-get not found. Please install pip3 manually on this OS." | tee -a "$LOG_FILE"
  fi
fi

echo "Installing Python libs (torch, torchvision, pillow, Django)..." | tee -a "$LOG_FILE"
pip3 install --upgrade pip >>"$LOG_FILE" 2>&1 || true
pip3 install torch torchvision pillow Django >>"$LOG_FILE" 2>&1 || true

{
  echo "Docker: $(docker --version 2>/dev/null || echo 'not installed')"
  echo "Docker Compose: $(docker-compose --version 2>/dev/null || echo 'not installed')"
  echo "Python: $(python3 --version 2>/dev/null || echo 'not installed')"
  echo "Pip: $(pip3 --version 2>/dev/null || echo 'not installed')"
  echo "Django: $(python3 -m django --version 2>/dev/null || echo 'not installed')"
} | tee -a "$LOG_FILE"

echo "===== Finished installation $(date) =====" | tee -a "$LOG_FILE"
