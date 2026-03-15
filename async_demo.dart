// Generic class ApiResponse that holds data of type T
class ApiResponse<T> {
  final T data;
  final DateTime timestamp;
  final bool success;

  ApiResponse(this.data, {this.success = true}) : timestamp = DateTime.now();

  @override
  String toString() {
    return 'ApiResponse(success: $success, timestamp: $timestamp, data: $data)';
  }
}

// Async function that returns a Future<ApiResponse> after a 3-second delay
Future<ApiResponse<Map<String, dynamic>>> getUserData() async {
  print('Fetching user data...');

  // Simulate network delay of 3 seconds
  await Future.delayed(const Duration(seconds: 3));

  // Create user data map
  Map<String, dynamic> userData = {
    'id': 096920,
    'name': 'Nico Robin',
    'email': 'robin.nico@yahoo.com',
    'age': 22,
    'isActive': true,
    'courses': ['Mobile Development', 'Data Structures', 'Algorithms'],
    'grades': {
      'Mobile Development': 92.5,
      'Data Structures': 88.0,
      'Algorithms': 95.5,
    },
  };

  // Return ApiResponse with the user data
  return ApiResponse<Map<String, dynamic>>(userData);
}

// Main function
void main() async {
  print('=' * 50);
  print('STARTING GRADING SYSTEM DEMO');
  print('=' * 50);
  print('Current time: ${DateTime.now()}');
  print('-' * 50);

  try {
    // Use await to get the result from getUserData()
    print('⏳ Requesting user data...');
    ApiResponse<Map<String, dynamic>> response = await getUserData();

    print('✅ Data received at: ${response.timestamp}');
    print('✅ Success: ${response.success}');
    print('-' * 50);
    print('📋 USER DATA:');
    print('   ID: ${response.data['id']}');
    print('   Name: ${response.data['name']}');
    print('   Email: ${response.data['email']}');
    print('   Age: ${response.data['age']}');
    print('   Active: ${response.data['isActive'] ? 'Yes' : 'No'}');
    print('   Courses: ${response.data['courses'].join(', ')}');
    print('\n📊 GRADES:');

    // Display grades
    double total = 0;
    response.data['grades'].forEach((course, grade) {
      print('   • $course: $grade');
      total += grade;
    });

    // Calculate and display average
    double average = total / response.data['grades'].length;
    print('-' * 30);
    print('   📈 Average Grade: ${average.toStringAsFixed(2)}');
  } catch (e) {
    print('❌ Error fetching user data: $e');
  }

  print('-' * 50);
  print('Program completed at: ${DateTime.now()}');
  print('=' * 50);
}
