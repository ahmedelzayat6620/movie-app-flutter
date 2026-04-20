import 'package:flutter_bloc/flutter_bloc.dart';

part 'release_state.dart';

class ReleaseCubit extends Cubit<ReleaseState> {
  ReleaseCubit() : super(ReleaseInitial());
}
