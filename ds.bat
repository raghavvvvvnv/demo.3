@echo off
echo ========================================================
echo Setting up Data Science Lab Environment in Anaconda...
echo ========================================================

:: 1. Create a clean Python 3.11 environment
call conda create -n dslab python=3.11 -y

:: 2. Activate the environment
call conda activate dslab

:: 3. Upgrade pip and install all packages from the text file
python -m pip install --upgrade pip
pip install -r data_science_lab_requirements.txt

:: 4. Download essential NLP corpora and models
python -m nltk.downloader punkt stopwords wordnet
python -m spacy download en_core_web_sm

:: 5. Register the environment as a Jupyter Notebook kernel
python -m ipykernel install --user --name dslab --display-name "Python (Data Science Lab)"

echo ========================================================
echo Installation complete! Launching Jupyter Notebook...
echo Select Kernel: "Python (Data Science Lab)"
echo ========================================================
jupyter notebook
pause
