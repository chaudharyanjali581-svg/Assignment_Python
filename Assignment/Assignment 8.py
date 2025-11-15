#Question 1
from abc import ABC,abstractmethod
class Appliance(ABC):#abstract class
    @abstractmethod
    def turn_on(self):
        pass
    @abstractmethod
    def turn_off(self):
        pass

#subclass1
class Fan(Appliance):
    def turn_on(self):
        print("Fan is on")
    def turn_off(self):
        print("Fan is off")

#subclass2
class Light(Appliance):
    def turn_on(self):
        print("Light is on")
    def turn_off(self):
        print("Light is off")

#Demonstrating usage
fan=Fan()
light=Light()
fan.turn_on()
light.turn_off()
light.turn_on()
light.turn_off()

#Question 2
from abc import ABC,abstractmethod
class Shape(ABC):#abstract class
    @abstractmethod
    def area(self):
        pass
    @abstractmethod
    def display_Shape(self):
        print(f"This is {self.__class__.__name__}")

#subclass1
class Rectangle(Shape):
    def __init__(self,length,breadth):
        self.length=length
        self.breadth=breadth
    def area(self):
        return self.length*self.breadth
    
#subclass2
class Circle(Shape):
    def __init__(self,radius):
        self.radius=radius
    def area(self):
        return 3.14*self.radius*self.radius
    
#Demonstrating usage
rectangle=Rectangle(5,3)
circle=Circle(4)
rectangle.display_Shape()
print("Area of Rectangle:",rectangle.area())
circle.display_Shape()
print("Area of Circle:",circle.area())

#Question 1(Exception handling)
class divide():
    try:
        x=5/0
        print(x)

    except:
        print("division by zero is not allowed")

#Question 2
class array():
    try:
        a=[1,2,3,4]
        print(a[5])
    except IndexError as ex:
        print("Error:",ex)

#Question 3
def read_files():
    try:
        with open("sample.txt","r") as f:
            content=f.name()
            number=int(content)
            print(f"number in file:{number}")
            
    except FileNotFoundError:
        print("Error: file not found")

    except ValueError:
        print("Error: file content is not a valid number")

#Question 4
class age(Exception):
    pass

def validate_age(a):
    if a<0 or a>150:
        raise age("invalid age. Age should be between o and 150")
    else:
        print("Age is valid")

try:
    a=int(input("enter your age:"))
    validate_age(a)
except age as e:
    print(e)
finally:
    print("Age validation complete.")

#Question 5
def divide_numbers():
    try:
        num1=float(input("enter the Ist number:"))
        num2=float(input("enter the 2nd number:"))
        result=num1/num2
        print("Result:",result)
    except ZeroDivisionError:
        print("Error:division by zero is not allowed")
    except Exception as e:
        print("An error occured:",str(e))
    finally:
        print("operation complete")
divide_numbers()



