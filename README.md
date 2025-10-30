# humingqiang9-test_sc25

## Haskell Random File Writer

The file `random_file_writer.hs` contains a Haskell program that reads user input and saves it to a file with a random name.

### Program Description

The Haskell program:

1. Prompts the user for input
2. Reads multi-line input from the user
3. Generates a random filename with timestamp and random characters
4. Saves the input to the randomly named file
5. Reports the name of the file where the input was saved

The program generates filenames in the format: `file_YYYYMMDD_HHMMSS_xxxxxxxx.txt`
Where `xxxxxxxx` is a random 8-character string.

### How to Run

To compile and run this program, you need to have Haskell GHC compiler installed:

```bash
# Install GHC if not already installed
sudo apt install ghc

# Compile the program
ghc random_file_writer.hs

# Run the program
./random_file_writer
```

Then enter your text and press Ctrl+D (or Ctrl+Z on Windows) to finish input.