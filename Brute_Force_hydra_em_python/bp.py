import requests

with open("wordlist.txt", "r") as file:
    wordlist = file.read().splitlines()

    for word in wordlist:
        data = {"user": "", "password": ""}
        response = requests.post("", data=data)
        # coloque o endereco do host dentro das aspas
        if "logout" or "Lougout" in response.text:
            print("senha {} correta".format(word))

# print(response.text)