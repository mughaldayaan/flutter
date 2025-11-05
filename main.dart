import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (_){
    return FavoritesProvider();
  }, child: MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const cars = ["Corolla", "city", "yaris", "alto", "cultus"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Showroom"),
        backgroundColor: Colors.yellow,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Favorites()),
              );
            },
            icon: Icon(Icons.favorite, color: Colors.green),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          var car = cars[index];
          bool isfav = context.watch<FavoritesProvider>().isFav(car);
          return ListTile(
            title: Text(car),
            trailing: IconButton(
              onPressed: () {
                context.read<FavoritesProvider>().toggleFavorite(car);
              },
              icon: isfav
                  ? Icon(Icons.favorite, color: Colors.green)
                  : Icon(Icons.favorite_border),
            ),
          );
        },
      ),
    );
  }
}

class FavoritesProvider with ChangeNotifier{
  final List<String> _favorites = [];
  List<String> get favorites => _favorites;

  void removeFavorite(String car){
    favorites.remove(car);
    notifyListeners();
  }

  bool isFav(String car){
    return favorites.contains(car);
  }

  void toggleFavorite(String car){
    if(isFav(car)){
      favorites.remove(car);
    }
    else{
      favorites.add(car);
    }
    notifyListeners();
  }

}
class Favorites extends StatelessWidget {
  const Favorites({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>().favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: favorites.isNotEmpty?
        ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: Text(favorites[index],style: TextStyle(fontSize: 20),),
              trailing: IconButton(
                onPressed: () {
                  context.read<FavoritesProvider>().removeFavorite(favorites[index]);
                },
                icon: Icon(Icons.favorite,color: Colors.green,)
              ),
            );
          },
        ):Text("No Favorites to Show",style: TextStyle(fontSize: 25),),
      ),
    );
  }
}
