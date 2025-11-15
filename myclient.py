import mymod
filename=input("enter filename:")
mymod.test(filename)


from mymod import*
filename=input("enter filename:")
test(filename)

from mypkg import mymod
filename =input("enter filename:")
mymod.test(filename)
