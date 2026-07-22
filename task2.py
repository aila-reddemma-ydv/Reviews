
'''Task 1 – E‐commerce Product Catalog
Scenario
Design an e‐commerce product catalog that supports multiple product types (e.g.,
Book, Electronics, Clothing) with different behavior and discount logic.
OOP‐Covered
● Classes, objects, inheritance, polymorphism, abstraction, encapsulation
Instructions
● Create an abstract base class Product with attributes like id, name, price and a
method getFinalPrice().
● Create derived classes Book, Electronics, Clothing which implement
getFinalPrice() with their own logic (e.g., books: 10% discount, electronics: 5%
discount, clothing: no discount).
● In main:
● Create a list of Product objects with mixed types.
● Demonstrate polymorphism by calling getFinalPrice() on them without
down‐casing.
● Add validation inside setters (e.g., price > 0).'''

from abc import ABC,abstractmethod

class Product(ABC):
    def __init__(self,id,name,price):
        self.__id=id
        self.name=name
        self.price=price

    def getId():
        return self.__id

    def setId(id):
        self.__id=id

    def getPrice():
        return self.price

    def setPrice(price):
        if price>0:
            self.price=price

    @abstractmethod
    def getFinalPrice(self):
        pass

class Book(Product):
    def __init__(self,id,name,price):
        super().__init__(id,name,price)

    def getFinalPrice(self):
        return f"10% discount on book: {self.price-10}"

class Electronics(Product):
    def __init__(self,id,name,price):
        super().__init__(id,name,price)

    def getFinalPrice(self):
        return f"5% discount on Electronics: {self.price-5}"

class Clothing(Product):
    def __init__(self,id,name,price):
        super().__init__(id,name,price)
        
    def getFinalPrice(self):
        return f"no discount on cloths: {self.price}"

product=[Book(1,"python",300),Electronics(2,"charges",500),Clothing(3,"kurtas",1000)]
for i in product:
    print(i.getFinalPrice())
    

