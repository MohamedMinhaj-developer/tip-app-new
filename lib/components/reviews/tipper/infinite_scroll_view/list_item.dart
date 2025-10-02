import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/services/tip/model/tip.dart';

class ReviewWidget extends StatefulWidget {
  final Tip tip;

  const ReviewWidget({super.key, required this.tip});

  @override
  State<ReviewWidget> createState() => _ReviewWidgetState();
}

class _ReviewWidgetState extends State<ReviewWidget> {
  bool _isReplyVisible = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 45,
            width: 45,
            child: CustomNetworkImage(
              url: widget.tip.serviceProvider!.profilePictureURL,
              radius: BorderRadius.circular(25.0),
              placeholder: Image.asset('assets/images/profile.png'),
              size: 45,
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
                        widget.tip.serviceProvider!.fullName(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(width: 10.0),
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
                const SizedBox(height: 3.0),
                SeeMoreText(
                  widget.tip.review.isEmpty ? '-' : widget.tip.review,
                  style: Theme.of(context).textTheme.bodyMediumQuaternary.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 3.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (widget.tip.comment.isNotEmpty) ...[
                      Baseline(
                        baseline: 8.0,
                        baselineType: TextBaseline.alphabetic,
                        child: SvgPicture.asset(
                          'assets/images/svg/add-reply-vector.svg',
                          colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
                          fit: BoxFit.contain,
                          width: 8.0,
                          height: 14.0,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isReplyVisible = !_isReplyVisible;
                          });
                        },
                        child: Text(
                          _isReplyVisible ? AppLocalizations.of(context)!.hideReply : AppLocalizations.of(context)!.viewReply,
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                    const Spacer(), // Push "Posted on" text to the right
                    Flexible(
                      child: Text(
                        DateFormat('dd.MM.yy').format(widget.tip.createdAt),
                        style: Theme.of(context).textTheme.bodySmallQuaternary.copyWith(fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                if (_isReplyVisible && widget.tip.comment.isNotEmpty) ...[
                  const SizedBox(height: 8.0),
                  Row(
                    children: [
                      if (widget.tip.serviceProvider!.profilePictureURL.isNotEmpty)
                        ...([
                          SizedBox(
                            height: 28,
                            width: 28,
                            child: CustomNetworkImage(
                              url: widget.tip.serviceProvider!.profilePictureURL,
                              radius: BorderRadius.circular(25.0),
                              placeholder: Image.asset('assets/images/profile.png'),
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 8.0),
                        ]),
                      Expanded(
                        child: Text(
                          widget.tip.comment,
                          style: const TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w900,
                            color: Color.fromRGBO(0, 0, 0, 0.40),
                          ),
                          maxLines: 3, // Limit reply text to prevent overflow
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
