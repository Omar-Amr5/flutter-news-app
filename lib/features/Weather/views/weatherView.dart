import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../cubit/weather_cubit.dart';
import '../cubit/weather_state.dart';
import 'map_view.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit()..fetchWeather('Cairo'),
      child: Builder(
          builder: (context) {
            return Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                preferredSize: Size.fromHeight(80.h),
                child: AppBar(
                  backgroundColor: const Color(0xffEEF1F9),
                  elevation: 0,
                  automaticallyImplyLeading: false,
                  title: Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Good Morning,', style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
                            Text('Ahmed Saber', style: TextStyle(color: Colors.black87, fontSize: 16.sp, fontWeight: FontWeight.bold)),
                            Text('Sun 9 April, 2023', style: TextStyle(color: Colors.black, fontSize: 18.sp, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.wb_sunny, color: Colors.orange),
                            SizedBox(width: 5.w),
                            Text('Sunny 32°C', style: TextStyle(color: Colors.black54, fontSize: 14.sp)),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
              body: BlocBuilder<WeatherCubit, WeatherState>(
                builder: (context, state) {
                  if (state is WeatherLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is WeatherSuccess) {
                    var w = state.weather;
                    return Padding(
                      padding: REdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 15.h),

                          Text(
                            '${w.cityName} - EG',
                            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600, color: Colors.black87),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${w.temp.toInt()}',
                                style: TextStyle(
                                  fontSize: 55.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  letterSpacing: -2,
                                ),
                              ),
                              Icon(
                                Icons.wb_sunny,
                                color: Colors.yellow[700],
                                size: 45.sp,
                              ),
                            ],
                          ),

                          Text(
                            '${w.condition} - ${w.description}',
                            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500, color: Colors.black),
                          ),
                          Text(
                            'Feels like 28',
                            style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
                          ),

                          SizedBox(height: 10.h),

                          Center(
                            child: SizedBox(
                              width: 380.w,
                              height: 250.h,
                              child: GridView.count(
                                crossAxisCount: 2,
                                childAspectRatio: 1.6,
                                crossAxisSpacing: 15.w,
                                mainAxisSpacing: 15.h,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  _buildWeatherItem(Icons.thermostat, '${((w.temp * 9 / 5) + 32).toInt()}°', 'Fahrenheit'),
                                  _buildWeatherItem(Icons.air, '${w.windSpeed} mp/h', 'Wind Speed'),
                                  _buildWeatherItem(Icons.wb_sunny_outlined, '0.2', 'UV Index'),
                                  _buildWeatherItem(Icons.water_drop_outlined, '${w.humidity}%', 'Humidity'),
                                ],
                              ),
                            ),
                          ),

                          const Spacer(),

                          Center(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                final weatherCubit = BlocProvider.of<WeatherCubit>(context);

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BlocProvider.value(
                                      value: weatherCubit,
                                      child: const WeatherMapView(),
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.location_on, color: Colors.white, size: 18),
                              label: Text(
                                'Change Location',
                                style: TextStyle(color: Colors.white, fontSize: 16.sp, fontWeight: FontWeight.bold),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff2D5BD0),
                                minimumSize: Size(220.w, 45.h),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.r)),
                              ),
                            ),
                          ),
                          SizedBox(height: 30.h),
                        ],
                      ),
                    );
                  }
                  return const Center(child: Text('Something went wrong!'));
                },
              ),
            );
          }
      ),
    );
  }

  Widget _buildWeatherItem(IconData icon, String value, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: REdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xff2D5BD0).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: const Color(0xff2D5BD0), size: 28.sp),
          ),
          SizedBox(width: 12.w),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff2D5BD0),
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}