import requests

with open("/home/ruan/Desktop/projetins/Brute_Force/wordlist.txt", "r") as file:
    wordlist = file.read().splitlines()

    for word in wordlist:
        data = {"user": "administração", "password": "kikoxinha.2"}
        response = requests.post("https://arthurarruda187-create.github.io/escala-kikoxinha/", data=data)
        #if "logout" in response.text:
        #    print("senha {} correta".format(word))

print(response.text)
