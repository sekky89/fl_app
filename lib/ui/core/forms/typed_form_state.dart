/// Common state contract for forms whose business state is owned by a
/// generated Riverpod ViewModel.
abstract interface class TypedFormState {
  bool get isDirty;
  bool get isValid;
  bool get isSubmitting;
}

/// Common field contract. Error codes remain typed until the View maps them to
/// the current locale's message.
abstract interface class TypedFormFieldState<Value, ErrorCode> {
  Value get value;
  ErrorCode? get errorCode;
  bool get isDirty;
}
