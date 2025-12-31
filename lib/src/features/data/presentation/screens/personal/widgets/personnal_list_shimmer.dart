import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PersonnelCardShimmer extends StatelessWidget {
  const PersonnelCardShimmer({super.key});

  static const _baseColor = Color(0xFFECECEC);
  static const _highlightColor = Color(0xFFF7F7F7);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: Column(
        children: List.generate(4, (_) => _shimmerCard(width, height)),
      ),
    );
  }

  Widget _shimmerCard(double width, double height) {
    return Padding(
      padding: EdgeInsets.only(bottom: height * 0.02),
      child: Container(
        padding: EdgeInsets.all(width * 0.04),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _shimmerBox(
                  width: width * 0.13,
                  height: width * 0.13,
                  radius: width,
                ),
                SizedBox(width: width * 0.03),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _shimmerLine(
                            width: width * 0.35,
                            height: width * 0.05,
                          ),

                          _shimmerBox(
                            width: width * 0.15,
                            height: height * 0.025,
                            radius: 20,
                          ),
                        ],
                      ),

                      SizedBox(height: height * 0.005),

                      Row(
                        children: [
                          _shimmerLine(
                            width: width * 0.25,
                            height: width * 0.029,
                          ),
                          SizedBox(height: height * 0.002),

                          _shimmerLine(
                            width: width * 0.2,
                            height: width * 0.029,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: height * 0.003),
            Divider(color: Colors.grey.shade300, thickness: 1),
            SizedBox(height: height * 0.003),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _shimmerBox(
                  width: width * 0.05,
                  height: width * 0.05,
                  radius: 8,
                ),
                SizedBox(width: width * 0.02),
                Expanded(
                  child: _shimmerLine(
                    width: width * 0.6,
                    height: width * 0.035,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _shimmerBox({
    required double width,
    required double height,
    double radius = 8,
  }) {
    return Shimmer.fromColors(
      baseColor: _baseColor,
      highlightColor: _highlightColor,
      period: const Duration(milliseconds: 1200),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }

  Widget _shimmerLine({required double width, double height = 12}) {
    return _shimmerBox(width: width, height: height, radius: 6);
  }
}
