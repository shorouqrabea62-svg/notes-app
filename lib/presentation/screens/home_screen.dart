import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/logic/get_notes/cubit.dart';
import 'package:firebase_project/logic/get_notes/state.dart';
import 'package:firebase_project/presentation/screens/create_note_screen.dart';
import 'package:firebase_project/presentation/screens/login.dart';
import 'package:firebase_project/presentation/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetNotesCubit()..getNotes(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 80, left: 16, right: 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  spacing: 20,
                  children: [
                    AppButton(
                      function: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => NoteScreen()),
                        );
                      },
                      text: "Add Note".tr(),
                      width: 130,
                    ),
                    AppButton(
                      function: () async {
                        await FirebaseAuth.instance.signOut();
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Login()),
                        );
                      },
                      text: "Log out".tr(),
                      width: 130,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),

              BlocBuilder<GetNotesCubit, GetNotesStates>(
                builder: (context, state) {
                  if (state is GetNotesLoadingState) {
                    return Lottie.asset(
                      "assets/animations/Loading animation blue.json",
                    );
                  } else if (state is GetNotesSuccessState) {
                    return Expanded(
                      child: ListView.builder(
                        itemCount: state.notes.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: EdgeInsets.only(top: 16),
                            color: Colors.grey.shade200,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 30,
                                vertical: 40,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    state.notes[index].headline,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  (state.notes[index].mediaUrl != null)
                                      ? Image.network(
                                          state.notes[index].mediaUrl!,
                                        )
                                      : SizedBox(),
                                  Row(
                                    children: [
                                      Text(
                                        state.notes[index].description,
                                        style: TextStyle(fontSize: 16),
                                      ),
                                      Spacer(),
                                      Text(
                                        (context.locale.languageCode == "en")
                                            ? "${state.notes[index].createdAt.hour}:${state.notes[index].createdAt.minute} ${state.notes[index].createdAt.hour >= 12 ? "pm".tr() : "am".tr()}"
                                            : "${context.read<GetNotesCubit>().convertToArabicNumbers((state.notes[index].createdAt.hour).toString())}:${context.read<GetNotesCubit>().convertToArabicNumbers((state.notes[index].createdAt.minute).toString())} ${state.notes[index].createdAt.hour >= 12 ? "pm".tr() : "am".tr()}",
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                  return SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
