import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_project/data/note_model/note_model.dart';
import 'package:firebase_project/logic/create_note/state.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;

class CreateNoteCubit extends Cubit<CreateNoteStates> {
  XFile? selectedimage;
  CreateNoteCubit() : super(CreateNoteInitialState());

  /// create note in firebasefire store
  Future createNote(NoteModel createNoteModel) async {
    emit(CreateNoteLoadingState());
    try {
      await FirebaseFirestore.instance
          .collection("Notes")
          .add(createNoteModel.toJson());
      emit(CreateNoteSuccessState());
    } catch (e) {
      emit(CreateNoteErrorState(errorMessage: e.toString()));
    }
  }

  /// function to capture photo by camera
  Future cameraImage() async {
    final ImagePicker picker = ImagePicker();
    selectedimage = await picker.pickImage(source: ImageSource.camera);
    if (selectedimage != null) {
      emit(CreateNoteInitialState());
    }
  }

  /// function to choose photo from gallery
  Future galleryImage() async {
    final ImagePicker picker = ImagePicker();
    selectedimage = await picker.pickImage(source: ImageSource.gallery);
    if (selectedimage != null) {
      emit(CreateNoteInitialState());
    }
  }

  /// function to upload media to firebase storage & return media URL
  Future<String?> uploadMedia(File file) async {
    try {
      String fileExtension = path.extension(file.path);  // .jpg .mp4
      final ref = FirebaseStorage.instance.ref().child(
        "firebase_media/${DateTime.now().millisecondsSinceEpoch}$fileExtension",
      );
      await ref.putFile(file);
      return await ref.getDownloadURL();
    } catch (e) {
      emit(CreateNoteErrorState(errorMessage: e.toString()));
    }
    return null;
  }
}
