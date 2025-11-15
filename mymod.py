def countlines(filename):
    with open(filename,'r') as f:
        return len(f.readlines())

def countchars(filename):
    with open(filename,'r') as f:
        return len(f.read())

def test(filename):
    print(f"lines:{countlines(filename)}")
    print(f"characters:{countchars(filename)}")

if __name__=="__main__":
    filename="sample.txt"
    test(filename)
