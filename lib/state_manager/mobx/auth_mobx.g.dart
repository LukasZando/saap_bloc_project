// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_mobx.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$MobXStore on MobXStoreBase, Store {
  late final _$stateAtom = Atom(name: 'MobXStoreBase.state', context: context);

  @override
  AuthState get state {
    _$stateAtom.reportRead();
    return super.state;
  }

  @override
  set state(AuthState value) {
    _$stateAtom.reportWrite(value, super.state, () {
      super.state = value;
    });
  }

  late final _$loginAsyncAction = AsyncAction(
    'MobXStoreBase.login',
    context: context,
  );

  @override
  Future<void> login() {
    return _$loginAsyncAction.run(() => super.login());
  }

  late final _$MobXStoreBaseActionController = ActionController(
    name: 'MobXStoreBase',
    context: context,
  );

  @override
  void setEmail(String v) {
    final _$actionInfo = _$MobXStoreBaseActionController.startAction(
      name: 'MobXStoreBase.setEmail',
    );
    try {
      return super.setEmail(v);
    } finally {
      _$MobXStoreBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setPassword(String v) {
    final _$actionInfo = _$MobXStoreBaseActionController.startAction(
      name: 'MobXStoreBase.setPassword',
    );
    try {
      return super.setPassword(v);
    } finally {
      _$MobXStoreBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void logout() {
    final _$actionInfo = _$MobXStoreBaseActionController.startAction(
      name: 'MobXStoreBase.logout',
    );
    try {
      return super.logout();
    } finally {
      _$MobXStoreBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
state: ${state}
    ''';
  }
}
