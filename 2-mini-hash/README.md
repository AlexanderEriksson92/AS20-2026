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

## Bonus 1 – SSM-PIN2

- `ssm-pin2.py` – Brute-forces a six-digit PIN using MD5 and SHA-1.
- Flag: `cratectf{hashi_bashi_pumpkin_juice}`

## Bonus 2 – Yescrypt

- `yescrypt-cracker.sh` – Bash script that extracts yescrypt hashes from a shadow file, uses the RockYou wordlist and runs John the Ripper.
- `kali-hash.txt` – Contains the extracted yescrypt hash for the Kali user.
- John the Ripper successfully recovered the password using the RockYou wordlist.

### Usage

Run the script against a shadow file:

```bash
./yescrypt-cracker.sh kali-hash.txt

<div align="center">

<pre>
    PASSWORDS CRACKED ⚡ IN UNDER 2 MINUTES! TRY HARDER NEXT TIME! ⚡
</pre>

</div
>

### Screenshot of result
![Pwned](pwned.png)

