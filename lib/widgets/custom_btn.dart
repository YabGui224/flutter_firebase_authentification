import 'package:flutter/material.dart';

TextButton customBtn({required String title, required Function() onTap}) {
  return TextButton(
    onPressed: onTap, // ou remplace par une fonction pour l’activer
    style: TextButton.styleFrom(
      minimumSize: Size(300, 40),
      foregroundColor: Colors.blue,     // couleur du texte et de l’icône
      backgroundColor: Colors.blue, // couleur d’arrière-plan
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      elevation: 2,
    ),
    child: Text(
      title,
      style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.white
      ),
    ),
  );
}