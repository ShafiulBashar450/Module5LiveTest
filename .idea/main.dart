// Problem 1: Student class
class Student {
  String name;
  int roll;

  // Constructor
  Student(this.name, this.roll);

  // Method to display student info
  void displayInfo() {
    print("Student Name: $name");
    print("Roll Number: $roll");
  }
}

// Problem 2: Inheritance (Person -> Teacher)
class Person {
  String name;

  Person(this.name);
}

class Teacher extends Person {
  String subject;

  Teacher(String name, this.subject) : super(name);

  void displayInfo() {
    print("Teacher Name: $name");
    print("Subject: $subject");
  }
}

// Problem 3: Abstraction (Shape -> Circle)
abstract class Shape {
  double? _area; // private property with getter & setter

  // Abstract method
  void area();

  // Setter
  void setArea(double area) {
    _area = area;
  }

  // Getter
  double getArea() {
    return _area!;
  }
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  void area() {
    double calculatedArea = 3.1416 * radius * radius;
    setArea(calculatedArea);
  }
}

void main() {
  // Problem 1
  print("----- Student Info -----");
  Student s1 = Student("Shafiul Bashar", 101);
  s1.displayInfo();

  // Problem 2
  print("\n----- Teacher Info -----");
  Teacher t1 = Teacher("Hridoy", "Computer Science");
  t1.displayInfo();

  // Problem 3
  print("\n----- Circle Area -----");
  Circle c1 = Circle(7);
  c1.area(); // calculate area
  print("Area of Circle: ${c1.getArea()}");
}
