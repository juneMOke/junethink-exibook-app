import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BookListLoadingWidget extends StatelessWidget {
  const BookListLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 7 / 10,
      ),
      itemCount: 7,
      padding: EdgeInsets.all(12),
      itemBuilder: (_, _) => buildShimmer(),
    );
  }

  Shimmer buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
