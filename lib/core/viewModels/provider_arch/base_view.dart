import 'package:beauty_connect_vendor/core/viewModels/provider_arch/app_state.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/locator.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BaseViewModel<T extends BaseModel> extends StatefulWidget {
  final Widget Function(BuildContext, T model, Widget? child) builder;
  final Function(T)? onModelReady;
  final BaseModel Function()? viewModelBuilder;
  final Widget? staticChild;
  final bool? disposeModel;
  const BaseViewModel(
      {super.key,
      required this.builder,
      this.onModelReady,
      this.staticChild,
      this.disposeModel,
      this.viewModelBuilder});

  @override
  State<BaseViewModel<T>> createState() => _BaseViewModelState<T>();
}

class _BaseViewModelState<T extends BaseModel> extends State<BaseViewModel<T>> {
  T model = locator<T>();
  @override
  void initState() {
    if (widget.onModelReady != null) {
      print('debug');
      print(model);

      widget.onModelReady!(model);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<T>.value(
      value: model,
      child: Consumer<T>(
        builder: widget.builder,
      ),
    );
  }
}













// class BaseView<T extends BaseModel> extends StatefulWidget {
//   final Widget Function(BuildContext, T model, Widget? child) builder;
//   final Function(T)? onModelReady;
//   final BaseModel Function()? viewModelBuilder;
//   const BaseView({
//     required this.builder,
//     this.onModelReady,
//     this.viewModelBuilder,
//     Key? key,
//   }) : super(key: key);

//     @override
//     State<BaseView<T>> createState() => _BaseViewState<T>();
// }

// class _BaseViewState<T extends BaseModel> extends State<BaseView<T>> {
//   T model = locator<T>();
//   @override
//   void initState() {
//     if (widget.onModelReady != null) {
//       widget.onModelReady!(model);
//     }
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider<T>(
//       create: (context) => model,
//       child: Consumer<T>(builder: widget.builder),
//     );
//   }

//   // @override
//   // void dispose() {
//   //   super.dispose();
//   // }
// }
