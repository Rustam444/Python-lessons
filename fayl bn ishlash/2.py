with open("kkk.txt") as f:
    st=set()
    for qator in f.read().split("\n"):
        v=qator.split(",")
        if "visa" in v:
            st.add(v[-1])
    print(sorted(st))