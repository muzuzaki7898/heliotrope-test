#!/bin/bash
set -e

# Update dan install dependencies
sudo apt update && sudo apt install -y \
    build-essential \
    python3-dev \
    python3-pip \
    git \
    cmake \
    curl \
    wget \
    libstdc++-12-dev

# Buat virtualenv
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip

# Clone pythonmonkey
git clone https://github.com/Distributive-Network/pythonmonkey.git
cd pythonmonkey

# Build pythonmonkey
python setup.py build
python setup.py install

# Test import
python -c "import pythonmonkey; print('✅ PythonMonkey berhasil diinstall')"
