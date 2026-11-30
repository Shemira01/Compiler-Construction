cat << 'EOF' > README.md
# ICS 2401: Compiler Construction — Assignment I (LEX Specifications)

- **Institution:** Jomo Kenyatta University of Agriculture and Technology (JKUAT)
- **Course:** B.Sc. Computer Technology
- **Unit:** ICS 2401 — Compiler Construction

## Group Members

| No. | Student Name | Registration Number |
| :--- | :--- | :--- |
| 1 | Shemiramoth Mugo Maina | SCT212-0061/2023 |
| 2 | Eustace Mwaura | SCT212-0049/2023 |
| 3 | Samuel Kuria | SCT212-0476/2023 |
| 4 | Cecil Kioko | SCT212-0047/2023 |
| 5 | Kerry Nkiria | SCT212-0327/2023 |
| 6 | Adrian Kagambi | SCT212-0305/2023 |
| 7 | Mercy Nzambi | SCT212-0058/2023 |

## Assignment Files Overview

- **`words.l` / `wordcount.l` (Question 1i):** Counts the total number of words and cumulative character size in an input file or standard input.
- **`abc.l` (Question 1ii):** Scans English alphabetic words and replaces every occurrence of the substring `"abc"` with `"ABC"`.
- **`verbs.l` (Question 2):** Recognizes and classifies the 20 specified English auxiliary/action verbs (`is`, `am`, `are`, `were`, `was`, `be`, `being`, `been`, `do`, `does`, `did`, `will`, `would`, `should`, `can`, `could`, `has`, `have`, `had`, `go`).

## Build and Run Instructions

Ensure `flex` and `gcc` are installed on your system before running them:

```bash
# Install flex if not already present (Debian/Kali)
sudo apt update && sudo apt install -y flex

# Question 1(i)
flex wordcount.l && gcc lex.yy.c -o words
./words sample.txt

# Question 1(ii)
flex abc.l && gcc lex.yy.c -o abc_replace
./abc_replace sample.txt

# Question 2
flex verbs.l && gcc lex.yy.c -o verbs
./verbs sample.txt
