// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning, todo
// Offsets for "provider_dependencies":
// 38: // ignore: riverpod_lint/provider_dependencies
// 39: «class Unused extends StatefulWidget {
// 40:   const Unused({super.key});
//
// 42:   @override
// 43:   State<Unused> createState() => _UnusedState();
// 44: }»
// ```
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:riverpod_annotation/experimental/scope.dart';
// -
// - import '../../test_annotation.dart';
// - import 'another.dart';
// -
// - // === Only the first @Dependencies is read ===
// -
// - @Dependencies([anotherScoped])
// - // ignore: riverpod_lint/provider_dependencies
// - @Dependencies([anotherScoped, anotherNonEmptyScoped])
// - void duplicate(WidgetRef ref) => ref.watch(anotherScopedProvider);
// -
// - // === @Dependencies on a State that has a widget ===
// -
// - @Dependencies([anotherScoped])
// - class Used extends ConsumerStatefulWidget {
// -   const Used({super.key});
// -
// -   @override
// -   ConsumerState<Used> createState() => _UsedState();
// - }
// -
// - @Dependencies([anotherScoped])
// - class _UsedState extends ConsumerState<Used> {
// -   @override
// -   Widget build(BuildContext context) {
// -     ref.watch(anotherScopedProvider);
// -     return const SizedBox();
// -   }
// - }
// -
// - // The widget makes the State, so it needs what the State lists.
// - // ignore: riverpod_lint/provider_dependencies
// + import 'package:riverpod_annotation/riverpod_annotation.dart';
// +
// + import '../../test_annotation.dart';
// + import 'another.dart';
// +
// + // === Only the first @Dependencies is read ===
// +
// + @Dependencies([anotherScoped])
// + // ignore: riverpod_lint/provider_dependencies
// + @Dependencies([anotherScoped, anotherNonEmptyScoped])
// + void duplicate(WidgetRef ref) => ref.watch(anotherScopedProvider);
// +
// + // === @Dependencies on a State that has a widget ===
// +
// + @Dependencies([anotherScoped])
// + class Used extends ConsumerStatefulWidget {
// +   const Used({super.key});
// +
// +   @override
// +   ConsumerState<Used> createState() => _UsedState();
// + }
// +
// + @Dependencies([anotherScoped])
// + class _UsedState extends ConsumerState<Used> {
// +   @override
// +   Widget build(BuildContext context) {
// +     ref.watch(anotherScopedProvider);
// +     return const SizedBox();
// +   }
// + }
// +
// + // The widget makes the State, so it needs what the State lists.
// + // ignore: riverpod_lint/provider_dependencies
// + @Dependencies([anotherScoped])
// class Unused extends StatefulWidget {
//   const Unused({super.key});
// ```
@TestFor.provider_dependencies
library;

import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/experimental/scope.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../test_annotation.dart';
import 'another.dart';

// === Only the first @Dependencies is read ===

@Dependencies([anotherScoped])
// ignore: riverpod_lint/provider_dependencies
@Dependencies([anotherScoped, anotherNonEmptyScoped])
void duplicate(WidgetRef ref) => ref.watch(anotherScopedProvider);

// === @Dependencies on a State that has a widget ===

@Dependencies([anotherScoped])
class Used extends ConsumerStatefulWidget {
  const Used({super.key});

  @override
  ConsumerState<Used> createState() => _UsedState();
}

@Dependencies([anotherScoped])
class _UsedState extends ConsumerState<Used> {
  @override
  Widget build(BuildContext context) {
    ref.watch(anotherScopedProvider);
    return const SizedBox();
  }
}

// The widget makes the State, so it needs what the State lists.
// ignore: riverpod_lint/provider_dependencies
@Dependencies([anotherScoped])
class Unused extends StatefulWidget {
  const Unused({super.key});

  @override
  State<Unused> createState() => _UnusedState();
}

// ignore: riverpod_lint/provider_dependencies
@Dependencies([anotherScoped])
class _UnusedState extends State<Unused> {
  @override
  Widget build(BuildContext context) => const SizedBox();
}
