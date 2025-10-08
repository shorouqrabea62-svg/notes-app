import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_project/core/utils/colors_manager.dart';
import 'package:firebase_project/data/note_model/note_model.dart';
import 'package:firebase_project/logic/create_note/cubit.dart';
import 'package:firebase_project/logic/create_note/state.dart';
import 'package:firebase_project/presentation/screens/home_screen.dart';
import 'package:firebase_project/presentation/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NoteScreen extends StatelessWidget {
  NoteScreen({super.key});
  TextEditingController headlineController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateNoteCubit(),
      child: BlocConsumer<CreateNoteCubit, CreateNoteStates>(
        listener: (context, state) {
          if (state is CreateNoteSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Successfully"),
                backgroundColor: ColorsManager.primary,
              ),
            );
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
              (route) => false,
            );
          } else if (state is CreateNoteErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: ColorsManager.primary,
              ),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Scaffold(
              body: Padding(
                padding: const EdgeInsets.only(top: 20, right: 50, left: 50),
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 20,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Create New Note".tr(),
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text("Head line".tr(), style: TextStyle(fontSize: 20)),
                      TextFormField(
                        controller: headlineController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey.shade200,
                          hintText: "Enter Note Address".tr(),
                          hintStyle: TextStyle(color: Colors.grey),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                        ),
                      ),
                      Text("Description".tr(), style: TextStyle(fontSize: 20)),
                      TextFormField(
                        controller: descriptionController,
                        textAlignVertical: TextAlignVertical(y: -1),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey.shade200,
                          contentPadding: EdgeInsets.only(
                            bottom: 200,
                            left: 20,
                            top: 10,
                          ),
                          hintText: "Enter Your Description".tr(),
                          hintStyle: TextStyle(color: Colors.grey),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                        ),
                      ),
                      (context.read<CreateNoteCubit>().selectedimage != null)
                          ? Image.file(
                              File(
                                context
                                    .read<CreateNoteCubit>()
                                    .selectedimage!
                                    .path,
                              ),
                            )
                          : SizedBox(),

                      AppButton(
                        function: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context2) {
                              return AlertDialog(
                                content: SizedBox(
                                  height: 130,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      AppButton(
                                        function: () {
                                          context
                                              .read<CreateNoteCubit>()
                                              .cameraImage();
                                          Navigator.pop(context);
                                        },
                                        text: "Camera".tr(),
                                      ),
                                      Spacer(),
                                      AppButton(
                                        function: () {
                                          context
                                              .read<CreateNoteCubit>()
                                              .galleryImage();
                                          Navigator.pop(context);
                                        },
                                        text: "Gallery".tr(),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        text: "Select Media".tr(),
                      ),
                      AppButton(
                        function: () async {
                          if (context.read<CreateNoteCubit>().selectedimage !=
                              null) {
                            final downloadUrl = await context
                                .read<CreateNoteCubit>()
                                .uploadMedia(
                                  File(
                                    context
                                        .read<CreateNoteCubit>()
                                        .selectedimage!
                                        .path,
                                  ),
                                );
                            context.read<CreateNoteCubit>().createNote(
                              NoteModel(
                                headline: headlineController.text,
                                description: descriptionController.text,
                                createdAt: DateTime.now(),
                                mediaUrl: downloadUrl,
                              ),
                            );
                          } else {
                            context.read<CreateNoteCubit>().createNote(
                              NoteModel(
                                headline: headlineController.text,
                                description: descriptionController.text,
                                createdAt: DateTime.now(),
                              ),
                            );
                          }
                        },
                        text: "Create".tr(),
                        loadingState: state is CreateNoteLoadingState,
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
