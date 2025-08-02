import 'package:cofee_explorer/widgets/header_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Column(
        children: [
          HeaderContainer(
              userName: 'John Doe',
              searchController: _searchController,
              onProfileTap: () => print('Profile tapped'),
              onMenuTap: () => print('Menu tapped'),
              onFilterTap: () => print('Filter tapped'),
              onSearchChanged: (value) => print('Search: $value'),
            ),


          Expanded(
            child: Container(
              //height: MediaQuery.of(context).size.height*0.75,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25)
                )
              ),
            
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical:8),
                    child: Container(
                      height: 120,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Theme.of(context).colorScheme.secondary
                      ),

                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                color: Colors.yellow.shade100
                            
                              ),
                              child: Lottie.asset("assets/Coffee Beans.json",height: 80),

                              


                            
                            ),

                            
                          ),

                          Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.coffee,size: 15,),
                                  
                                ],
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                
              },),
            ),
          ),
        ],
      ),
    );
  }
}