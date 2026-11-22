import math
class circle:
    def __init__(self,radius,color):
        self.radius=radius
        self.colour=color
    def get_radius(self):
        return self.radius
    def set_radius(self,new_radius):
        self.radius=new_radius
    def get_color(self):
        return self.colour
    def set_color(self,new_color):
        self.set_color=new_color
    def get_area(self):
        return ( math.pi*(self.radius**2))
    def get_circumference(self):
        return ( 2*math.pi*self.radius)
    def __str__(self):
        return f"radius:{self.radius},  rangi:{self.colour},  Yuza:{self.get_area():.2f},  circumference:{self.get_circumference():.2f}"
circle1=circle(3,"blue")
print(circle1)
    
