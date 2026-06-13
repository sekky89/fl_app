// import 'package:amp_sync_flutter/models/Todo.dart';
// import 'package:amplify_api/amplify_api.dart';
// import 'package:amplify_flutter/amplify_flutter.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class TodoScreen extends ConsumerStatefulWidget {
//   const TodoScreen({super.key});

//   @override
//   _TodoScreenState createState() => _TodoScreenState();
// }

// class _TodoScreenState extends ConsumerState<TodoScreen> {
//   // List<Todo> _todos = [];

//   @override
//   void initState() {
//     super.initState();
//     _refreshTodos();
//   }

//   Future<void> _refreshTodos() async {
//     try {
//       final request = ModelQueries.list(Todo.classType);
//       final response = await Amplify.API.query(request: request).response;

//       final todos = response.data?.items;
//       if (response.hasErrors) {
//         safePrint('errors: ${response.errors}');
//         return;
//       }
//       setState(() {
//         _todos = todos!.whereType<Todo>().toList();
//       });
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       floatingActionButton: FloatingActionButton.extended(
//         label: const Text('Add random todo'),
//         onPressed: () async {
//           final newTodo = Todo(
//             id: uuid(),
//             content: "Random Todo ${DateTime.now().toIso8601String()}",
//             isDone: false,
//           );
//           final request = ModelMutations.create(newTodo);
//           final response = await Amplify.API.mutate(request: request).response;
//           if (response.hasErrors) {
//             safePrint('Creating todo failed.');
//           } else {
//             safePrint('Creating todo succeeded.');
//           }
//           _refreshTodos();
//         },
//       ),
//       body: _todos.isEmpty == true
//           ? const Center(
//               child: Text(
//                 "This list is empty. \nAdd some items by clicking the floating action button.",
//                 textAlign: TextAlign.center,
//               ),
//             )
//           : ListView.builder(
//               itemCount: _todos.length,
//               itemBuilder: (context, index) {
//                 final todo = _todos[index];
//                 return Dismissible(
//                   key: UniqueKey(),
//                   confirmDismiss: (direction) async {
//                     return false;
//                   },
//                   child: CheckboxListTile.adaptive(
//                     value: todo.isDone,
//                     title: Text(todo.content!),
//                     onChanged: (isChecked) async {},
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Todo Screen')));
  }
}
