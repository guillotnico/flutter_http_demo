class Address {
  final String street;
  final String city;
  final String zipcode;

  Address({required this.street, required this.city, required this.zipcode});

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    street:  json['street'],
    city:    json['city'],
    zipcode: json['zipcode'],
  );
}

class Company {
  final String name;

  Company({required this.name});

  factory Company.fromJson(Map<String, dynamic> json) => Company(
    name: json['name'],
  );
}

class User {
  final int     id;
  final String  name;
  final String  email;
  final String  phone;
  final String  website;
  final Address address;
  final Company company;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
    required this.address,
    required this.company,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id:      json['id'],
    name:    json['name'],
    email:   json['email'],
    phone:   json['phone'],
    website: json['website'],
    address: Address.fromJson(json['address']),
    company: Company.fromJson(json['company']),
  );
}