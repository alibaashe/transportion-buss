import 'package:flutter/material.dart';
import 'package:ezbus/model/service.dart';
import 'package:ezbus/utils/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ServiceWidget extends StatelessWidget {
  final Service service;

  const ServiceWidget({Key? key, required this.service}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: service.isSelected ? AppTheme.orangeColor : Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            service.icon,
            size: 30,
            color: service.isSelected ? Colors.white : AppTheme.darkPrimary,
          ),
          SizedBox(height: 8.h),
          Text(
            service.name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: service.isSelected ? Colors.white : Colors.black,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            service.subtitle,
            style: TextStyle(
              fontSize: 12,
              color: service.isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
