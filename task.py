l=[['jeans',500,'XL'],['kurtas',1000,'M'],['sarees',2000,'L'],['shirts',900,'M'],['pants',700,'X']]
inl=[]
stl=[]
for i in range(len(l)):
    for s in l[i]:
      s1=str(s)

        if s1.isdigit():
            inl.append(s)
        else:
            stl.append(s)
print(f"int list:{inl}\nstring list:{stl}")


