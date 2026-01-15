// ignore: dangling_library_doc_comments
/**
 * ===========================
 *   ANDROID SETUP ONLY!!
 * ===========================
 * 
 * RUN COMMAND IN ROOT PROJECT TERMINAL:
 * -------------------------------------
 * keytool -list -v -alias androiddebugkey -keystore "$env:USERPROFILE\.android\debug.keystore" -storepass 
android
Alias name: androiddebugkey
Creation date: 9 Dec 2023
Entry type: PrivateKeyEntry
Certificate chain length: 1
Certificate[1]:
Owner: C=US, O=Android, CN=Android Debug
Issuer: C=US, O=Android, CN=Android Debug
Serial number: 1
Valid from: Sat Dec 09 13:27:50 CAT 2023 until: Mon Dec 01 13:27:50 CAT 2053
Certificate fingerprints:
         SHA1: BE:3E:32:84:2C:3D:57:96:8C:C3:F5:C1:26:AA:CF:38:53:00:17:24
         SHA256: 26:32:EF:A7:B5:DF:C1:04:5D:F3:52:8D:20:A0:25:A4:7F:A2:CC:96:20:A6:89:D6:4A:92:D7:C6:90:78:09:EC6:90:78:09:E2
Signature algorithm name: SHA256withRSA
Subject Public Key Algorithm: 2048-bit RSA key
Version: 1
PS C:\Ukeytool -list -v -alias androiddebugkey -keystore "$env:USERPROFILE\.android\debug.keystore" -storepass android\
Alias name: androiddebugkey
Creation date: 9 Dec 2023
Entry type: PrivateKeyEntry
Certificate chain length: 1
Certificate[1]:
Owner: C=US, O=Android, CN=Android Debug
Issuer: C=US, O=Android, CN=Android Debug
Serial number: 1
Valid from: Sat Dec 09 13:27:50 CAT 2023 until: Mon Dec 01 13:27:50 CAT 2053
Certificate fingerprints:
         SHA1: BE:3E:32:84:2C:3D:57:96:8C:C3:F5:C1:26:AA:CF:38:53:00:17:24
         SHA256: 26:32:EF:A7:B5:DF:C1:04:5D:F3:52:8D:20:A0:25:A4:7F:A2:CC:96:20:A6:89:D6:4A:92:D7:C6:90:78:09:E2
Signature algorithm name: SHA256withRSA
Subject Public Key Algorithm: 2048-bit RSA key
Version: 1


**

WHAT IS SHA1 AND SHA2 IN SIMPLE TERMS

Great question — this is an important concept, especially for Firebase and Android apps 👍

Let me explain it in very simple terms.

🔐 What is SHA?

SHA means:
👉 Secure Hash Algorithm

It is a special way of turning any data into a unique digital fingerprint.

🧠 Think of it like this

Imagine:

Your app = a person

SHA = the person's fingerprint

No two people have the same fingerprint.
No two apps have the same SHA fingerprint.

🔑 What is SHA1?

SHA1 is an older type of fingerprint.

It looks like this:

A3:F1:9C:45:88:2D:91:FA:...


Firebase uses SHA1 to:

Verify your Android app

Allow Google Sign-In

Allow Phone Auth

Allow Firebase Dynamic Links

🔑 What is SHA256 (SHA2)?

SHA256 is part of SHA2 family
It is a newer and more secure fingerprint.

It looks like:

9B:1F:0A:44:3C:98:71:...


Google uses SHA256 for:

Google Play App Signing

New Android security rules

📱 Why your app needs SHA

When you connect your Android app to Firebase:

Firebase asks:

"Is this app really yours?"

Your SHA fingerprint proves:
✔ This app was built by you
✔ It is not fake
✔ It is allowed to use Firebase services

🎯 Simple Summary
Term	Meaning
SHA1	Old fingerprint for your app
SHA256 (SHA2)	New stronger fingerprint
SHA	The fingerprint system
🧩 Real life example

Like:

National ID number = identifies you

SHA fingerprint = identifies your app

If you want, I can show you:
✅ Where to paste SHA in Firebase
✅ Which SHA Firebase features need
✅ How to get release SHA for Play Store

Just ask 😄
 */