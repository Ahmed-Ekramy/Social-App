abstract class ProfileStates {}

class ProfileInitialState extends ProfileStates {}

class ProfileLogoutLoadingState extends ProfileStates {}

class ProfileLogoutSuccessState extends ProfileStates {}

class ProfileLogoutErrorState extends ProfileStates {
  final String message;
  ProfileLogoutErrorState(this.message);
}
