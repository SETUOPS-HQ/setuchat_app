import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:setuchat/helpers/ui_helpers.dart';

class DeliveryZonesCard extends StatefulWidget {
  final String zone1Name;
  final String zone1Rate;
  final String zone2Name;
  final String zone2Rate;
  final Function(String name, String rate) onZone1Changed;
  final Function(String name, String rate) onZone2Changed;

  const DeliveryZonesCard({
    super.key,
    required this.zone1Name,
    required this.zone1Rate,
    required this.zone2Name,
    required this.zone2Rate,
    required this.onZone1Changed,
    required this.onZone2Changed,
  });

  @override
  State<DeliveryZonesCard> createState() => _DeliveryZonesCardState();
}

class _DeliveryZonesCardState extends State<DeliveryZonesCard> {
  late final TextEditingController _z1NameCtrl;
  late final TextEditingController _z1RateCtrl;
  late final TextEditingController _z2NameCtrl;
  late final TextEditingController _z2RateCtrl;

  @override
  void initState() {
    super.initState();
    _z1NameCtrl = TextEditingController(text: widget.zone1Name);
    _z1RateCtrl = TextEditingController(text: widget.zone1Rate);
    _z2NameCtrl = TextEditingController(text: widget.zone2Name);
    _z2RateCtrl = TextEditingController(text: widget.zone2Rate);
  }

  @override
  void dispose() {
    _z1NameCtrl.dispose();
    _z1RateCtrl.dispose();
    _z2NameCtrl.dispose();
    _z2RateCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF081422),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFF14273E),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ZONE 1
          _buildZoneItem(
            title: 'Zone 1 (Local / Standard)',
            subtitle:
                'Primary delivery zone (e.g. Inside City, Local Metropolitan, Standard).',
            nameCtrl: _z1NameCtrl,
            rateCtrl: _z1RateCtrl,
            onChanged: () =>
                widget.onZone1Changed(_z1NameCtrl.text, _z1RateCtrl.text),
          ),

          UIHelper.verticalSpace(16.h),
          Divider(
            color: const Color(0xFF14273E).withValues(alpha: 0.7),
            height: 1,
            thickness: 0.8,
          ),
          UIHelper.verticalSpace(16.h),

          // ZONE 2
          _buildZoneItem(
            title: 'Zone 2 (Regional / National)',
            subtitle:
                'Secondary or extended delivery zone (e.g. Outside City, National, Express).',
            nameCtrl: _z2NameCtrl,
            rateCtrl: _z2RateCtrl,
            onChanged: () =>
                widget.onZone2Changed(_z2NameCtrl.text, _z2RateCtrl.text),
          ),
        ],
      ),
    );
  }

  Widget _buildZoneItem({
    required String title,
    required String subtitle,
    required TextEditingController nameCtrl,
    required TextEditingController rateCtrl,
    required VoidCallback onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        UIHelper.verticalSpace(4.h),
        Text(
          subtitle,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.5.sp,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.55),
            height: 1.4,
          ),
        ),
        UIHelper.verticalSpace(12.h),

        // Inputs Row
        Row(
          children: [
            // Zone Name
            Expanded(
              flex: 3,
              child: TextField(
                controller: nameCtrl,
                onChanged: (_) => onChanged(),
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5.sp,
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Zone Name',
                  hintStyle: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.sp,
                    color: Colors.white30,
                  ),
                  filled: true,
                  fillColor: const Color(0xFF03080E),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: const BorderSide(color: Color(0xFF162D46)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: const BorderSide(color: Color(0xFF162D46)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: const BorderSide(color: Color(0xFF00C7F2)),
                  ),
                ),
              ),
            ),
            UIHelper.horizontalSpace(10.w),

            // Currency & Rate
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Text(
                    '৳',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white70,
                    ),
                  ),
                  UIHelper.horizontalSpace(6.w),
                  Expanded(
                    child: TextField(
                      controller: rateCtrl,
                      keyboardType: TextInputType.number,
                      onChanged: (_) => onChanged(),
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: '0',
                        hintStyle: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.sp,
                          color: Colors.white30,
                        ),
                        filled: true,
                        fillColor: const Color(0xFF03080E),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 10.h,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: const BorderSide(color: Color(0xFF162D46)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: const BorderSide(color: Color(0xFF162D46)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: const BorderSide(color: Color(0xFF00C7F2)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
