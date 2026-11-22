def search_janr(cinema:list, janr: str)->list:
    return [i for i in cinema if i["genre"]==janr]
    
cinema= [
    {"title": "Avatar", "genre": "Fantastika", "price": 40000},
    {"title": "Sherlock", "genre": "Detektiv", "price": 30000},
    {"title": "Oq yo'l", "genre": "Drama", "price": 25000},
    {"title": "Dune", "genre": "Fantastika", "price": 35000}
]
m=search_janr(cinema,input("janrni kiriting:").capitalize())
print(m)
