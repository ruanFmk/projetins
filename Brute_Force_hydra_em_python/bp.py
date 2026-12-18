import requests

with open("wordlist.txt", "r") as file:
    wordlist = file.read().splitlines()

    for word in wordlist:
        data = {"user": "", "password": ""}
        response = requests.post("", data=data)
        # coloque o endereco dentro das aspas
        if "logout" in response.text:
            print("senha {} correta".format(word))

print(response.text)