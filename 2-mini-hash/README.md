# MD5 Hash Cracker

This exercise generates password and cracking using Python, MD5 and Hashcat

## Files

- `safe-hash.py` – Generates 10 random numeric passwords and outputs their MD5 hashes.
- `my_passwords.txt` – Contains the 10 generated MD5 hashes.
- `crack-hash.sh` – Bash script that runs Hashcat to crack MD5 hashes using a mask attack.

## Password Policy

The generated passwords consist of 10 random digits (0–9).

## Usage

Generate the hashes:

./safe-hash.py > my_passwords.txt


Run Hashcat against the hashes using a 10-digit mask:

./crack-hash.sh my_passwords.txt '?d?d?d?d?d?d?d?d?d?d'

<div align="center">

<pre>
    PASSWORDS CRACKED ⚡ IN UNDER 2 MINUTES! TRY HARDER NEXT TIME! ⚡
</pre>

</div
>

### Screenshot of result
![Pwned](pwned.png)

