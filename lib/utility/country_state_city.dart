
class CountryStateCityList {
  static const List<String> trades = [
    'Software Developer',
    'Designer',
    'Doctor',
    'Engineer',
    'Teacher',
    'Business Owner',
    'Student',
    'Accountant',
    'Lawyer',
    'Architect',
    'Consultant',
    'Other',
  ];

  static const Map<String, List<String>> countryStates = {
    'India': [
      'Andhra Pradesh',
      'Arunachal Pradesh',
      'Assam',
      'Bihar',
      'Chhattisgarh',
      'Goa',
      'Gujarat',
      'Haryana',
      'Himachal Pradesh',
      'Jharkhand',
      'Karnataka',
      'Kerala',
      'Madhya Pradesh',
      'Maharashtra',
      'Manipur',
      'Meghalaya',
      'Mizoram',
      'Nagaland',
      'Odisha',
      'Punjab',
      'Rajasthan',
      'Sikkim',
      'Tamil Nadu',
      'Telangana',
      'Tripura',
      'Uttar Pradesh',
      'Uttarakhand',
      'West Bengal',

      // Union Territories
      'Andaman and Nicobar Islands',
      'Chandigarh',
      'Dadra and Nagar Haveli and Daman and Diu',
      'Delhi',
      'Jammu and Kashmir',
      'Ladakh',
      'Lakshadweep',
      'Puducherry',
    ],
  };

  static const Map<String, List<String>> stateCities = {

    'Andhra Pradesh': [
      'Visakhapatnam',
      'Vijayawada',
      'Guntur',
      'Tirupati',
      'Kurnool',
    ],

    'Arunachal Pradesh': [
      'Itanagar',
      'Tawang',
      'Pasighat',
      'Ziro',
      'Bomdila',
    ],

    'Assam': [
      'Guwahati',
      'Silchar',
      'Dibrugarh',
      'Jorhat',
      'Tezpur',
    ],

    'Bihar': [
      'Patna',
      'Gaya',
      'Muzaffarpur',
      'Bhagalpur',
      'Darbhanga',
    ],

    'Chhattisgarh': [
      'Raipur',
      'Bilaspur',
      'Durg',
      'Korba',
      'Jagdalpur',
    ],

    'Goa': [
      'Panaji',
      'Margao',
      'Vasco da Gama',
      'Mapusa',
      'Ponda',
    ],

    'Gujarat': [
      'Ahmedabad',
      'Surat',
      'Vadodara',
      'Rajkot',
      'Bhavnagar',
    ],

    'Haryana': [
      'Gurugram',
      'Faridabad',
      'Panipat',
      'Hisar',
      'Ambala',
    ],

    'Himachal Pradesh': [
      'Shimla',
      'Dharamshala',
      'Solan',
      'Mandi',
      'Kullu',
    ],

    'Jharkhand': [
      'Ranchi',
      'Jamshedpur',
      'Dhanbad',
      'Bokaro',
      'Deoghar',
    ],

    'Karnataka': [
      'Bengaluru',
      'Mysuru',
      'Hubballi',
      'Mangaluru',
      'Belagavi',
    ],

    'Kerala': [
      'Kochi',
      'Thiruvananthapuram',
      'Kozhikode',
      'Thrissur',
      'Kollam',
    ],

    'Madhya Pradesh': [
      'Bhopal',
      'Indore',
      'Gwalior',
      'Jabalpur',
      'Ujjain',
    ],

    'Maharashtra': [
      'Mumbai',
      'Pune',
      'Nagpur',
      'Nashik',
      'Aurangabad',
    ],

    'Manipur': [
      'Imphal',
      'Thoubal',
      'Bishnupur',
      'Ukhrul',
      'Churachandpur',
    ],

    'Meghalaya': [
      'Shillong',
      'Tura',
      'Jowai',
      'Nongpoh',
      'Baghmara',
    ],

    'Mizoram': [
      'Aizawl',
      'Lunglei',
      'Champhai',
      'Kolasib',
      'Serchhip',
    ],

    'Nagaland': [
      'Kohima',
      'Dimapur',
      'Mokokchung',
      'Tuensang',
      'Wokha',
    ],

    'Odisha': [
      'Bhubaneswar',
      'Cuttack',
      'Rourkela',
      'Puri',
      'Sambalpur',
    ],

    'Punjab': [
      'Ludhiana',
      'Amritsar',
      'Jalandhar',
      'Patiala',
      'Bathinda',
    ],

    'Rajasthan': [
      'Jaipur',
      'Jodhpur',
      'Udaipur',
      'Kota',
      'Ajmer',
    ],

    'Sikkim': [
      'Gangtok',
      'Namchi',
      'Geyzing',
      'Mangan',
      'Singtam',
    ],

    'Tamil Nadu': [
      'Chennai',
      'Coimbatore',
      'Madurai',
      'Salem',
      'Tiruchirappalli',
    ],

    'Telangana': [
      'Hyderabad',
      'Warangal',
      'Karimnagar',
      'Nizamabad',
      'Khammam',
    ],

    'Tripura': [
      'Agartala',
      'Udaipur',
      'Dharmanagar',
      'Kailashahar',
      'Belonia',
    ],

    'Uttar Pradesh': [
      'Lucknow',
      'Kanpur',
      'Varanasi',
      'Agra',
      'Prayagraj',
      'Noida',
      'Ghaziabad',
      'Meerut',
      'Gorakhpur',
      'Deoria',
    ],

    'Uttarakhand': [
      'Dehradun',
      'Haridwar',
      'Haldwani',
      'Roorkee',
      'Nainital',
    ],

    'West Bengal': [
      'Kolkata',
      'Howrah',
      'Durgapur',
      'Siliguri',
      'Asansol',
    ],

    'Andaman and Nicobar Islands': [
      'Port Blair',
    ],

    'Chandigarh': [
      'Chandigarh',
    ],

    'Dadra and Nagar Haveli and Daman and Diu': [
      'Daman',
      'Diu',
      'Silvassa',
    ],

    'Delhi': [
      'New Delhi',
      'North Delhi',
      'South Delhi',
      'East Delhi',
      'West Delhi',
    ],

    'Jammu and Kashmir': [
      'Srinagar',
      'Jammu',
      'Anantnag',
      'Baramulla',
      'Pulwama',
    ],

    'Ladakh': [
      'Leh',
      'Kargil',
    ],

    'Lakshadweep': [
      'Kavaratti',
    ],

    'Puducherry': [
      'Puducherry',
      'Karaikal',
      'Mahe',
      'Yanam',
    ],
  };
}