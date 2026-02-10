import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:travilo_project/Addtravel_moment.dart';

import 'package:travilo_project/map_Pscreen.dart';
import 'package:travilo_project/user_profilScreen.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  final List<Widget> pages = [
    HomeFeed(), 
    AddTripMoment(),
    FlutterMapExample(),
    ProfilPage(),
  ];
  final List<String> titles = [
    "TRAVILO",
    "Add Moment",
    "Map",
    "My Profile",
  ];

  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         automaticallyImplyLeading:currentIndex != 0,
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
         leading: currentIndex != 0
      ? IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              currentIndex = 0; 
            });
          },
        )
      : null,

        title: currentIndex == 0
            ? RichText(
                text: const TextSpan(
                  text: "TRAV",
                  style: TextStyle(
                    fontSize: 33,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  children: [
                    TextSpan(
                      text: "ILO",
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Colors.amberAccent,
                      ),
                    ),
                  ],
                ),
              )
            : Text(
                titles[currentIndex],
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color:  Colors.white,
                ),
              ),
      ),
     
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.blueGrey,
        onTap: (index) {
          if (index == 0) {
            setState(() {
              currentIndex = 0;
            });
            return;
          }

          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add"),
          BottomNavigationBarItem(icon: Icon(Icons.place), label: "Map"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class HomeFeed extends StatefulWidget {
  const HomeFeed({super.key});

  @override
  State<HomeFeed> createState() => _HomeFeedState();
}

class _HomeFeedState extends State<HomeFeed> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("Travilo")
          .orderBy("createdAt", descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(child: Text("No Moments Yet"));
        }
        var posts = snapshot.data!.docs;
        return ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            var post = posts[index];
            return Card(
              margin: EdgeInsets.all(12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                      child: Image.file(
                        File(post["imagePath"]),
                        height: 250,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(
                        post["description"],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(height: 15),

                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(
                        "${post["place"]}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[10],
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(
                        "${post["date"]}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[10],
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        StreamBuilder<DocumentSnapshot>(
                          stream: FirebaseFirestore.instance
                              .collection("Travilo")
                              .doc(post.id)
                              .snapshots(),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData || snapshot.data == null) {
                              return const Icon(Icons.favorite_border);
                            }

                            final data =
                                snapshot.data!.data() as Map<String, dynamic>;

                            List likes = data.containsKey("likes")
                                ? data["likes"]
                                : [];
                            int likeCount = data.containsKey("likeCount")
                                ? data["likeCount"]
                                : 0;

                            String userId =
                                FirebaseAuth.instance.currentUser!.uid;
                            bool isLiked = likes.contains(userId);

                            return Row(
                              children: [
                                IconButton(
                                  icon: Icon(
                                    isLiked
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isLiked ? Colors.red : Colors.grey,
                                  ),
                                  onPressed: () async {
                                    final postRef = FirebaseFirestore.instance
                                        .collection("Travilo")
                                        .doc(post.id);

                                    if (isLiked) {
                                      await postRef.update({
                                        "likes": FieldValue.arrayRemove([
                                          userId,
                                        ]),
                                        "likeCount": FieldValue.increment(-1),
                                      });
                                    } else {
                                      await postRef.set({
                                        "likes": FieldValue.arrayUnion([
                                          userId,
                                        ]),
                                        "likeCount": FieldValue.increment(1),
                                      }, SetOptions(merge: true));
                                    }
                                  },
                                ),
                                Text(
                                  likeCount.toString(),
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
