import 'package:equatable/equatable.dart';

class SystemState extends Equatable {
  final String message;
  const SystemState({this.message = ''});


  SystemState copyWith({String? message}) => SystemState(message: message ?? this.message);


  @override
  List<Object?> get props => [message];
}