import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/services/tip/tip.service.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

class ReviewWidget extends StatefulWidget {
  final Tip tip;

  const ReviewWidget({super.key, required this.tip});

  @override
  State<ReviewWidget> createState() => _ReviewWidgetState();
}

class _ReviewWidgetState extends State<ReviewWidget> {
  bool _isReplyVisible = false;
  final TextEditingController _replyController = TextEditingController();
  final int _maxReplyLength = 250;
  bool _isReviewExpanded = false; // To manage See More functionality

  @override
  void dispose() {
    _replyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        width: 328,
        decoration: BoxDecoration(
          color: AppColors.systemWhite,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 8.0,
            horizontal: 10.0,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 45,
                width: 45,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.systemRedColorForSP,
                      width: 2.0,
                    ),
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25.0),
                    child: CustomNetworkImage(
                      url: widget.tip.tipper!.profilePictureURL,
                      placeholder: Image.asset('assets/images/profile.png'),
                      size: 45,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.tip.tipper!.fullName(),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        RatingStars(
                          value: widget.tip.rating.toDouble(),
                          starSize: 15,
                          starSpacing: 5,
                          valueLabelVisibility: false,
                          starOffColor: AppColors.grayLight.withOpacity(0.25),
                          starColor: Colors.amber,
                        ),
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _isReviewExpanded = !_isReviewExpanded;
                              });
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.tip.review.isEmpty
                                      ? '-'
                                      : (_isReviewExpanded
                                          ? widget.tip.review
                                          : (widget.tip.review.length > 50
                                              ? '${widget.tip.review.substring(0, 50)}...' // Show first 100 chars for truncated text
                                              : widget.tip.review)),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.grayDark,
                                      ),
                                ),
                                if (widget.tip.review.length > 100)
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _isReviewExpanded = !_isReviewExpanded;
                                      });
                                    },
                                    child: Text(
                                      _isReviewExpanded
                                          ? AppLocalizations.of(context)!
                                              .seeLess
                                          : AppLocalizations.of(context)!
                                              .seeMore,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall!
                                          .copyWith(
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.systemRedcolor,
                                          ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10.0),

                        widget.tip.reviewImageUrl != null &&
                                widget.tip.reviewImageUrl!.isNotEmpty
                            ? SizedBox(
                                height: 49,
                                width: 49,
                                child: CustomNetworkImage(
                                  url: widget.tip.reviewImageUrl!,
                                  size: 45,
                                ),
                              )
                            : const SizedBox
                                .shrink(), // This will hide the SizedBox when the condition is false.
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Baseline(
                          baseline: 8.0, // Adjust this to position the icon
                          baselineType: TextBaseline.alphabetic,
                          child: SvgPicture.asset(
                            'assets/images/svg/add-reply-vector.svg',
                            colorFilter: const ColorFilter.mode(
                                AppColors.systemRedcolor, BlendMode.srcIn),
                            fit: BoxFit.contain,
                            width: 8.0, // Adjust size as needed
                            height: 14.0, // Adjust size as needed
                          ),
                        ),
                        const SizedBox(width: 4.0),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _isReplyVisible = !_isReplyVisible;
                            });
                          },
                          child: Text(
                              _isReplyVisible
                                  ? AppLocalizations.of(context)!.hide
                                  : (widget.tip.comment.isNotEmpty)
                                      ? AppLocalizations.of(context)!.viewReply
                                      : AppLocalizations.of(context)!.reply,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.systemRedcolor,
                                  )),
                        ),
                      ],
                    ),
                    if (_isReplyVisible && widget.tip.comment.isEmpty) ...[
                      const SizedBox(height: 8.0),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 40,
                                  child: TextField(
                                    controller: _replyController,
                                    cursorColor: Colors.black,
                                    maxLength:
                                        _maxReplyLength, // Set max length directly
                                    decoration: InputDecoration(
                                      hintText: AppLocalizations.of(context)!
                                          .typeYourReplyHere,
                                      hintStyle: const TextStyle(
                                        color: AppColors.grayLight,
                                        fontSize: 12.0,
                                      ),
                                      filled: false,
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        borderSide: const BorderSide(
                                            color: AppColors.systemRedcolor),
                                      ),
                                      counterText:
                                          "", // Removes default counter to use custom UI
                                    ),
                                    onChanged: (text) {
                                      setState(() {
                                        // Update the UI on text change
                                        if (text.length > _maxReplyLength) {
                                          _replyController.text = text
                                              .substring(0, _maxReplyLength);
                                          _replyController.selection =
                                              TextSelection.fromPosition(
                                            TextPosition(
                                                offset: _replyController
                                                    .text.length),
                                          );
                                        }
                                      });
                                    },
                                  ),
                                ),
                                // Character count display
                                Padding(
                                  padding: const EdgeInsets.only(top: 4.0),
                                  child: Text(
                                    '${_replyController.text.length} / $_maxReplyLength',
                                    style: TextStyle(
                                      fontSize: 12.0,
                                      color: _replyController.text.length >
                                              _maxReplyLength
                                          ? Colors.red
                                          : Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4.0),
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: 18.0,
                            ),
                            child: IconButton(
                              icon: SvgPicture.asset(
                                'assets/images/svg/reply.svg',
                                fit: BoxFit.contain,
                                width: 30.0,
                                height: 30.0,
                              ),
                              color: Colors.black,
                              onPressed: () async {
                                String reply = _replyController.text.trim();
                                if (reply.isNotEmpty) {
                                  final response = await TipService.addComment(
                                      widget.tip.id, reply);
                                  if (response != null && context.mounted) {
                                    setState(() => _isReplyVisible = false);
                                    Toast.success(AppLocalizations.of(context)!
                                        .sentReply);
                                    _replyController.clear();
                                    context
                                        .read<TipBloc>()
                                        .state
                                        .serviceProviderTipPagingController
                                        .refresh();
                                  }
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (_isReplyVisible && (widget.tip.comment.isNotEmpty))
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: Text(
                          widget.tip.comment,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMediumQuaternary
                              .copyWith(fontWeight: FontWeight.w900),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
