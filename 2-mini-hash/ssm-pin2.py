import hashlib

# Hashvärdet från utmaningen
correct_hash ="724fbb027396e86ab68c116ad40fb9b6ebba09fb"

# For loop that test all possible 6 digit combination between 000000 to 999999
for number in range(1000000):

# Making the number to a PIN with 6 digits
    pin = f"{number:06d}"

# Using the MD5-hash
    md5_hash = hashlib.md5(pin.encode()).digest()

# Using the SHA1-hash
    sha1_hash = hashlib.sha1(md5_hash).hexdigest()

# Evaluate the calculated PIN with the hashed variable
    if sha1_hash == correct_hash:
        print(f"PIN found: {pin}")
        break

# If they dont match 
else:
    print("No matching PIN found.")
