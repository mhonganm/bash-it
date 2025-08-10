#!/bin/bash

# This script will install Bash-it and set the powerline-multiline theme.

echo "This script will:
- Install Bash-it.
- Set the powerline-multiline theme.
"
echo "This script requires sudo privileges to install git if it's not present."
echo ""

# Check if git is installed
if ! command -v git &> /dev/null
then
    echo "Step 1: Git is not installed. Installing git..."
    sudo apt-get update
    sudo apt-get install git -y
fi

# Clone the bash-it repository
echo "Step 2: Cloning Bash-it repository..."
git clone --depth=1 https://github.com/Bash-it/bash-it.git ~/.bash_it

# Run the bash-it installer
echo "Step 3: Running Bash-it installation script..."
~/.bash_it/install.sh --silent

# Set the theme to powerline-multiline
echo "Step 4: Setting the theme to powerline-multiline..."
sed -i 's/BASH_IT_THEME=.*/BASH_IT_THEME="powerline-multiline"/' ~/.bashrc
sed -i 's/## BASH_IT_THEME=.*/BASH_IT_THEME="powerline-multiline"/' ~/.bashrc

# Source the .bashrc file to apply the changes immediately
echo "Step 5: Applying the changes to the current terminal session."
source ~/.bashrc

echo "Bash-it has been installed and the theme has been set."
echo "The changes have been applied to this terminal. They will be permanent on new sessions."
