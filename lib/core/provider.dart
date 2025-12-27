import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:latres/controller/data_controller.dart';
import 'package:latres/controller/bookmark_controller.dart';
import 'package:latres/service/wrapper.dart';

List<SingleChildWidget> get appProviders => [
  Provider(create: (_) => Wrapper()),

  Provider(create: (context) => DataController(context.read<Wrapper>())),

  ChangeNotifierProvider(create: (context) => DataView(context.read<DataController>())),
  ChangeNotifierProvider(create: (_) => BookmarkView())
];
