import 'package:flutter/material.dart';
import 'package:snap_cart/common/widgets/loader/shimmer_loader.dart';

import '../layout/grid_layout.dart';

class TBrandsShimmer extends StatelessWidget {
  const TBrandsShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return TGridLayout(mainAxisExtent: 80,
      itemCount: itemCount,
      itemBuilder: (_, __) => const TShimmerLoader(width: 300, height: 80),
    );
  }
}
