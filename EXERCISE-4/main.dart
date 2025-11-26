import 'package:flutter/material.dart';
import './data/jokes.dart';
import './model/joke_model.dart';
Color appColor = Colors.green[300] as Color;

void main() => runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: appColor,
          title: const Text("Favorite Jokes"),
        ),
        body: FavoriteCard(jokeCards: jokes)
      ),
    ));

class FavoriteCard extends StatefulWidget {
  final List<Joke> jokeCards;
  const FavoriteCard({
    required this.jokeCards,
    super.key,
  });

  @override
  State<FavoriteCard> createState() => _FavoriteCardState();
}

class _FavoriteCardState extends State<FavoriteCard> {
  int? favoriteId;
  void onFavoriteClick(int id){
    setState(() {
      favoriteId = id;
    });
  }
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.jokeCards.length,
      itemBuilder: (context, index) {
        Joke joke = widget.jokeCards[index];
        return JokeCard(onFavoriteClick:() {onFavoriteClick(joke.id);}, joke: joke, isFavorite: joke.id == favoriteId);
      }
    );

  }
}  

class JokeCard extends StatelessWidget {
  final VoidCallback onFavoriteClick;
  final Joke joke;
  final bool isFavorite;

  const JokeCard({required this.onFavoriteClick, required this.joke, required this.isFavorite, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(width: .5, color: Colors.grey),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  flex: 7,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        joke.title,
                        style: TextStyle(
                            color: appColor, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 10.0),
                      Text(joke.description)
                    ],
                  ),
                ),
                IconButton(
                    onPressed: onFavoriteClick,
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.grey,
                    ))
              ],
            ),
          );
  }
}
