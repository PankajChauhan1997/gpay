import 'package:get/get.dart';
import 'package:gpay/Models/usersModel.dart';
import 'package:http/http.dart' as http;

class MyHomeController extends GetxController {
  var isLoading = false.obs;
  Rxn<Users> data = Rxn<Users>();
  int limit = 10;
  int skip = 0;
  bool hasMore = true;
  @override
  onInit() {
    fetchUsers();
    super.onInit();
  }

  Future<void> fetchUsers({bool loadMore = false}) async {
    if (isLoading.value || !hasMore) return;
    isLoading.value = true;
    try {
      final url = "https://dummyjson.com/users?limit=$limit&skip=$skip";

      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final fetchedData = usersFromJson(response.body);
        if (fetchedData.users != null && fetchedData.users!.isNotEmpty) {
          if (loadMore && data.value != null) {
            data.value!.users?.addAll(fetchedData.users!);
          } else {
            // first load
            data.value = fetchedData;
          }
        } else {
          hasMore = false; // no more data
        }
      }
    } catch (e, stackTrace) {
      print("Error Detected.......${e}");
      print("Error Detected..stackTrace.....${stackTrace}");
    } finally {
      isLoading.value = false;
    }
  }
}
