def emaillar(a:list):
    st=set() # set() metodini elon qilyapmiz
    for i in a:
        t=i.split("@")[-1] # i ni @ bn kesmalarga ajrat va o [-1] bn oxirgi indeksda turgan so'zni olgin
        st.add(t) # add() metodidan foydalanib set() ga qo'shyapmiz unikal qilish uchun
    return st
natija=emaillar(["user1@gmail.com", "user2@mail.ru", "user3@gmail.com"])
print(natija)
