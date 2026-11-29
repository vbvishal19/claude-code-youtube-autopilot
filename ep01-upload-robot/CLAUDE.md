# YouTube upload robot — rules for Claude Code
1. Write everything in Python 3.10+ using Google's official google-api-python-client library.
2. Every upload is "unlisted" by default. Never make a video public unless I pass --public myself.
3. Never print, copy or commit client_secret.json or token.json. Put both in .gitignore.
4. Log every upload (time, file, video ID, privacy) to upload_log.txt.
5. Only work inside this folder.
6. Explain each step in plain words. I'm not a programmer.
