import 'package:flutter/material.dart';
import 'package:gym_app/model/post.dart';
import 'package:gym_app/services/Remote_services.dart';

class api_homepage extends StatefulWidget {
  const api_homepage({super.key});

  @override
  State<api_homepage> createState() => _api_homepageState();
}

class _api_homepageState extends State<api_homepage> {
  List<Post>? posts;
  var isLoaded = false;

  void initState(){
    super.initState();
    // fetch data from API
    getdata();
  }

  getdata()async{
  posts = await RemoteServices().getPosts();
  if(posts!=null){
    setState(() {
      isLoaded = true;
    });
  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('HOMEPAGE',style: TextStyle(fontSize: 30),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Visibility(
        visible: isLoaded,
        child: ListView.builder(
          itemCount: posts?.length,
            itemBuilder: (context,index){
          return Container(
            child: Text(posts![index].title,style: TextStyle(fontSize: 20),
              maxLines: 1,
            ),
          );
        }
        ),
        replacement: Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
