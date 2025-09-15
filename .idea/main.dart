// Problem 1:
class Student {
  String name;
  int roll;

  Student(this.name, this.roll);

  void displayInfo() {
    print("Student Name: $name");
    print("Roll Number: $roll");
  }
}

// Problem 2:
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

// Problem 3:
abstract class Shape {
  double? _area;

  void area();


  void setArea(double area) {
    _area = area;
  }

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
  print("Student Info");
  Student s1 = Student("Shafiul Bashar", 101);
  s1.displayInfo();

  // Problem 2
  print("\nTeacher Info");
  Teacher t1 = Teacher("Hridoy", "Computer Science");
  t1.displayInfo();

  // Problem 3
  print("\nCircle Area");
  Circle c1 = Circle(7);
  c1.area(); // calculate area
  print("Area of Circle: ${c1.getArea()}");
}
