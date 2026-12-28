// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning, todo
// Offsets for "provider_dependencies":
// 85:   // ignore: riverpod_lint/provider_dependencies
// 86:   @Dependencies(«[]»)
// 87:   static void register(WidgetRef ref) => ref.watch(anotherScopedProvider);
// ```
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:riverpod_annotation/experimental/scope.dart';
// -
// - import '../../test_annotation.dart';
// - import 'another.dart';
// -
// - @Dependencies([anotherScoped])
// - class Uses {
// -   final int field = 0;
// -
// -   int get getter => 0;
// -
// -   void method(WidgetRef ref) => ref.watch(anotherScopedProvider);
// -
// -   static void staticMethod() {}
// - }
// -
// - // === A type runs no code, so it is not a use ===
// -
// - bool isCheck(Object value) => value is Uses;
// -
// - Uses? asCast(Object value) => value as Uses?;
// -
// - void parameter(Uses uses, List<Uses> list) {}
// -
// - Type typeLiteral() => Uses;
// -
// - class Implements implements Uses {
// -   @override
// -   int get field => 0;
// -
// -   @override
// -   int get getter => 0;
// -
// -   @override
// -   void method(WidgetRef ref) {}
// - }
// -
// - // Reading a field does not run code of the class
// - int readsField(Uses uses) => uses.field;
// -
// - // === Running the code of the class is a use ===
// -
// - // ignore: riverpod_lint/provider_dependencies
// - Object constructs() => Uses();
// -
// - // ignore: riverpod_lint/provider_dependencies
// - Object tearsOffConstructor() => Uses.new;
// -
// - // ignore: riverpod_lint/provider_dependencies
// - void callsMethod(Uses uses, WidgetRef ref) => uses.method(ref);
// -
// - // ignore: riverpod_lint/provider_dependencies
// - int readsGetter(Uses uses) => uses.getter;
// -
// - // ignore: riverpod_lint/provider_dependencies
// - void callsStaticMethod() => Uses.staticMethod();
// -
// - // ignore: riverpod_lint/provider_dependencies
// - class Extends extends Uses {}
// -
// - // === A static member with @Dependencies does not need them on its class ===
// -
// - class StaticMember {
// -   @Dependencies([anotherScoped])
// -   static void register(WidgetRef ref) => ref.watch(anotherScopedProvider);
// -
// -   void other() {}
// - }
// -
// - bool isStaticMember(Object value) => value is StaticMember;
// -
// - Object constructsStaticMember() => StaticMember();
// -
// - void callsOther(StaticMember value) => value.other();
// -
// - // ignore: riverpod_lint/provider_dependencies
// - void callsRegister(WidgetRef ref) => StaticMember.register(ref);
// -
// - // The static member is still checked
// - class StaticMemberMissing {
// -   // ignore: riverpod_lint/provider_dependencies
// -   @Dependencies([])
// + import 'package:riverpod_annotation/riverpod_annotation.dart';
// +
// + import '../../test_annotation.dart';
// + import 'another.dart';
// +
// + @Dependencies([anotherScoped])
// + class Uses {
// +   final int field = 0;
// +
// +   int get getter => 0;
// +
// +   void method(WidgetRef ref) => ref.watch(anotherScopedProvider);
// +
// +   static void staticMethod() {}
// + }
// +
// + // === A type runs no code, so it is not a use ===
// +
// + bool isCheck(Object value) => value is Uses;
// +
// + Uses? asCast(Object value) => value as Uses?;
// +
// + void parameter(Uses uses, List<Uses> list) {}
// +
// + Type typeLiteral() => Uses;
// +
// + class Implements implements Uses {
// +   @override
// +   int get field => 0;
// +
// +   @override
// +   int get getter => 0;
// +
// +   @override
// +   void method(WidgetRef ref) {}
// + }
// +
// + // Reading a field does not run code of the class
// + int readsField(Uses uses) => uses.field;
// +
// + // === Running the code of the class is a use ===
// +
// + // ignore: riverpod_lint/provider_dependencies
// + Object constructs() => Uses();
// +
// + // ignore: riverpod_lint/provider_dependencies
// + Object tearsOffConstructor() => Uses.new;
// +
// + // ignore: riverpod_lint/provider_dependencies
// + void callsMethod(Uses uses, WidgetRef ref) => uses.method(ref);
// +
// + // ignore: riverpod_lint/provider_dependencies
// + int readsGetter(Uses uses) => uses.getter;
// +
// + // ignore: riverpod_lint/provider_dependencies
// + void callsStaticMethod() => Uses.staticMethod();
// +
// + // ignore: riverpod_lint/provider_dependencies
// + class Extends extends Uses {}
// +
// + // === A static member with @Dependencies does not need them on its class ===
// +
// + class StaticMember {
// +   @Dependencies([anotherScoped])
// +   static void register(WidgetRef ref) => ref.watch(anotherScopedProvider);
// +
// +   void other() {}
// + }
// +
// + bool isStaticMember(Object value) => value is StaticMember;
// +
// + Object constructsStaticMember() => StaticMember();
// +
// + void callsOther(StaticMember value) => value.other();
// +
// + // ignore: riverpod_lint/provider_dependencies
// + void callsRegister(WidgetRef ref) => StaticMember.register(ref);
// +
// + // The static member is still checked
// + class StaticMemberMissing {
// +   // ignore: riverpod_lint/provider_dependencies
// +   @Dependencies([anotherScoped])
//   static void register(WidgetRef ref) => ref.watch(anotherScopedProvider);
// }
// ```
@TestFor.provider_dependencies
library;

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/experimental/scope.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../test_annotation.dart';
import 'another.dart';

@Dependencies([anotherScoped])
class Uses {
  final int field = 0;

  int get getter => 0;

  void method(WidgetRef ref) => ref.watch(anotherScopedProvider);

  static void staticMethod() {}
}

// === A type runs no code, so it is not a use ===

bool isCheck(Object value) => value is Uses;

Uses? asCast(Object value) => value as Uses?;

void parameter(Uses uses, List<Uses> list) {}

Type typeLiteral() => Uses;

class Implements implements Uses {
  @override
  int get field => 0;

  @override
  int get getter => 0;

  @override
  void method(WidgetRef ref) {}
}

// Reading a field does not run code of the class
int readsField(Uses uses) => uses.field;

// === Running the code of the class is a use ===

// ignore: riverpod_lint/provider_dependencies
Object constructs() => Uses();

// ignore: riverpod_lint/provider_dependencies
Object tearsOffConstructor() => Uses.new;

// ignore: riverpod_lint/provider_dependencies
void callsMethod(Uses uses, WidgetRef ref) => uses.method(ref);

// ignore: riverpod_lint/provider_dependencies
int readsGetter(Uses uses) => uses.getter;

// ignore: riverpod_lint/provider_dependencies
void callsStaticMethod() => Uses.staticMethod();

// ignore: riverpod_lint/provider_dependencies
class Extends extends Uses {}

// === A static member with @Dependencies does not need them on its class ===

class StaticMember {
  @Dependencies([anotherScoped])
  static void register(WidgetRef ref) => ref.watch(anotherScopedProvider);

  void other() {}
}

bool isStaticMember(Object value) => value is StaticMember;

Object constructsStaticMember() => StaticMember();

void callsOther(StaticMember value) => value.other();

// ignore: riverpod_lint/provider_dependencies
void callsRegister(WidgetRef ref) => StaticMember.register(ref);

// The static member is still checked
class StaticMemberMissing {
  // ignore: riverpod_lint/provider_dependencies
  @Dependencies([anotherScoped])
  static void register(WidgetRef ref) => ref.watch(anotherScopedProvider);
}

// A class that calls its own member in a local function
@Dependencies([anotherScoped])
class CallsOwnMember {
  int get getter => 0;

  void method(WidgetRef ref) {
    ref.watch(anotherScopedProvider);

    int local() => getter;

    local();
  }
}
