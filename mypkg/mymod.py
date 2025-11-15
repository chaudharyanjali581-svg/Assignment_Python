def countlines(name):
    with open(name,'r') as f:
        return len(f.readlines())

def countchars(name):
    with open(name,'r') as f:
        return len(f.read())

def test(name):
    print(f"lines:{countlines(name)}")
    print(f"characters:{countchars(name)}")

if __name__=="__main__":
    filename="sample.txt"
    test(filename)
