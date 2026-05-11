
enum Specialization {
  General,
  Pediatric,
  Surgery,
}
abstract class Person {
  String name;
  int age;
  static int personsCount = 0;
  Person(this.name, this.age) {
    personsCount++;
  }
  void displayInfo();
}
class Doctor extends Person {
  Specialization specialization;

  Doctor(
      String name,
      int age,
      this.specialization,
      ) : super(name, age);

  @override
  void displayInfo() {
    print("Doctor Name: $name");
    print("Age: $age");
    print("Specialization: $specialization");
    print("----------------------");
  }
}


abstract class Insurable {
  void applyInsurance();
}
class Patient extends Person implements Insurable {
  String? insuranceCompany;

  Patient(
      super.name,
      super.age,
      this.insuranceCompany,
      );

  @override
  void applyInsurance() {
    if (insuranceCompany != null) {
      print("$name has insurance in $insuranceCompany");
    } else {
      print("$name does not have insurance");
    }
  }

  @override
  void displayInfo() {
    print("Patient Name: $name");
    print("Age: $age");
    print("Insurance: ${insuranceCompany ?? "No Insurance"}");
    print("----------------------");
  }
}

void main() {

  Doctor doctor1 = Doctor(
    "Ahmed",
    45,
    Specialization.Surgery,
  );

  Doctor doctor2 = Doctor(
    "Ali",
    38,
    Specialization.General,
  );

  Patient patient1 = Patient(
    "Mona",
    25,
    "AXA",
  );

  Patient patient2 = Patient(
    "Sara",
    30,
    null,
  );


  List<Person> clinicPeople = [
    doctor1,
    doctor2,
    patient1,
    patient2,
  ];


  for (var person in clinicPeople) {
    person.displayInfo();
  }


  patient1.applyInsurance();
  patient2.applyInsurance();


  print("----------------------");
  print("Total Persons: ${Person.personsCount}");
}