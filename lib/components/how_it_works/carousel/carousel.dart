// // import 'package:flutter/material.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:flutter_svg/flutter_svg.dart';
// // import 'package:tipapp/components/how_it_works/carousel/content.dart';
// // import 'package:tipapp/state/auth/auth_bloc.dart';

// // class Carousel extends StatefulWidget {
// //   const Carousel({super.key});

// //   @override
// //   State<Carousel> createState() => _CarouselState();
// // }

// // class _CarouselState extends State<Carousel> {
// //   final PageController _pageController = PageController();
// //   int _currentPage = 0;

// //   @override
// //   void dispose() {
// //     _pageController.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final activeUserRole = context.read<AuthBloc>().state.activeRole;
// //     final content = carouselContent(context)[activeUserRole]!;
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.center,
// //       children: [
// //         SizedBox(
// //           height: 250,
// //           child: PageView.builder(
// //             controller: _pageController,
// //             itemCount: content.length,
// //             onPageChanged: (int page) {
// //               setState(() {
// //                 _currentPage = page;
// //               });
// //             },
// //             itemBuilder: (context, index) {
// //               return Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   if (content[index]['icon'] != null)
// //                     SvgPicture.asset(
// //                       content[index]['icon']!,
// //                       width: 40,
// //                       height: 40,
// //                     ),
// //                   const SizedBox(height: 20),
// //                   Text(
// //                     content[index]['title']!,
// //                     textAlign: TextAlign.center,
// //                     style: Theme.of(context)
// //                         .textTheme
// //                         .headlineMedium!
// //                         .copyWith(fontWeight: FontWeight.bold),
// //                   ),
// //                   const SizedBox(height: 10),
// //                   Padding(
// //                     padding: const EdgeInsets.symmetric(horizontal: 40),
// //                     child: Text(
// //                       content[index]['description']!,
// //                       textAlign: TextAlign.center,
// //                       style: Theme.of(context)
// //                           .textTheme
// //                           .titleMedium!
// //                           .copyWith(fontWeight: FontWeight.normal),
// //                     ),
// //                   ),
// //                 ],
// //               );
// //             },
// //           ),
// //         ),
// //         const SizedBox(height: 20),
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: List.generate(
// //             carouselContent(context)[activeUserRole]!.length,
// //             (index) => Container(
// //               margin: const EdgeInsets.symmetric(horizontal: 5),
// //               width: 10,
// //               height: 10,
// //               decoration: BoxDecoration(
// //                 shape: BoxShape.circle,
// //                 color: _currentPage == index ? Colors.black : Colors.grey,
// //               ),
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:tipapp/components/how_it_works/carousel/content.dart';
// import 'package:tipapp/state/auth/auth_bloc.dart';

// import '../../../config/themes/colors.dart';

// class Carousel extends StatefulWidget {
//   const Carousel({super.key});

//   @override
//   State<Carousel> createState() => _CarouselState();
// }

// class _CarouselState extends State<Carousel> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final activeUserRole = context.read<AuthBloc>().state.activeRole;
//     final content = carouselContent(context)[activeUserRole]!;
//     final textScaleFactor = MediaQuery.of(context).textScaleFactor;
//     final sizedBoxHeight = textScaleFactor > 1.0 ? 300.0 : 250.0;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         SizedBox(
//           height: sizedBoxHeight,
//           child: PageView.builder(
//             controller: _pageController,
//             itemCount: content.length,
//             onPageChanged: (int page) {
//               setState(() {
//                 _currentPage = page;
//               });
//             },
//             itemBuilder: (context, index) {
//               return Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   if (content[index]['icon'] != null)
//                     SvgPicture.asset(
//                       content[index]['icon']!,
//                       width: 40,
//                       height: 40,
//                     ),
//                   const SizedBox(height: 20),
//                   Text(
//                     content[index]['title']!,
//                     textAlign: TextAlign.center,
//                     style: Theme.of(context)
//                         .textTheme
//                         .headlineMedium!
//                         .copyWith(fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 10),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 40),
//                     child: Text(
//                       content[index]['description']!,
//                       textAlign: TextAlign.center,
//                       style: Theme.of(context)
//                           .textTheme
//                           .titleMedium!
//                           .copyWith(fontWeight: FontWeight.normal),
//                     ),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: 20),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(
//             content.length,
//             (index) => Container(
//               margin: const EdgeInsets.symmetric(horizontal: 5),
//               width: 10,
//               height: 10,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: _currentPage == index
//                     ? AppColors.systemBlueColorForTipper
//                     : Colors.grey,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tipapp/components/how_it_works/carousel/content.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

import '../../../config/themes/colors.dart';
import '../../../services/user/model/user_role.dart';

class Carousel extends StatefulWidget {
  const Carousel({super.key});

  @override
  State<Carousel> createState() => _CarouselState();
}

class _CarouselState extends State<Carousel> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeUserRole = context.read<AuthBloc>().state.activeRole;
    final content = carouselContent(context)[activeUserRole]!;
    final textScaleFactor = MediaQuery.of(context).textScaleFactor;
    final sizedBoxHeight = textScaleFactor > 1.0 ? 300.0 : 250.0;

    Color activeColor;
    if (activeUserRole == UserRole.SERVICE_PROVIDER) {
      activeColor = AppColors.systemRedColorForSP;
    } else if (activeUserRole == UserRole.TIPPER) {
      activeColor = AppColors.systemBlueColorForTipper;
    } else {
      activeColor = Colors.grey;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: sizedBoxHeight,
          child: PageView.builder(
            controller: _pageController,
            itemCount: content.length,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (content[index]['icon'] != null)
                    SvgPicture.asset(
                      content[index]['icon']!,
                      width: 40,
                      height: 40,
                    ),
                  const SizedBox(height: 20),
                  Text(
                    content[index]['title']!,
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      content[index]['description']!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium!
                          .copyWith(fontWeight: FontWeight.normal),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            content.length,
            (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _currentPage == index ? activeColor : Colors.grey,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
