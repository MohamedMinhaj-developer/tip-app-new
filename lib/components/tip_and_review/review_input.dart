import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

import '../../config/themes/colors.dart';
import '../common/core/inputs/custom_input.dart';

class ReviewInput extends StatelessWidget {
  const ReviewInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TipBloc, TipState>(
      buildWhen: (previous, current) =>
          previous.reviewController != current.reviewController ||
          previous.reviewImageUrl != current.reviewImageUrl,
      builder: (context, tipState) {
        bool isImageSelected = tipState.reviewImageUrl != null &&
            tipState.reviewImageUrl!.isNotEmpty;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.feedback,
              style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: AppColors.primary),
            ),
            const SizedBox(height: 10),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomInput(
                  controller: tipState.reviewController,
                  hint: AppLocalizations.of(context)!.typeHere,
                  readOnly: false,
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  maxLength: 250,
                  minLines: 1,
                  maxLines: 7,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.zero,
                      child: IconButton(
                        icon: Transform.rotate(
                            angle: 45 * (3.141592653589793 / 180),
                            child: const Icon(Icons.attach_file,
                                color: AppColors.grayMedium)),
                        onPressed: () async {
                          await _showImageSourceDialog(context);
                        },
                      ),
                    ),
                    // const SizedBox(width: 5),
                    Padding(
                      padding: EdgeInsets.zero,
                      child: GestureDetector(
                        onTap: () async {
                          await _showImageSourceDialog(context);
                        },
                        child: Text(
                          AppLocalizations.of(context)!.attachment,
                          style:
                              Theme.of(context).textTheme.bodySmall!.copyWith(
                                    color: AppColors.grayMedium,
                                  ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (tipState.reviewImageUrl != null &&
                tipState.reviewImageUrl!.isNotEmpty)
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Stack(
                    children: [
                      if (tipState.reviewImageUrl != null &&
                          tipState.reviewImageUrl!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.0),
                            child: Image.network(
                              tipState.reviewImageUrl!,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.grayLight,
                          ),
                          child: IconButton(
                            iconSize: 16,
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.close, color: Colors.black),
                            onPressed: () {
                              context.read<TipBloc>().add(RemoveReviewImage());
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }

  // Function to show the image source dialog
  Future<void> _showImageSourceDialog(BuildContext context) async {
    File? selectedImage;
    ValueNotifier<double> uploadProgress = ValueNotifier(0);
    bool _isUploading = false;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 30),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (selectedImage == null) ...[
                          GestureDetector(
                            onTap: () async {
                              final File? image =
                                  await pickImage(ImageSource.gallery);
                              if (image != null) {
                                setState(() {
                                  selectedImage = image;
                                });
                              }
                            },
                            child: _buildUploadContainer('Upload an image',
                                'assets/images/svg/upload_image.svg'),
                          ),
                          const SizedBox(height: 15),
                          GestureDetector(
                            onTap: () async {
                              final File? image =
                                  await pickImage(ImageSource.camera);
                              if (image != null) {
                                setState(() {
                                  selectedImage = image;
                                });
                              }
                            },
                            child: _buildTakePictureButton(),
                          ),
                        ] else ...[
                          Text(
                            selectedImage!.path.split('/').last,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w400),
                          ),
                          const SizedBox(height: 20),
                          if (_isUploading)
                            Column(
                              children: [
                                ValueListenableBuilder<double>(
                                  valueListenable: uploadProgress,
                                  builder: (context, progress, _) {
                                    return Column(
                                      children: [
                                        SizedBox(
                                          width: 250,
                                          height: 10,
                                          child: LinearProgressIndicator(
                                            value: progress,
                                            backgroundColor:
                                                AppColors.grayMedium,
                                            valueColor:
                                                const AlwaysStoppedAnimation<
                                                        Color>(
                                                    AppColors
                                                        .systemBlueColorForTipper),
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          '${(progress * 100).toInt()}%',
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          if (!_isUploading)
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _isUploading = true;
                                    });
                                    _simulateUpload(selectedImage!,
                                        uploadProgress, context);
                                  },
                                  child: _buildUploadButton(),
                                ),
                                const SizedBox(height: 10),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: _buildCancelButton(),
                                ),
                              ],
                            ),
                        ],
                      ],
                    ),
                  ),
                  Positioned(
                    top: -60,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.systemWhite,
                          borderRadius: BorderRadius.circular(60),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: -60,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/images/svg/upload1.svg',
                        width: 84,
                        height: 84,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

// Helper function to simulate upload
  void _simulateUpload(File image, ValueNotifier<double> progressNotifier,
      BuildContext context) {
    const int totalSteps = 100;
    const Duration stepDuration = Duration(milliseconds: 50);
    int currentStep = 0;

    Timer.periodic(stepDuration, (timer) {
      currentStep++;
      progressNotifier.value = currentStep / totalSteps;

      if (currentStep >= totalSteps) {
        timer.cancel();
        context.read<TipBloc>().add(UploadReviewImage(image));
        Navigator.of(context).pop(); // Close dialog
      }
    });
  }

// Helper widgets
  Widget _buildUploadContainer(String text, String assetPath) {
    return Container(
      width: 248,
      height: 117,
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 24),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary, width: 1),
        color: AppColors.systemWhite,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SvgPicture.asset(assetPath, width: 46, height: 46),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.systemBlueColorForTipper,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTakePictureButton() {
    return Container(
      width: 250,
      height: 36,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary, width: 1),
        borderRadius: BorderRadius.circular(8),
        color: AppColors.systemBlueColorForTipper,
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Take a picture',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.systemWhite,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadButton() {
    return Container(
      width: 250,
      height: 36,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary, width: 1),
        borderRadius: BorderRadius.circular(8),
        color: AppColors.systemBlueColorForTipper,
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Upload',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.systemWhite,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCancelButton() {
    return Container(
      width: 250,
      height: 36,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.systemBlueColorForTipper, width: 1),
        borderRadius: BorderRadius.circular(8),
        color: AppColors.systemWhite,
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Cancel',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.systemBlueColorForTipper,
            ),
          ),
        ],
      ),
    );
  }

  Future<File?> pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }
}



// AppLocalizations.of(context)!.feedback,