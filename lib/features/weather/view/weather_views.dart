import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather_zag/core/utils/app_colors.dart';
import 'package:weather_zag/features/weather/date/model/weatherdata_model.dart';
import 'package:weather_zag/features/weather/manger/weather_provider.dart';

class WeatherViews extends StatefulWidget {
  const WeatherViews({super.key});

  @override
  State<WeatherViews> createState() => _WeatherViewsState();
}

class _WeatherViewsState extends State<WeatherViews> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var weatherProv = Provider.of<WeatherProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        title: Center(
          child: Text(
            "ZagEng Weather",
            style: TextStyle(
              color: AppColors.font,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              Container(
                height: 55.h,
                decoration: BoxDecoration(
                  color: AppColors.scaffoldBackground,
                  border: Border.all(color: AppColors.border, width: 2.0),
                  borderRadius: const BorderRadius.all(Radius.circular(15.0)),
                ),
                child: TextField(
                  controller: _searchController,
                  onSubmitted: (value) {
                    if (value.isNotEmpty) {
                      weatherProv.fetchWeatherProvider(value);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Search your place...",
                    hintStyle: TextStyle(color: AppColors.secondaryFont),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.secondaryFont,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 15.h),
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              if (weatherProv.isLoading)
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 50.h),
                    child: const CircularProgressIndicator(),
                  ),
                )
              else if (weatherProv.errorMessage != null)
                Center(
                  child: Text(
                    weatherProv.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                )
              else if (weatherProv.weatherData != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20.w),
                      decoration: BoxDecoration(
                        color: AppColors.container,
                        border: Border.all(color: AppColors.border, width: 3.0),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(25.0),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.border.withOpacity(0.5),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                weatherProv.weatherData?.location?.name ?? "",
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.text,
                                ),
                              ),
                              Text(
                                weatherProv.weatherData?.location?.country ??
                                    "",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  color: AppColors.text,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                "${weatherProv.weatherData?.current?.tempC?.toInt()}°",
                                style: TextStyle(
                                  fontSize: 50.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.text,
                                ),
                              ),
                              Text(
                                weatherProv
                                        .weatherData
                                        ?.current
                                        ?.condition
                                        ?.text ??
                                    "",
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  color: AppColors.text,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Image.network(
                            "https:${weatherProv.weatherData!.current!.condition!.icon}",
                            //width: 80.w,
                            //height: 80.h,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      '6-DAY FORECAST',
                      style: TextStyle(
                        color: AppColors.font,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    SizedBox(
                      height: 140.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount:
                            weatherProv
                                .weatherData
                                ?.forecast
                                ?.forecastday
                                ?.length ??
                            0,
                        itemBuilder: (context, index) {
                          var dayData = weatherProv
                              .weatherData!
                              .forecast!
                              .forecastday![index];
                          return Container(
                            width: 70.w,
                            margin: EdgeInsets.only(right: 12.w),
                            decoration: BoxDecoration(
                              color: index == 0
                                  ? AppColors.container
                                  : AppColors.scaffoldBackground,
                              border: Border.all(
                                color: AppColors.border,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(17.0),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  index == 0
                                      ? "Today"
                                      : getDayName(dayData.date!),
                                  style: TextStyle(
                                    color: index == 0
                                        ? AppColors.text
                                        : AppColors.font,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Image.network(
                                  "https:${dayData.day!.condition!.icon}",
                                  width: 30.w,
                                ),
                                   Text(
                                  "${dayData.day!.maxtempC!.toInt()}°",
                                  style: TextStyle(
                                    color: index == 0
                                        ? AppColors.text
                                        : Colors.grey,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "${dayData.day!.mintempC!.toInt()}°",
                                  style: TextStyle(
                                    color: index == 0
                                        ? AppColors.text
                                        : Colors.grey,
                                    fontSize: 10.sp,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                )
              else
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 50.h),
                    child: Text(
                      "Search for a city to see weather",
                      style: TextStyle(color: AppColors.secondaryFont),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
