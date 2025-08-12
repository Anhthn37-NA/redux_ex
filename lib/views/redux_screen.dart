import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';
import 'package:redux_ex/main.dart';

class ReduxScreen extends StatelessWidget {
  final Store<int>? store;
  const ReduxScreen({super.key,this.store});

  @override
  Widget build(BuildContext context) {
    return StoreProvider<int>(
      store: store!,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Redux Demo"),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            children: [
              const Text("Giá trị nguyên trên Store"),
              StoreConnector<int,String>(
                builder: (context,number)
                {
                  return Text(
                      number,
                      style: TextStyle(fontWeight: FontWeight.bold)
                  );
                },
                converter: (store) => store.state.toString(),
              )
            ],
          ),

        ),
        floatingActionButton: StoreConnector<int,VoidCallback>(
          converter: (store){
            return ()=> store.dispatch(ReduxActions.Increment);
          },
          builder: (context,callback) {
            return FloatingActionButton(
              onPressed: callback,
              child: Icon(Icons.add),
            );
          }
      )
      )
    );
  }
}
